package cafe
import "core:testing"
@(test)
final_intro_and_goal :: proc(t: ^testing.T) {
    g := Game{state = .Intro, difficulty = .Easy, selected = -1}
    update_game(&g, Actions{customer_slot = -1}, 2)
    testing.expect(t, g.state == .Intro && g.next_id == 0)
    update_game(&g, Actions{start = true, customer_slot = -1}, 0)
    testing.expect(t, g.state == .Title && g.next_id == 0)
    start_shift(&g, 240)
    testing.expect(t, g.goal > 0 && g.state == .Playing)
    testing.expect(t, !cp5_bandit_enabled(g.difficulty))
}
@(test)
final_bandit_never_attacks_reused_slot :: proc(t: ^testing.T) {
    g := Game{state = .Playing, difficulty = .Hard, selected = -1,
        bandit = Bandit{state = .Stealing, target_slot = 0, target_id = 7, state_timer = 2}}
    g.customers[0] = Customer{active = true, id = 8, patience = 30, max_patience = 30}
    update_bandit(&g, Actions{customer_slot = -1}, 0.1)
    testing.expect(t, g.bandit.state == .Retreating && g.customers[0].patience == 30)
}
@(test)
final_empty_selection_cannot_serve :: proc(t: ^testing.T) {
    g := Game{state = .Playing, selected = 0, difficulty = .Easy}
    serve_order(&g)
    testing.expect(t, g.served == 0 && g.revenue == 0)
}

@(test)
final_results_keep_completed_difficulty :: proc(t: ^testing.T) {
    g := Game{state = .Playing, difficulty = .Hard, remaining = 0.1, duration = 240,
              goal = 14, served = 12, selected = -1}
    update_shift(&g, Actions{customer_slot = -1}, 0.2)
    testing.expect(t, g.state == .Results && g.completed_difficulty == .Hard)
    update_game(&g, Actions{difficulty_choice = 1, customer_slot = -1}, 0)
    testing.expect(t, g.difficulty == .Easy && g.completed_difficulty == .Hard)
    testing.expect(t, g.served == 12 && g.goal == 14)
}
