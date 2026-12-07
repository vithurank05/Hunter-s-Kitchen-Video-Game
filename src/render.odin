package cafe
import rl "vendor:raylib"

// Compact original palette: cream lettering, mint status and warm café wood.
BG     :: rl.Color{18, 27, 39, 255}
PANEL  :: rl.Color{31, 46, 60, 255}
INK    :: rl.Color{238, 241, 235, 255}
MUTED  :: rl.Color{172, 196, 204, 255}
ACCENT :: rl.Color{247, 186, 89, 255}
GREEN  :: rl.Color{109, 224, 170, 255}
RED    :: rl.Color{255, 123, 119, 255}
DARK_BLUE :: rl.Color{26, 53, 70, 255}
BROWN  :: rl.Color{124, 79, 62, 255}
CREAM  :: rl.Color{246, 235, 214, 255}

text :: proc(s: cstring, x, y, size: i32, color := INK) {
    rl.DrawText(s, x, y, size, color)
}

button :: proc(rect: rl.Rectangle, label: cstring, color := ACCENT) {
    shade := color
    if rl.CheckCollisionPointRec(rl.GetMousePosition(), rect) { shade = rl.Fade(color, 0.80) }
    rl.DrawRectangleRounded(rect, 0.20, 8, shade)
    rl.DrawRectangleLinesEx(rect, 1, BG)
    // Labels in this game use known lengths; the caller selects readable text.
    size: i32 = 23
    if rl.MeasureText(label, size) > i32(rect.width)-16 { size = 19 }
    text(label, i32(rect.x)+(i32(rect.width)-rl.MeasureText(label, size))/2, i32(rect.y)+(i32(rect.height)-size)/2, size, BG)
}

sprite :: proc(t: rl.Texture2D, x, y: f32, scale: f32) {
    if t.id == 0 { return }
    rl.DrawTextureEx(t, rl.Vector2{x, y}, 0, scale, rl.WHITE)
}

food_sprite :: proc(index: int) -> rl.Texture2D {
    if index == 0 { return CP3_ASSETS.coffee }
    if index == 1 { return CP3_ASSETS.sandwich }
    return CP3_ASSETS.muffin
}

// Quiet service dashboard: only actionable information competes with orders.
render_header :: proc(g: ^Game) {
    rl.DrawRectangle(0, 0, WINDOW_WIDTH, 112, rl.Color{21, 31, 44, 255})
    seconds := i32(g.remaining)
    if f32(seconds) < g.remaining { seconds += 1 } // Do not show 00:00 before the bell.
    clock_color := INK
    if seconds <= 30 { clock_color = ACCENT }
    text("SHIFT TIME", 36, 15, 15, MUTED)
    text(rl.TextFormat("%02i:%02i", seconds/60, seconds%60), 36, 35, 43, clock_color)
    rl.DrawLine(215, 18, 215, 91, DARK_BLUE)
    text("ORDERS SERVED", 242, 15, 15, MUTED)
    text(rl.TextFormat("%i / %i", i32(g.served), i32(g.goal)), 242, 35, 34, INK)
    fraction := clamp(f32(g.served)/f32(max(1,g.goal)), f32(0), f32(1))
    rl.DrawRectangleRounded(rl.Rectangle{242, 78, 295, 8}, 0.5, 6, DARK_BLUE)
    rl.DrawRectangle(242, 78, i32(295*fraction), 8, GREEN)
    rl.DrawLine(560, 18, 560, 91, DARK_BLUE)
    phase := cp5_phase(g)
    phase_name: cstring = "Opening"
    if phase == 1 { phase_name = "Lunch rush" }
    if phase == 2 { phase_name = "Final bell" }
    text(phase_name, 585, 18, 25, ACCENT)
    text(rl.TextFormat("%s  |  $%i earned", cp5_label(g.difficulty), i32(g.revenue)), 585, 52, 18, INK)
    text(rl.TextFormat("Left %i   Mistakes %i", i32(g.missed), i32(g.mistakes)), 585, 79, 15, MUTED)
    rl.DrawLine(906, 18, 906, 91, DARK_BLUE)
    if cp5_bandit_enabled(g.difficulty) {
        b := &g.bandit
        status_color := MUTED
        if b.state == .Stalking { status_color = ACCENT }
        if b.state == .Stealing { status_color = RED }
        if b.state == .Stunned { status_color = GREEN }
        text("RACCOON", 931, 15, 15, MUTED)
        text(bandit_state_label(b.state), 931, 36, 25, status_color)
        text(rl.TextFormat("Defended %i   Raids %i", i32(b.defended), i32(b.raids)), 931, 75, 15, MUTED)
    } else {
        text("RELAXED SHIFT", 931, 24, 19, GREEN)
        text("No raccoon", 931, 56, 18, MUTED)
    }
    rl.DrawLine(0, 111, WINDOW_WIDTH, 111, DARK_BLUE)
}

// One shared cafe backdrop, rather than three isolated UI cards.
render_cafe_room :: proc(g: ^Game) {
    rl.DrawRectangle(0, 112, WINDOW_WIDTH, 423, rl.Color{44, 65, 72, 255})
    rl.DrawRectangle(0, 112, WINDOW_WIDTH, 125, rl.Color{55, 76, 79, 255})
    rl.DrawRectangle(0, 232, WINDOW_WIDTH, 12, BROWN)
    // Long timber shelf, window frames and warm pendant lights.
    for i in 0..<3 {
        x := i32(35+i*440)
        rl.DrawRectangle(x+18, 128, 190, 86, rl.Color{31, 52, 65, 255})
        rl.DrawRectangle(x+24, 134, 178, 74, rl.Color{76, 117, 126, 255})
        rl.DrawRectangle(x+24, 185, 50, 23, rl.Color{54, 88, 96, 255})
        rl.DrawRectangle(x+146, 166, 56, 42, rl.Color{54, 88, 96, 255})
        rl.DrawRectangle(x+110, 134, 5, 74, DARK_BLUE)
        rl.DrawRectangle(x+24, 169, 178, 4, DARK_BLUE)
        rl.DrawRectangle(x+235, 198, 162, 9, BROWN)
        sprite(food_sprite(i), f32(x+284), 148, 0.60)
        rl.DrawLine(x+365, 112, x+365, 148, MUTED)
        rl.DrawCircle(x+365, 155, 26, rl.Fade(ACCENT, 0.12))
        rl.DrawCircle(x+365, 155, 10, ACCENT)
    }
    // Subtle animated steam from the display coffee. Uses simulation time so pause freezes it.
    elapsed := max(f32(0), g.duration-g.remaining)
    for i in 0..<3 {
        progress := (elapsed*f32(0.55) + f32(i)*0.33)
        progress -= f32(int(progress))
        rl.DrawCircle(337+i32(i)*3, 147-i32(progress*20), 3, rl.Fade(CREAM, 0.22*(1-progress)))
    }
    rl.DrawRectangle(0, 479, WINDOW_WIDTH, 56, rl.Color{93, 64, 54, 255})
    rl.DrawRectangle(0, 532, WINDOW_WIDTH, 5, BROWN)
}

render_student_card_background :: proc(g: ^Game, index: int) {
    rect := customer_rect(index)
    x, y := i32(rect.x), i32(rect.y)
    c := g.customers[index]
    // Keep all seats equally legible; use a small highlight for the active selection.
    if c.active && index == g.selected {
        rl.DrawRectangleRounded(rl.Rectangle{rect.x, rect.y, rect.width, 35}, 0.18, 6, rl.Fade(ACCENT, 0.20))
        rl.DrawRectangle(x+14, y+8, 4, 19, ACCENT)
    }
    if c.active {
        name_color := INK
        if index == g.selected { name_color = ACCENT }
        text(rl.TextFormat("Student %i", i32(c.id)), x+25, y+9, 21, name_color)
        if index == g.selected { text("SELECTED", x+270, y+11, 17, ACCENT) }
    } else {
        text("Open seat", x+25, y+9, 19, MUTED)
    }
}

render_student_card_front :: proc(g: ^Game, index: int) {
    rect := customer_rect(index)
    x, y := i32(rect.x), i32(rect.y)
    c := g.customers[index]
    if !c.active {
        text("Waiting for a student...", x+74, y+138, 18, MUTED)
        rl.DrawRectangle(x+12, y+215, 388, 18, BROWN)
        return
    }
    // Fixed seat + original student PNG. Variation rotates as new customers arrive.
    student_index := (c.id-1) % 3
    sprite(CP4_STUDENTS[student_index], f32(x+24), f32(y+57), 0.96)

    // Food order shown in a clear speech bubble, not a stack of overlapping labels.
    bubble := rl.Rectangle{f32(x+225), f32(y+47), 171, 124}
    rl.DrawRectangleRounded(bubble, 0.16, 8, CREAM)
    if index == g.selected { rl.DrawRectangleLinesEx(bubble, 2, ACCENT) }
    if cp5_bandit_enabled(g.difficulty) && g.bandit.target_slot == index && g.bandit.target_id == c.id {
        if g.bandit.state == .Stalking { rl.DrawRectangleLinesEx(bubble, 3, ACCENT) }
        if g.bandit.state == .Stealing { rl.DrawRectangleLinesEx(bubble, 3, RED) }
    }
    text("ORDER", x+236, y+53, 16, BG)
    line: i32 = 0 // Match the i32 screen coordinates used by Raylib
    for count, item in c.order {
        if count > 0 {
            sprite(food_sprite(item), f32(x+236), f32(y+79+line*27), 0.38)
            text(rl.TextFormat("%ix %s", i32(count), MENU[item].name),
                 x+262, y+81+line*27, 17, BG)
            line += 1
        }
    }

    // Wood counter covers feet and part of bandit's lower half to create depth.
    rl.DrawRectangle(x+12, y+212, 388, 16, rl.Color{165, 107, 73, 255})
    rl.DrawRectangle(x+12, y+225, 388, 8, BROWN)
    // This is the food the raccoon sneaks up to; gameplay sabotage still drains patience.
    for count, item in c.order {
        if count > 0 {
            sprite(food_sprite(item), f32(x+183), f32(y+189), 0.39)
            break
        }
    }
    fraction := clamp(c.patience/max(c.max_patience, f32(1)), f32(0), f32(1))
    bar := GREEN
    if fraction < 0.30 { bar = RED }
    rl.DrawRectangle(x+20, y+238, 370, 8, BG)
    rl.DrawRectangle(x+20, y+238, i32(f32(370)*fraction), 8, bar)
    text(rl.TextFormat("%.0fs patience", f64(c.patience)), x+20, y+254, 16, INK)
    if cp5_bandit_enabled(g.difficulty) && g.bandit.target_slot == index && g.bandit.target_id == c.id {
        if g.bandit.state == .Stealing { text("RAID!", x+264, y+190, 19, RED) }
        if g.bandit.state == .Stalking { text("WATCH OUT", x+250, y+190, 18, ACCENT) }
    }
}

render_shift :: proc(g: ^Game) {
    render_header(g)
    render_cafe_room(g)
    for _, i in g.customers { render_student_card_background(g, i) }
    // The continuous aisle still uses the original raccoon position and hit boxes.
    if cp5_bandit_enabled(g.difficulty) { draw_bandit(g) }
    // Join the separate seat counters into a single physical countertop.
    rl.DrawRectangle(0, 458, WINDOW_WIDTH, 17, rl.Color{165, 107, 73, 255})
    rl.DrawRectangle(0, 475, WINDOW_WIDTH, 4, BROWN)
    for _, i in g.customers { render_student_card_front(g, i) }
    if cp5_bandit_enabled(g.difficulty) { draw_bandit_loot(g) }
    // Warm foreground worktop, with a clear separation from the customer area.
    rl.DrawRectangle(0, 537, WINDOW_WIDTH, 258, rl.Color{33, 44, 49, 255})
    rl.DrawRectangle(0, 537, WINDOW_WIDTH, 5, BROWN)
    text("PREP COUNTER", 35, 566, 25, ACCENT)
    text("YOUR TRAY", 720, 566, 23, ACCENT)
    // Item keys and prices are discoverable on the buttons; counts live only in the tray.
    for item, i in MENU {
        rect := item_rect(i)
        x, y := i32(rect.x), i32(rect.y)
        color := PANEL
        if rl.CheckCollisionPointRec(rl.GetMousePosition(), rect) { color = DARK_BLUE }
        rl.DrawRectangleRounded(rect, 0.13, 7, color)
        rl.DrawRectangleLinesEx(rect, 1, rl.Fade(MUTED, 0.44))
        sprite(food_sprite(i), f32(x+12), f32(y+23), 0.93)
        text(item.name, x+80, y+17, 20, INK)
        text(rl.TextFormat("$%i", i32(item.price)), x+80, y+49, 24, GREEN)
        text(rl.TextFormat("[%i]", i32(i+1)), x+80, y+79, 16, MUTED)
    }
    rl.DrawRectangleRounded(rl.Rectangle{704, 605, 246, 106}, 0.12, 7, PANEL)
    rl.DrawRectangleLinesEx(rl.Rectangle{704, 605, 246, 106}, 1, rl.Fade(MUTED, 0.45))
    for i in 0..<ITEM_COUNT {
        x := i32(717+i*77)
        sprite(food_sprite(i), f32(x+7), 615, 0.65)
        color := MUTED
        if g.tray[i] > 0 { color = GREEN }
        text(rl.TextFormat("x%i", i32(g.tray[i])), x+17, 670, 21, color)
    }
    // Make the primary action the clearest button, but do not reveal the correct charge.
    button(SERVE_RECT, "Serve  [Space]", GREEN)
    button(CLEAR_RECT, "Clear  [C]", CREAM)
    text("Set charge", 35, 746, 24, INK)
    text("[Up / Down]", 180, 752, 17, MUTED)
    button(MINUS_RECT, "-")
    text(rl.TextFormat("$%i", i32(g.charge)), 543, 745, 30, ACCENT)
    button(PLUS_RECT, "+")
    // One contextual instruction, replacing repeated keyboard legends.
    hint: cstring = "Choose a waiting student."
    hint_color := MUTED
    if g.selected >= 0 && g.selected < MAX_CUSTOMERS && g.customers[g.selected].active {
        hint = "Match their order using the food buttons."
        if g.tray == g.customers[g.selected].order {
            hint = "Tray ready. Set the exact charge, then serve."
            hint_color = GREEN
        }
    }
    rl.DrawRectangle(0, 795, WINDOW_WIDTH, 65, BG)
    rl.DrawLine(35, 795, 1325, 795, DARK_BLUE)
    if g.feedback_time > 0 {
        hint = g.feedback
        hint_color = RED
        if g.feedback_ok { hint_color = GREEN }
    }
    text(hint, 35, 818, 21, hint_color)
    if cp5_bandit_enabled(g.difficulty) {
        text("F / click: shoo", 1000, 820, 17, MUTED)
    }
    text("P: pause / help", 1185, 820, 17, MUTED)
}

mode_selector :: proc(d: Difficulty) {
    text("CHOOSE DIFFICULTY (1 / 2 / 3)", 402, 416, 28, ACCENT)
    for i in 0..<3 {
        rect := mode_rect(i)
        selected := int(d) == i
        color := PANEL
        if selected { color = DARK_BLUE }
        rl.DrawRectangleRounded(rect, 0.12, 6, color)
        outline := MUTED
        if selected { outline = GREEN }
        rl.DrawRectangleLinesEx(rect, 3, outline)
        if i == 0 {
            text("1  EASY", i32(rect.x)+18, 462, 27, GREEN)
            text("No bandit  /  relaxed", i32(rect.x)+18, 500, 19, INK)
        } else if i == 1 {
            text("2  MEDIUM", i32(rect.x)+18, 462, 27, ACCENT)
            text("Bandit  /  steady rush", i32(rect.x)+18, 500, 19, INK)
        } else {
            text("3  HARD", i32(rect.x)+18, 462, 27, RED)
            text("Fast rush  /  fierce bandit", i32(rect.x)+18, 500, 17, INK)
        }
    }
}

render_title :: proc(g: ^Game) {
    text("The between-classes rush is here!", 397, 198, 30, ACCENT)
    text("Choose a difficulty, make orders, and protect the students.", 326, 238, 22, MUTED)
    rl.DrawRectangleRounded(rl.Rectangle{225, 284, 910, 118}, 0.15, 8, PANEL)
    sprite(CP4_STUDENTS[0], 292, 288, 0.68)
    sprite(CP4_STUDENTS[1], 463, 288, 0.68)
    sprite(CP4_STUDENTS[2], 633, 288, 0.68)
    if cp5_bandit_enabled(g.difficulty) {
        sprite(CP4_SPRITE, 919, 287, 0.68)
    } else {
        text("BANDIT FREE!", 915, 330, 23, GREEN)
    }
    mode_selector(g.difficulty)
    button(START_RECT, "ENTER / Full shift")
    button(DEMO_RECT, "D / 4-minute demo", GREEN)
    center_text("Serve the target number of orders before the bell to win.", 715, 21, INK)
    center_text("Need a hand? Open the quick guide [H].", 755, 19, MUTED)
}

render_results :: proc(g: ^Game) {
    if g.served >= g.goal && g.goal > 0 {
        center_text("SHIFT SUCCESS!", 148, 43, GREEN)
    } else {
        center_text("SHIFT ENDED - TRY AGAIN", 148, 39, ACCENT)
    }
    center_text(rl.TextFormat("Goal: %i / %i orders", i32(g.served), i32(g.goal)), 201, 22, MUTED)
    text(rl.TextFormat("%s  |  Served %i  Left %i  Unfinished %i  Mistakes %i",
         cp5_label(g.completed_difficulty), i32(g.served), i32(g.missed), i32(g.unfinished), i32(g.mistakes)), 302, 233, 23, INK)
    text(rl.TextFormat("Revenue $%i   |   Raccoon defenses %i   Raids %i",
         i32(g.revenue), i32(g.bandit.defended), i32(g.bandit.raids)), 359, 275, 22, ACCENT)
    text("YOUR SHIFT AT A GLANCE", 325, 305, 25, GREEN)
    for i in 0..<3 {
        text(rl.TextFormat("PHASE %i: spawned %i   served %i   left %i   raids %i",
            i32(i+1), i32(g.phase_spawned[i]), i32(g.phase_served[i]),
            i32(g.phase_missed[i]), i32(g.phase_raids[i])), 308, 343+i32(i)*24, 19, INK)
    }
    mode_selector(g.difficulty)
    button(START_RECT, "ENTER / New shift")
    button(DEMO_RECT, "D / 4-minute demo", GREEN)
    center_text("T: title   |   I: replay story   |   M: mute   |   F12: screenshot", 757, 20, MUTED)
}

render_game :: proc(g: ^Game) {
    rl.ClearBackground(BG)
    // Shared masthead in menus, plus the larger gameplay status panels during shifts.
    if g.state == .Title || g.state == .Results {
        rl.DrawRectangle(0, 0, WINDOW_WIDTH, 115, rl.Color{21, 31, 44, 255})
        text("CAMPUS CAFE", 40, 22, 47, ACCENT)
        text("A LITTLE CAFE. A BIG CAMPUS RUSH.", 42, 84, 18, MUTED)
        draw_help_button()
    }
    switch g.state {
    case .Intro: render_intro(g)
    case .Title: render_title(g)
    case .Results: render_results(g)
    case .Playing, .Paused:
        render_shift(g)
        if g.state == .Paused {
            rl.DrawRectangle(0, 0, WINDOW_WIDTH, WINDOW_HEIGHT, rl.Color{11, 18, 28, 225})
            text("SHIFT PAUSED", 522, 315, 43, ACCENT)
            text("P / Escape / Enter: resume", 506, 392, 25, INK)
            text("T: return to title", 552, 442, 22, MUTED)
            text("Customers and raccoon AI are frozen.", 458, 498, 22, GREEN)
            center_text("H: quick guide", 548, 22, MUTED)
            draw_help_button()
        }
    }
    if menu_help_available(g.state) && g.help_open { render_menu_help(g) }
}
