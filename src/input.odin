package cafe
import rl "vendor:raylib"
clicked :: proc(rect: rl.Rectangle) -> bool {
    return rl.IsMouseButtonPressed(.LEFT) && rl.CheckCollisionPointRec(rl.GetMousePosition(), rect)
}
read_actions :: proc(state: Game_State, help_open: bool) -> Actions {
    a := Actions{customer_slot = -1}
    if menu_help_available(state) {
        if help_open {
            a.help_toggle = rl.IsKeyPressed(.H) || rl.IsKeyPressed(.ESCAPE) || clicked(HELP_CLOSE_RECT) || clicked(HELP_DONE_RECT)
            return a // No underlying start, demo, or difficulty actions while open.
        }
        if rl.IsKeyPressed(.H) || clicked(HELP_RECT) {
            a.help_toggle = true
            return a
        }
    }
    a.start = rl.IsKeyPressed(.ENTER)
    if state == .Intro {
        a.start = a.start || rl.IsKeyPressed(.SPACE) || rl.IsKeyPressed(.ESCAPE)
        return a
    }
    a.story = rl.IsKeyPressed(.I)
    a.demo = rl.IsKeyPressed(.D)
    a.pause = rl.IsKeyPressed(.P) || rl.IsKeyPressed(.ESCAPE)
    a.title = rl.IsKeyPressed(.T)
    if state == .Title || state == .Results {
        a.start = a.start || clicked(START_RECT)
        a.demo = a.demo || clicked(DEMO_RECT)
        if rl.IsKeyPressed(.ONE) || clicked(mode_rect(0)) { a.difficulty_choice = 1 }
        if rl.IsKeyPressed(.TWO) || clicked(mode_rect(1)) { a.difficulty_choice = 2 }
        if rl.IsKeyPressed(.THREE) || clicked(mode_rect(2)) { a.difficulty_choice = 3 }
    }
    if state != .Playing { return a }
    a.shoo = rl.IsKeyPressed(.F)
    a.shoo_mouse = rl.IsMouseButtonPressed(.LEFT)
    a.add = {rl.IsKeyPressed(.ONE), rl.IsKeyPressed(.TWO), rl.IsKeyPressed(.THREE)}
    for i in 0..<ITEM_COUNT { a.add[i] = a.add[i] || clicked(item_rect(i)) }
    a.previous = rl.IsKeyPressed(.LEFT)
    a.next = rl.IsKeyPressed(.RIGHT) || rl.IsKeyPressed(.TAB)
    a.price_delta = int(rl.IsKeyPressed(.UP) || clicked(PLUS_RECT)) - int(rl.IsKeyPressed(.DOWN) || clicked(MINUS_RECT))
    a.serve = rl.IsKeyPressed(.SPACE) || clicked(SERVE_RECT)
    a.clear = rl.IsKeyPressed(.C) || clicked(CLEAR_RECT)
    for i in 0..<MAX_CUSTOMERS { if clicked(customer_rect(i)) { a.customer_slot = i } }
    return a
}
