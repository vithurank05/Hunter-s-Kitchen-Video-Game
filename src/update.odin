package cafe
import rl "vendor:raylib"
order_total :: proc(order: [ITEM_COUNT]int) -> int {
    total := 0
    for count, i in order { total += count * MENU[i].price }
    return total
}
clear_tray :: proc(g: ^Game) { g.tray = {}; g.charge = 0 }
first_active :: proc(g: ^Game) -> int {
    for c, i in g.customers { if c.active { return i } }
    return -1
}
set_feedback :: proc(g: ^Game, message: cstring, ok: bool) {
    g.feedback = message; g.feedback_ok = ok; g.feedback_time = 3
}
start_shift :: proc(g: ^Game, duration: f32) {
    chosen := g.difficulty // Preserve difficulty when rebuilding Game for a new shift.
    g^ = Game{state = .Playing, difficulty = chosen, selected = -1, duration = duration, remaining = duration,
              feedback = "Select food, set the price, then serve.", feedback_time = 4, feedback_ok = true,
              bandit = Bandit{state = .Patrol, x = 86, y = 411, target_slot = -1,
                              scan_timer = cp5_mode(chosen).bandit_scan_seconds, patrol_right = true,
                              debug_visible = true}}
    target := cp5_mode(chosen).goal_per_minute * duration / 60
    g.goal = max(1, int(target))
    if f32(g.goal) < target { g.goal += 1 }
    spawn_customer(g)
    g.spawn_timer = cp5_spawn_delay(g)
}
spawn_customer :: proc(g: ^Game) {
    for &c, i in g.customers {
        if c.active { continue }
        m := cp5_mode(g.difficulty)
        progress := clamp(1 - g.remaining/max(g.duration, f32(1)), f32(0), f32(1))
        phase := cp5_phase(g)
        count := phase + 1
        patience := max(f32(5), m.customer_patience - m.patience_decay * progress)
        g.next_id += 1
        c = Customer{active = true, id = g.next_id, patience = patience, max_patience = patience}
        for _ in 0..<count { c.order[int(rl.GetRandomValue(0, ITEM_COUNT-1))] += 1 }
        g.phase_spawned[phase] += 1
        if g.selected < 0 { g.selected = i }
        return
    }
}
select_customer :: proc(g: ^Game, index: int) {
    if index < 0 || index >= MAX_CUSTOMERS || !g.customers[index].active || index == g.selected { return }
    g.selected = index
    clear_tray(g)
    // CP6 readability fix: previously the tray reset silently on customer switch.
    set_feedback(g, "Switched student: tray and price reset.", true)
}
cycle_customer :: proc(g: ^Game, direction: int) {
    for offset in 1..=MAX_CUSTOMERS {
        index := (max(g.selected, 0) + direction*offset + MAX_CUSTOMERS*2) % MAX_CUSTOMERS
        if g.customers[index].active { select_customer(g, index); return }
    }
}
serve_order :: proc(g: ^Game) {
    if g.selected < 0 || g.selected >= MAX_CUSTOMERS || !g.customers[g.selected].active {
        set_feedback(g, "No student waiting. A new order will arrive soon.", false); return
    }
    c := &g.customers[g.selected]
    correct_food := g.tray == c.order
    if !correct_food || g.charge != order_total(c.order) {
        g.mistakes += 1
        c.patience = max(0, c.patience - 3)
        if !correct_food { set_feedback(g, "Wrong food: clear the tray and check the order.", false) }
        else { set_feedback(g, "Wrong price: add the menu prices and try again.", false) }
        return
    }
    g.served += 1
    g.phase_served[cp5_phase(g)] += 1
    g.revenue += g.charge
    c.active = false
    g.selected = first_active(g)
    clear_tray(g)
    set_feedback(g, "Order served! Payment received.", true)
}
update_game :: proc(g: ^Game, a: Actions, dt: f32) {
    // Keep modal input isolated even when actions are supplied by a test.
    if menu_help_available(g.state) {
        if a.help_toggle { g.help_open = !g.help_open; return }
        if g.help_open { return }
    }
    switch g.state {
    case .Intro:
        g.intro_elapsed += dt
        if a.start || g.intro_elapsed >= INTRO_SECONDS { g.state = .Title }
    case .Title, .Results:
        if a.story { g.state = .Intro; g.intro_elapsed = 0; return }
        if a.difficulty_choice >= 1 && a.difficulty_choice <= 3 {
            g.difficulty = Difficulty(a.difficulty_choice-1)
        }
        if a.start { start_shift(g, CP3_TUNING.shift_seconds) }
        else if a.demo { start_shift(g, CP3_TUNING.demo_seconds) }
        else if a.title { g.state = .Title }
    case .Paused:
        if a.title { g.state = .Title }
        else if a.pause || a.start { g.state = .Playing }
    case .Playing:
        if a.pause { g.state = .Paused; return }
        update_shift(g, a, dt)
    }
}
// CP6: finalize exactly once. Preserve the distinction between a timed-out
// customer (missed) and an order that remained queued when the bell rang.
cp6_finish_shift :: proc(g: ^Game) {
    g.completed_difficulty = g.difficulty
    g.unfinished = 0
    for c in g.customers {
        if c.active { g.unfinished += 1 }
    }
    g.state = .Results
    cp5_print_shift_report(g)
}

update_shift :: proc(g: ^Game, a: Actions, dt: f32) {
    g.remaining = max(0, g.remaining - dt)
    if g.remaining <= 0 {
        cp6_finish_shift(g)
        return
    }
    g.feedback_time = max(0, g.feedback_time - dt)
    for &c in g.customers {
        if !c.active { continue }
        c.patience = max(0, c.patience - dt)
        if c.patience <= 0 {
            c.active = false; g.missed += 1
            g.phase_missed[cp5_phase(g)] += 1
            set_feedback(g, "A student left. Keep going!", false)
        }
    }
    if g.selected >= 0 && !g.customers[g.selected].active {
        g.selected = first_active(g)
        clear_tray(g)
        // CP6 clarity: inform the player why the tray and price were cleared.
        set_feedback(g, "Selected student left: tray and price reset.", false)
    }
    g.spawn_timer -= dt
    if g.spawn_timer <= 0 {
        spawn_customer(g)
        g.spawn_timer = cp5_spawn_delay(g)
    }
    // A click on the overlapping bandit sprite is a shoo, not a student selection.
    bandit_clicked := cp5_bandit_enabled(g.difficulty) && a.shoo_mouse &&
        g.bandit.state != .Stunned && g.bandit.state != .Retreating && bandit_mouse_hit(g)
    if a.customer_slot >= 0 && !bandit_clicked { select_customer(g, a.customer_slot) }
    if a.previous { cycle_customer(g, -1) }
    if a.next { cycle_customer(g, 1) }
    if a.clear {
        clear_tray(g)
        set_feedback(g, "Tray cleared. Build the order again.", true)
    }
    if g.selected >= 0 {
        for add, i in a.add { if add { g.tray[i] = min(g.tray[i]+1, 3) } }
        g.charge = clamp(g.charge+a.price_delta, 0, 30)
    }
    if a.serve { serve_order(g) }
    // CP4: AI runs only during active gameplay, after normal order processing.
    if cp5_bandit_enabled(g.difficulty) { update_bandit(g, a, dt) }
}
