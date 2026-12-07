package cafe
import "core:testing"

@(test)
cp5_difficulty_modes_and_no_bandit :: proc(t: ^testing.T) {
    cp5_load_all()
    testing.expect(t, !cp5_bandit_enabled(.Easy))
    testing.expect(t, cp5_bandit_enabled(.Medium))
    testing.expect(t, cp5_bandit_enabled(.Hard))
    testing.expect(t, cp5_mode(.Easy).customer_patience > cp5_mode(.Medium).customer_patience)
    testing.expect(t, cp5_mode(.Medium).customer_patience > cp5_mode(.Hard).customer_patience)
    testing.expect(t, cp5_mode(.Easy).spawn_interval > cp5_mode(.Medium).spawn_interval)
    testing.expect(t, cp5_mode(.Medium).spawn_interval > cp5_mode(.Hard).spawn_interval)
}

@(test)
cp5_difficulty_survives_restart_and_phases_progress :: proc(t: ^testing.T) {
    cp5_load_all()
    CP3_TUNING = load_cp3_tuning()
    g := Game{state = .Title, difficulty = .Easy, selected = -1}
    update_game(&g, Actions{start = true, customer_slot = -1}, 0)
    testing.expect(t, g.state == .Playing && g.difficulty == .Easy)
    testing.expect(t, cp5_phase(&g) == 0)
    testing.expect(t, g.customers[0].max_patience == cp5_mode(.Easy).customer_patience)
    g.remaining = g.duration*f32(0.30)
    testing.expect(t, cp5_phase(&g) == 1)
    g.remaining = g.duration*f32(0.10)
    testing.expect(t, cp5_phase(&g) == 2)
    g.state = .Results
    update_game(&g, Actions{difficulty_choice = 3, customer_slot = -1}, 0)
    testing.expect(t, g.difficulty == .Hard)
    update_game(&g, Actions{demo = true, customer_slot = -1}, 0)
    testing.expect(t, g.state == .Playing && g.difficulty == .Hard)
}

@(test)
cp5_spawn_delay_accelerates_over_shift :: proc(t: ^testing.T) {
    cp5_load_all()
    g := Game{state = .Playing, difficulty = .Hard, duration = 100, remaining = 100}
    first := cp5_spawn_delay(&g)
    g.remaining = 5
    final := cp5_spawn_delay(&g)
    testing.expect(t, first > final && final >= 0.5)
}
