package cafe

import "core:testing"

// CP6 deterministic logic regressions. They do not substitute for two real
// outside playtesters or for a normal graphical playthrough on Windows.
@(test)
cp6_switching_students_makes_tray_reset_clear :: proc(t: ^testing.T) {
    g := Game{state = .Playing, selected = 0, difficulty = .Easy}
    g.customers[0].active = true
    g.customers[1].active = true
    g.tray[0] = 2
    g.charge = 6
    select_customer(&g, 1)
    testing.expect(t, g.selected == 1)
    testing.expect(t, g.tray[0] == 0 && g.charge == 0)
    testing.expect(t, g.feedback_time > 0 && g.feedback_ok)
}

@(test)
cp6_end_of_shift_counts_unfinished_separately :: proc(t: ^testing.T) {
    g := Game{state = .Playing, difficulty = .Easy, remaining = 0.1,
              duration = 90, selected = 0, missed = 1, served = 2}
    g.customers[0].active = true
    g.customers[2].active = true
    update_shift(&g, Actions{customer_slot = -1}, 0.2)
    testing.expect(t, g.state == .Results)
    testing.expect(t, g.unfinished == 2)
    testing.expect(t, g.missed == 1 && g.served == 2)
    // Results updates should not accidentally re-finalize the same shift.
    update_game(&g, Actions{customer_slot = -1}, 0.1)
    testing.expect(t, g.unfinished == 2)
}

@(test)
cp6_start_shift_resets_previous_outcomes :: proc(t: ^testing.T) {
    g := Game{state = .Results, difficulty = .Easy, selected = -1,
              unfinished = 2, served = 12, missed = 4}
    start_shift(&g, 90)
    testing.expect(t, g.state == .Playing)
    testing.expect(t, g.difficulty == .Easy)
    testing.expect(t, g.unfinished == 0 && g.served == 0 && g.missed == 0)
    testing.expect(t, g.customers[0].active)
}

@(test)
cp6_paused_state_freezes_shift_time :: proc(t: ^testing.T) {
    g := Game{state = .Paused, difficulty = .Medium, remaining = 25, duration = 90}
    update_game(&g, Actions{customer_slot = -1}, 1)
    testing.expect(t, g.remaining == 25 && g.state == .Paused)
}

@(test)
cp6_order_validation_accepts_exact_food_and_charge :: proc(t: ^testing.T) {
    g := Game{state = .Playing, difficulty = .Easy, selected = 0}
    g.customers[0].active = true
    g.customers[0].order[0] = 1
    g.customers[0].order[2] = 1
    g.customers[0].patience = 40
    g.customers[0].max_patience = 40
    g.tray = g.customers[0].order
    g.charge = order_total(g.tray)
    serve_order(&g)
    testing.expect(t, g.served == 1 && g.revenue == 7)
    testing.expect(t, !g.customers[0].active)
    testing.expect(t, g.selected == -1 && g.charge == 0)
}
