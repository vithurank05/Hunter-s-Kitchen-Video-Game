package cafe
import rl "vendor:raylib"

INTRO_SECONDS :: f32(15)
center_text :: proc(s: cstring, y, size: i32, color: rl.Color) {
    text(s, (WINDOW_WIDTH-rl.MeasureText(s, size))/2, y, size, color)
}

// Three illustrated scenes. All art is the same cached CP3/CP4 textures.
// Pure presentation: no order spawning or enemy updates until the player starts.
render_intro :: proc(g: ^Game) {
    t := g.intro_elapsed
    chapter := min(2, int(t / 5))
    local_time := t - f32(chapter)*5
    rl.ClearBackground(BG)
    rl.DrawRectangle(0, 0, WINDOW_WIDTH, 95, DARK_BLUE)
    center_text("C A M P U S   C A F E", 25, 36, ACCENT)
    rl.DrawRectangleRounded(rl.Rectangle{100, 125, 1160, 505}, 0.07, 10, PANEL)
    rl.DrawRectangle(130, 155, 1100, 380, rl.Color{52, 76, 83, 255})
    // Warm morning light through cafe windows, campus buildings and sun.
    for i in 0..<3 {
        x := i32(174 + i*340)
        rl.DrawRectangle(x, 183, 300, 205, rl.Color{92, 146, 151, 255})
        rl.DrawCircle(x+238, 230, 30, ACCENT)
        rl.DrawRectangle(x+18, 290, 85, 98, DARK_BLUE)
        rl.DrawRectangle(x+116, 261, 102, 127, DARK_BLUE)
        rl.DrawRectangle(x+232, 312, 54, 76, DARK_BLUE)
        rl.DrawRectangle(x+145, 183, 8, 205, PANEL)
        rl.DrawRectangle(x, 280, 300, 8, PANEL)
        rl.DrawLine(x+150, 155, x+150, 173, CREAM)
    }
    rl.DrawRectangle(130, 493, 1100, 95, BROWN)
    rl.DrawRectangle(130, 487, 1100, 12, ACCENT)
    rl.DrawRectangleRounded(rl.Rectangle{550, 165, 260, 65}, 0.12, 6, CREAM)
    center_text("CAMPUS CAFE", 185, 27, BG)
    if chapter == 0 {
        sprite(CP4_STUDENTS[0], 470+min(local_time*25, 100), 306, 1.0)
        sprite(CP3_ASSETS.coffee, 730, 428, 1.0)
        center_text("01 / A little idea", 650, 34, ACCENT)
        center_text("Between lectures, one student dreamed of a warm place to pause.", 700, 25, INK)
    } else if chapter == 1 {
        sprite(CP4_STUDENTS[0], 340, 308, 1.0)
        sprite(CP4_STUDENTS[1], 576, 308, 1.0)
        sprite(CP4_STUDENTS[2], 810, 308, 1.0)
        sprite(CP3_ASSETS.coffee, 500, 422, 1.0)
        sprite(CP3_ASSETS.sandwich, 690, 422, 1.0)
        sprite(CP3_ASSETS.muffin, 930, 422, 1.0)
        center_text("02 / A place for everyone", 650, 34, ACCENT)
        center_text("Soon, coffee, sandwiches and muffins brought the campus together.", 700, 25, INK)
    } else {
        sprite(CP4_STUDENTS[0], 300, 308, 1.0)
        sprite(CP4_STUDENTS[1], 575, 308, 1.0)
        sprite(CP4_STUDENTS[2], 850, 308, 1.0)
        sprite(CP3_ASSETS.muffin, 735, 422, 1.0)
        center_text("03 / Opening day", 650, 34, ACCENT)
        center_text("The bell is about to ring. Can you keep the students smiling?", 700, 25, INK)
    }
    // Fade each illustrated shot in and out; subtitles remain readable.
    fade := clamp(min(local_time/0.45, (5-local_time)/0.45), f32(0), f32(1))
    rl.DrawRectangle(100, 125, 1160, 505, rl.Fade(BG, 1-fade))
    rl.DrawRectangle(300, 763, 760, 6, PANEL)
    rl.DrawRectangle(300, 763, i32(760*clamp(t/INTRO_SECONDS, f32(0), f32(1))), 6, ACCENT)
    center_text("ENTER / SPACE / ESC to skip  |  M to mute", 802, 18, MUTED)
}
