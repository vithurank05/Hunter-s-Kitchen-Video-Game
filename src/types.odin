package cafe
import rl "vendor:raylib"
Game_State :: enum { Title, Playing, Paused, Results, Intro }
Difficulty :: enum { Easy, Medium, Hard }
Item :: enum { Coffee, Sandwich, Muffin }
ITEM_COUNT :: 3
MAX_CUSTOMERS :: 3
WINDOW_WIDTH :: 1360
WINDOW_HEIGHT :: 860
SHIFT_SECONDS :: f32(600)
DEMO_SECONDS :: f32(240)
Menu_Item :: struct { name: cstring, price: int }
MENU := [ITEM_COUNT]Menu_Item{{"Coffee", 3}, {"Sandwich", 5}, {"Muffin", 4}}
Customer :: struct {
    active: bool,
    id: int,
    order: [ITEM_COUNT]int,
    patience, max_patience: f32,
}
// CP4: the bandit is an explicit state machine, stored as gameplay data.
Bandit_State :: enum { Patrol, Stalking, Stealing, Stunned, Retreating }
Bandit :: struct {
    state: Bandit_State,
    x: f32,
    y: f32,
    target_slot: int,
    target_id: int, // identity protects a reused customer slot
    scan_timer: f32,
    state_timer: f32,
    patrol_right: bool,
    raids: int,
    defended: int,
    debug_visible: bool,
}
Game :: struct {
    bandit: Bandit,
    state: Game_State,
    difficulty: Difficulty,
    completed_difficulty: Difficulty, // Preserve result label when selecting the next shift.
    // CP5 instrumentation: non-fabricated counts recorded during each shift phase.
    phase_spawned, phase_served, phase_missed, phase_raids: [3]int,
    customers: [MAX_CUSTOMERS]Customer,
    selected: int,
    tray: [ITEM_COUNT]int,
    charge: int,
    remaining, duration, spawn_timer: f32,
    next_id, served, missed, mistakes, revenue: int,
    // CP6: orders still waiting at the bell are not the same as customers who left.
    unfinished: int,
    goal: int,
    intro_elapsed: f32,
    help_open: bool, // Modal instructions on title/results/pause; not a new game mode.
    feedback: cstring,
    feedback_time: f32,
    feedback_ok: bool,
}
Actions :: struct {
    start, demo, pause, title, serve, clear: bool,
    story: bool,
    help_toggle: bool,
    add: [ITEM_COUNT]bool,
    previous, next: bool,
    price_delta: int,
    customer_slot: int,
    shoo: bool,
    shoo_mouse: bool,
    difficulty_choice: int, // 0 means unchanged; 1/2/3 map to Easy/Medium/Hard
}
// Screen rectangles are shared by renderer and input handling.
customer_rect :: proc(i: int) -> rl.Rectangle { return {f32(35+i*440), 246, 412, 278} }
item_rect :: proc(i: int) -> rl.Rectangle { return {f32(35+i*218), 605, 204, 106} }
SERVE_RECT :: rl.Rectangle{969, 608, 358, 58}
CLEAR_RECT :: rl.Rectangle{969, 673, 203, 43}
MINUS_RECT :: rl.Rectangle{458, 735, 55, 48}
PLUS_RECT :: rl.Rectangle{635, 735, 55, 48}
// Difficulty selection on Title/Results never overlaps with service controls.
mode_rect :: proc(i: int) -> rl.Rectangle { return {f32(207+i*316), 453, 300, 77} }
START_RECT :: rl.Rectangle{510, 560, 340, 59}
DEMO_RECT :: rl.Rectangle{510, 630, 340, 59}
