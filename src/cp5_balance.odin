package cafe
import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

// CP5 uses one independently editable file per difficulty. Fallbacks are used
// only if a file is missing; values from disk are used in all gameplay paths.
CP5_Mode :: struct {
    customer_patience: f32,
    patience_decay: f32,
    spawn_interval: f32,
    spawn_acceleration: f32,
    second_order_phase: f32,
    third_order_phase: f32,
    bandit_enabled: bool,
    bandit_scan_seconds: f32,
    bandit_damage_per_second: f32,
    goal_per_minute: f32,
}

CP5_MODES := [3]CP5_Mode{
    {52, 6, 13, 2, 0.55, 0.83, false, 6, 0, 2.5},
    {40, 10, 10, 4, 0.38, 0.74, true, 5, 5, 3},
    {36, 18, 8, 5, 0.25, 0.58, true, 3, 9, 3.5},
}

cp5_label :: proc(d: Difficulty) -> cstring {
    switch d {
    case .Easy: return "EASY"
    case .Medium: return "MEDIUM"
    case .Hard: return "HARD"
    }
    return "MEDIUM"
}
cp5_mode :: proc(d: Difficulty) -> CP5_Mode { return CP5_MODES[int(d)] }
cp5_bandit_enabled :: proc(d: Difficulty) -> bool { return d != .Easy && cp5_mode(d).bandit_enabled }

cp5_load_one :: proc(path: string, fallback: CP5_Mode) -> CP5_Mode {
    m := fallback
    bytes, err := os.read_entire_file(path, context.allocator)
    if err != nil {
        fmt.eprintf("CP5 WARNING: missing %s; using fallback\n", path)
        return m
    }
    defer delete(bytes)
    it := string(bytes)
    for line in strings.split_lines_iterator(&it) {
        cleaned := strings.trim_space(line)
        if len(cleaned) == 0 || cleaned[0] == '#' { continue }
        key, separator, raw := strings.partition(cleaned, "=")
        if separator == "" { continue }
        val, ok := strconv.parse_f32(strings.trim_space(raw))
        if !ok { continue }
        switch strings.trim_space(key) {
        case "customer_patience": if val > 0 { m.customer_patience = val }
        case "patience_decay": if val >= 0 { m.patience_decay = val }
        case "spawn_interval": if val > 0 { m.spawn_interval = val }
        case "spawn_acceleration": if val >= 0 { m.spawn_acceleration = val }
        case "second_order_phase": if val > 0 && val < 1 { m.second_order_phase = val }
        case "third_order_phase": if val > 0 && val < 1 { m.third_order_phase = val }
        case "bandit_enabled": m.bandit_enabled = val >= 0.5
        case "bandit_scan_seconds": if val > 0 { m.bandit_scan_seconds = val }
        case "bandit_damage_per_second": if val >= 0 { m.bandit_damage_per_second = val }
        case "goal_per_minute": if val > 0 { m.goal_per_minute = val }
        }
    }
    // Invalid input cannot invert difficulty phases or make spawns nonpositive.
    m.customer_patience = clamp(m.customer_patience, f32(5), f32(180))
    m.patience_decay = clamp(m.patience_decay, f32(0), f32(50))
    m.spawn_interval = clamp(m.spawn_interval, f32(1), f32(60))
    m.spawn_acceleration = clamp(m.spawn_acceleration, f32(0), m.spawn_interval-f32(0.5))
    m.second_order_phase = clamp(m.second_order_phase, f32(0.05), f32(0.90))
    m.third_order_phase = clamp(m.third_order_phase, m.second_order_phase+f32(0.01), f32(0.99))
    m.bandit_scan_seconds = clamp(m.bandit_scan_seconds, f32(0.5), f32(30))
    m.bandit_damage_per_second = clamp(m.bandit_damage_per_second, f32(0), f32(50))
    m.goal_per_minute = clamp(m.goal_per_minute, f32(0.5), f32(12))
    return m
}

cp5_load_all :: proc() {
    CP5_MODES[0] = cp5_load_one("data/difficulty/easy.txt", CP5_MODES[0])
    CP5_MODES[1] = cp5_load_one("data/difficulty/medium.txt", CP5_MODES[1])
    CP5_MODES[2] = cp5_load_one("data/difficulty/hard.txt", CP5_MODES[2])
    for m, i in CP5_MODES {
        fmt.printf("CP5 loaded %s: patience %.0f, spawn %.1f, decay %.1f, bandit=%v\n",
                   cp5_label(Difficulty(i)), m.customer_patience, m.spawn_interval,
                   m.patience_decay, m.bandit_enabled)
    }
}

cp5_phase :: proc(g: ^Game) -> int {
    if g.duration <= 0 { return 0 }
    progress := clamp(1 - g.remaining/g.duration, f32(0), f32(1))
    m := cp5_mode(g.difficulty)
    if progress >= m.third_order_phase { return 2 }
    if progress >= m.second_order_phase { return 1 }
    return 0
}

cp5_spawn_delay :: proc(g: ^Game) -> f32 {
    m := cp5_mode(g.difficulty)
    progress := clamp(1 - g.remaining/max(g.duration, f32(1)), f32(0), f32(1))
    return max(f32(0.5), m.spawn_interval-m.spawn_acceleration*progress)
}

cp5_print_shift_report :: proc(g: ^Game) {
    fmt.printf("CP5/6 RESULT %s | served=%d missed=%d unfinished=%d mistakes=%d defended=%d raids=%d revenue=%d\n",
               cp5_label(g.difficulty), g.served, g.missed, g.unfinished, g.mistakes,
               g.bandit.defended, g.bandit.raids, g.revenue)
    for i in 0..<3 {
        fmt.printf("CP5 phase %d | arrivals=%d served=%d left=%d raids=%d\n",
                   i+1, g.phase_spawned[i], g.phase_served[i],
                   g.phase_missed[i], g.phase_raids[i])
    }
}

cp5_bandit_label :: proc(d: Difficulty) -> cstring {
    if cp5_bandit_enabled(d) { return "ON" }
    return "OFF"
}
