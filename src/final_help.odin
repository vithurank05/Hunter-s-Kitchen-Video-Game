package cafe
import rl "vendor:raylib"

// Shared geometry for input and rendering. No new textures or resource loads.
HELP_RECT :: rl.Rectangle{1140, 44, 184, 48}
HELP_CLOSE_RECT :: rl.Rectangle{1083, 125, 58, 42}
HELP_DONE_RECT :: rl.Rectangle{520, 704, 320, 47}

menu_help_available :: proc(state: Game_State) -> bool {
    return state == .Title || state == .Results || state == .Paused
}

draw_help_button :: proc() {
    hovered := rl.CheckCollisionPointRec(rl.GetMousePosition(), HELP_RECT)
    color := PANEL
    if hovered { color = DARK_BLUE }
    rl.DrawRectangleRounded(HELP_RECT, 0.25, 8, color)
    rl.DrawRectangleLinesEx(HELP_RECT, 1, ACCENT)
    rl.DrawCircle(1166, 68, 15, ACCENT)
    text("?", 1160, 57, 23, BG)
    text("Controls [H]", 1190, 58, 19, INK)
}

help_row :: proc(key, description: cstring, x, y: i32) {
    rl.DrawRectangleRounded(rl.Rectangle{f32(x), f32(y), 142, 32}, 0.20, 6, DARK_BLUE)
    text(key, x+10, y+7, 17, ACCENT)
    text(description, x+154, y+7, 18, INK)
}

render_menu_help :: proc(g: ^Game) {
    rl.DrawRectangle(0, 0, WINDOW_WIDTH, WINDOW_HEIGHT, rl.Color{8, 14, 24, 232})
    panel := rl.Rectangle{195, 100, 970, 731}
    rl.DrawRectangleRounded(panel, 0.06, 10, PANEL)
    rl.DrawRectangleLinesEx(panel, 2, ACCENT)
    text("QUICK GUIDE", 235, 128, 38, ACCENT)
    text("A little cafe, one happy student at a time.", 237, 181, 21, MUTED)
    button(HELP_CLOSE_RECT, "X", CREAM)
    rl.DrawLine(235, 222, 1125, 222, MUTED)

    text("HOW TO SERVE", 235, 244, 24, GREEN)
    text("1. Select a waiting student.", 235, 290, 22, INK)
    text("2. Match the food in their order bubble.", 235, 331, 22, INK)
    text("3. Add the prices and set the exact charge.", 235, 372, 21, INK)
    text("4. Serve before their patience runs out!", 235, 413, 21, INK)
    sprite(CP3_ASSETS.coffee, 250, 458, 0.72)
    sprite(CP3_ASSETS.sandwich, 365, 458, 0.72)
    sprite(CP3_ASSETS.muffin, 510, 458, 0.72)
    text("Coffee $3", 240, 523, 18, ACCENT)
    text("Sandwich $5", 355, 523, 18, ACCENT)
    text("Muffin $4", 500, 523, 18, ACCENT)
    text("Example: coffee + muffin = $7", 235, 565, 20, GREEN)
    text("Easy: no raccoon. Medium/Hard: shoo it!", 235, 606, 20, MUTED)

    rl.DrawLine(675, 242, 675, 638, MUTED)
    text("KEYBOARD & MOUSE", 700, 244, 24, GREEN)
    help_row("1 / 2 / 3", "Coffee / sandwich / muffin", 700, 280)
    help_row("Left / Right", "Select (also Tab / click)", 700, 320)
    help_row("Up / Down", "Change charge (+ / -)", 700, 360)
    help_row("Space", "Serve order", 700, 400)
    help_row("C", "Clear tray", 700, 440)
    help_row("F / click", "Shoo raccoon (near target)", 700, 480)
    help_row("P / Esc", "Pause / resume", 700, 520)
    help_row("M / F12", "Mute / screenshot", 700, 560)
    help_row("T / I", "Title / replay story*", 700, 600)
    rl.DrawLine(235, 652, 1125, 652, MUTED)
    center_text("Menu: 1/2/3 difficulty   |   Enter: full shift   |   D: 4-minute demo", 665, 19, INK)
    button(HELP_DONE_RECT, "Got it!  /  H or Esc", GREEN)
    center_text("*T from pause/results; I from title/results. Food keys work during a shift.", 756, 15, MUTED)
    m := cp5_mode(g.difficulty)
    center_text(rl.TextFormat("%s tuning: patience %.0fs  |  arrivals %.1fs  |  bandit %s", cp5_label(g.difficulty), f64(m.customer_patience), f64(m.spawn_interval), cp5_bandit_label(g.difficulty)), 792, 19, MUTED)
}
