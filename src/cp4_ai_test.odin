package cafe
import "core:testing"

@(test)
cp4_target_and_state_transitions :: proc(t: ^testing.T) {
    cp5_load_all()
    g := Game{state = .Playing, difficulty = .Medium, selected = 0,
              bandit = Bandit{state = .Patrol, x = 100, y = 153, target_slot = -1, scan_timer = 0}}
    g.customers[0] = Customer{active = true, patience = 28, max_patience = 34}
    g.customers[1] = Customer{active = true, patience = 12, max_patience = 34}
    testing.expect(t, bandit_choose_target(&g) == 1)
    update_bandit(&g, Actions{customer_slot = -1}, 0.1)
    testing.expect(t, g.bandit.state == .Stalking && g.bandit.target_slot == 1)
    // Movement reaches a customer through seek/arrive, and starts sabotaging.
    g.bandit.x = bandit_target_x(1)-1
    update_bandit(&g, Actions{customer_slot = -1}, 0.1)
    testing.expect(t, g.bandit.state == .Stealing)
    prior := g.customers[1].patience
    update_bandit(&g, Actions{customer_slot = -1}, 0.2)
    testing.expect(t, g.customers[1].patience < prior)
    g.selected = 1
    update_bandit(&g, Actions{customer_slot = -1, shoo = true}, 0.1)
    testing.expect(t, g.bandit.state == .Stunned && g.bandit.defended == 1)
    update_bandit(&g, Actions{customer_slot = -1}, CP4_CONFIG.stun_seconds+0.1)
    testing.expect(t, g.bandit.state == .Retreating)
}

@(test)
cp4_steering_and_target_loss :: proc(t: ^testing.T) {
    b := Bandit{x = 200}
    reached := bandit_move_toward(&b, 210, 100, 1)
    testing.expect(t, reached && b.x == 210)
    g := Game{state = .Playing, difficulty = .Medium, bandit = Bandit{state = .Stalking, x = 300, target_slot = 2}}
    update_bandit(&g, Actions{customer_slot = -1}, 0.1)
    testing.expect(t, g.bandit.state == .Retreating)
}
