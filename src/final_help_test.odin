package cafe
import "core:testing"

@(test)
final_help_blocks_menu_actions :: proc(t: ^testing.T) {
    g := Game{state = .Title, difficulty = .Medium, selected = -1}
    update_game(&g, Actions{help_toggle = true, start = true, difficulty_choice = 3}, 0)
    testing.expect(t, g.help_open && g.state == .Title && g.difficulty == .Medium)
    update_game(&g, Actions{start = true, demo = true, story = true, difficulty_choice = 1}, 0)
    testing.expect(t, g.help_open && g.state == .Title && g.difficulty == .Medium)
    update_game(&g, Actions{help_toggle = true, start = true}, 0)
    testing.expect(t, !g.help_open && g.state == .Title)
    update_game(&g, Actions{difficulty_choice = 3}, 0)
    testing.expect(t, g.difficulty == .Hard)
}

@(test)
final_help_results_and_scope :: proc(t: ^testing.T) {
    g := Game{state = .Results, difficulty = .Easy, served = 12, revenue = 49}
    update_game(&g, Actions{help_toggle = true}, 0)
    update_game(&g, Actions{title = true, demo = true}, 0)
    testing.expect(t, g.help_open && g.state == .Results && g.served == 12 && g.revenue == 49)
    update_game(&g, Actions{help_toggle = true}, 0)
    testing.expect(t, !g.help_open && g.state == .Results)
    testing.expect(t, !menu_help_available(.Intro) && !menu_help_available(.Playing) && menu_help_available(.Paused))
}

@(test)
final_help_freezes_paused_shift :: proc(t: ^testing.T) {
    g := Game{state = .Paused, difficulty = .Medium, remaining = 80, selected = -1}
    update_game(&g, Actions{help_toggle = true, start = true}, 1)
    testing.expect(t, g.help_open && g.state == .Paused && g.remaining == 80)
    update_game(&g, Actions{pause = true, title = true, serve = true}, 1)
    testing.expect(t, g.help_open && g.state == .Paused && g.remaining == 80)
    update_game(&g, Actions{help_toggle = true, pause = true}, 1)
    testing.expect(t, !g.help_open && g.state == .Paused && g.remaining == 80)
    update_game(&g, Actions{pause = true}, 0)
    testing.expect(t, g.state == .Playing && g.remaining == 80)
}
