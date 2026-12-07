package cafe

import rl "vendor:raylib"
import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

// All AI tuning is in data/ai.txt. These defaults let the game operate if it is missing.
CP4_Config :: struct {
    patrol_speed: f32,
    chase_speed: f32,
    retreat_speed: f32,
    scan_seconds: f32,
    sabotage_seconds: f32,
    patience_damage_per_second: f32,
    stun_seconds: f32,
    shoo_range: f32,
}
CP4_CONFIG := CP4_Config{
    patrol_speed = 105, chase_speed = 190, retreat_speed = 250,
    scan_seconds = 4, sabotage_seconds = 2.8,
    patience_damage_per_second = 7, stun_seconds = 1.5,
    shoo_range = 155,
}
CP4_SPRITE: rl.Texture2D
CP4_STUDENTS: [3]rl.Texture2D

load_cp4_students :: proc() -> [3]rl.Texture2D {
    textures := [3]rl.Texture2D{
        rl.LoadTexture("assets/student_1.png"),
        rl.LoadTexture("assets/student_2.png"),
        rl.LoadTexture("assets/student_3.png"),
    }
    for tex, i in textures {
        if tex.id != 0 {
            fmt.printf("BOOT: student_%d.png loaded once into GPU memory\n", i+1)
        } else {
            fmt.eprintf("BOOT ERROR: student_%d.png missing\n", i+1)
        }
    }
    return textures
}
unload_cp4_student_assets :: proc() {
    for texture in CP4_STUDENTS { rl.UnloadTexture(texture) }
}


load_cp4_config :: proc() -> CP4_Config {
    c := CP4_CONFIG
    bytes, err := os.read_entire_file("data/ai.txt", context.allocator)
    if err != nil {
        fmt.println("CP4: using built-in AI defaults (data/ai.txt missing)")
        return c
    }
    defer delete(bytes)
    it := string(bytes)
    for line in strings.split_lines_iterator(&it) {
        cleaned := strings.trim_space(line)
        if len(cleaned) == 0 || cleaned[0] == '#' { continue }
        key, separator, raw := strings.partition(cleaned, "=")
        if separator == "" { continue }
        value, ok := strconv.parse_f32(strings.trim_space(raw))
        if !ok || value <= 0 { continue }
        switch strings.trim_space(key) {
        case "patrol_speed": c.patrol_speed = value
        case "chase_speed": c.chase_speed = value
        case "retreat_speed": c.retreat_speed = value
        case "scan_seconds": c.scan_seconds = value
        case "sabotage_seconds": c.sabotage_seconds = value
        case "patience_damage_per_second": c.patience_damage_per_second = value
        case "stun_seconds": c.stun_seconds = value
        case "shoo_range": c.shoo_range = value
        }
    }
    fmt.printf("CP4 AI loaded: patrol %.0f, stalk %.0f, scan %.1fs\n", c.patrol_speed, c.chase_speed, c.scan_seconds)
    return c
}

bandit_state_label :: proc(state: Bandit_State) -> cstring {
    switch state {
    case .Patrol: return "PATROL"
    case .Stalking: return "STALKING"
    case .Stealing: return "SABOTAGING"
    case .Stunned: return "STUNNED"
    case .Retreating: return "RETREATING"
    }
    return "UNKNOWN"
}

// Customer cards occupy fixed positions, so 1D seek/arrive steering is enough.
// The bandit moves in the rear aisle behind the students: no walls or A* graph to traverse.
bandit_target_x :: proc(slot: int) -> f32 {
    return customer_rect(slot).x + 185
}

// Deterministic selection: chase the MOST URGENT active order.
// Ties are broken by lower slot index, which makes the AI reproducible in tests.
bandit_choose_target :: proc(g: ^Game) -> int {
    best := -1
    lowest_patience := f32(100000)
    for c, i in g.customers {
        if c.active && c.patience < lowest_patience {
            lowest_patience = c.patience
            best = i
        }
    }
    return best
}

// Seek + arrive movement: cap displacement and slow near a goal, never overshoot.
bandit_move_toward :: proc(b: ^Bandit, goal, speed, dt: f32) -> bool {
    delta := goal - b.x
    distance := abs(delta)
    if distance < 2 { b.x = goal; return true }
    slow_factor := clamp(distance / f32(65), f32(0.28), f32(1))
    step := min(distance, speed * slow_factor * dt)
    if delta < 0 { b.x -= step } else { b.x += step }
    return abs(goal-b.x) < 2
}

bandit_mouse_hit :: proc(g: ^Game) -> bool {
    b := &g.bandit
    pos := rl.GetMousePosition()
    // Sprite center; shooing should work on the enlarged raccoon, not an invisible tiny box.
    return abs(pos.x-b.x) < 48 && abs(pos.y-b.y) < 65
}

bandit_shoo_requested :: proc(g: ^Game, a: Actions) -> bool {
    b := &g.bandit
    if b.state == .Stunned || b.state == .Retreating { return false }
    // F works only when defending the student you have selected.
    by_selected := false
    if a.shoo && g.selected >= 0 && g.customers[g.selected].active {
        by_selected = abs(b.x-bandit_target_x(g.selected)) <= CP4_CONFIG.shoo_range
    }
    // Clicking the moving sprite itself is an alternative precise interaction.
    mouse_hit := false
    if a.shoo_mouse {
        mouse_hit = bandit_mouse_hit(g)
    }
    return by_selected || mouse_hit
}

update_bandit :: proc(g: ^Game, a: Actions, dt: f32) {
    b := &g.bandit
    if bandit_shoo_requested(g, a) {
        b.state = .Stunned
        b.state_timer = CP4_CONFIG.stun_seconds
        b.target_slot = -1
        b.defended += 1
        set_feedback(g, "Bandit chased away! Student orders protected.", true)
        return
    }
    switch b.state {
    case .Patrol:
        dest := f32(1260)
        if !b.patrol_right { dest = 89 }
        if bandit_move_toward(b, dest, CP4_CONFIG.patrol_speed, dt) {
            b.patrol_right = !b.patrol_right
        }
        b.scan_timer -= dt
        if b.scan_timer <= 0 {
            target := bandit_choose_target(g)
            if target >= 0 {
                b.target_slot = target
                b.target_id = g.customers[target].id
                b.state = .Stalking
            } else {
                b.scan_timer = cp5_mode(g.difficulty).bandit_scan_seconds
            }
        }
    case .Stalking:
        target := b.target_slot
        if target < 0 || target >= MAX_CUSTOMERS || !g.customers[target].active || g.customers[target].id != b.target_id {
            b.state = .Retreating
            b.target_slot = -1
        } else if bandit_move_toward(b, bandit_target_x(target), CP4_CONFIG.chase_speed, dt) {
            b.state = .Stealing
            b.state_timer = CP4_CONFIG.sabotage_seconds
        }
    case .Stealing:
        target := b.target_slot
        if target < 0 || target >= MAX_CUSTOMERS || !g.customers[target].active || g.customers[target].id != b.target_id {
            b.state = .Retreating
            b.target_slot = -1
        } else {
            // Real gameplay interaction: the targeted student's patience drains faster.
            c := &g.customers[target]
            c.patience = max(f32(0), c.patience - cp5_mode(g.difficulty).bandit_damage_per_second*dt)
            b.state_timer -= dt
            if b.state_timer <= 0 || c.patience <= 0 {
                b.raids += 1
                g.phase_raids[cp5_phase(g)] += 1
                b.state = .Retreating
                b.target_slot = -1
                set_feedback(g, "Bandit raid! That student lost extra patience.", false)
            }
        }
    case .Stunned:
        b.state_timer -= dt
        if b.state_timer <= 0 { b.state = .Retreating }
    case .Retreating:
        if bandit_move_toward(b, 1300, CP4_CONFIG.retreat_speed, dt) {
            b.state = .Patrol
            b.patrol_right = false
            b.scan_timer = cp5_mode(g.difficulty).bandit_scan_seconds
            b.target_slot = -1
        }
    }
}

// Lightweight HUD stays in the top bar; sprites are drawn independently in
// the card scene so the bandit can actually appear BEHIND the students.
draw_bandit_hud :: proc(g: ^Game) {
    b := &g.bandit
    panel := rl.Rectangle{854, 125, 471, 65}
    rl.DrawRectangleRounded(panel, 0.18, 8, rl.Color{34, 53, 66, 255})
    rl.DrawRectangleLinesEx(panel, 1, MUTED)
    text(rl.TextFormat("RACCOON: %s", bandit_state_label(b.state)), 872, 134, 21, GREEN)
    text(rl.TextFormat("Defended: %i   Raids: %i", i32(b.defended), i32(b.raids)), 872, 162, 17, INK)
}

draw_bandit :: proc(g: ^Game) {
    b := &g.bandit
    wobble := f32(0)
    if i32(rl.GetTime()*6)%2 == 0 && b.state != .Stunned { wobble = -3 }
    if b.state == .Stealing {
        rl.DrawCircle(i32(b.x), i32(b.y)-20, 51, rl.Fade(RED, 0.22))
        text("!", i32(b.x)+37, i32(b.y)-59, 28, RED)
        // Food is rendered later in the foreground, after the student cards.
    }
    if b.state == .Stunned {
        rl.DrawCircle(i32(b.x), i32(b.y)-17, 50, rl.Fade(GREEN, 0.27))
        text("Zz", i32(b.x)+24, i32(b.y)-65, 22, GREEN)
    }
    if CP4_SPRITE.id != 0 {
        // One cached sprite, animated by position, rendered behind student portraits.
        rl.DrawTextureEx(CP4_SPRITE, rl.Vector2{b.x-42, b.y-55+wobble}, 0, 0.65, rl.WHITE)
    } else {
        rl.DrawCircle(i32(b.x), i32(b.y), 25, ACCENT)
    }
}

// Draw the food in front of the cards as the raccoon's paw appears to grab it.
// Rendering has no effect on the underlying order/price validation.
draw_bandit_loot :: proc(g: ^Game) {
    b := &g.bandit
    if b.state != .Stealing || b.target_slot < 0 || b.target_slot >= MAX_CUSTOMERS { return }
    c := &g.customers[b.target_slot]
    if !c.active || c.id != b.target_id { return }
    wobble := f32(0)
    if i32(rl.GetTime()*5)%2 == 0 { wobble = -5 }
    for count, i in c.order {
        if count > 0 {
            food := CP3_ASSETS.coffee
            if i == 1 { food = CP3_ASSETS.sandwich }
            if i == 2 { food = CP3_ASSETS.muffin }
            if food.id != 0 {
                rl.DrawTextureEx(food, rl.Vector2{b.x+47, b.y-45+wobble}, 0, 0.53, rl.WHITE)
            }
            break
        }
    }
    text("SNATCH!", i32(b.x)+20, i32(b.y)-72, 16, RED)
}
