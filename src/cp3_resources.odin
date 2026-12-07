package cafe

import rl "vendor:raylib"
import "core:os"
import "core:strings"
import "core:strconv"
import "core:fmt"

// Defaults are safe fallbacks; the actual values are read from disk at startup.
CP3_Tuning :: struct {
    customer_patience: f32,
    patience_decay: f32,
    shift_seconds: f32,
    demo_seconds: f32,
    spawn_interval: f32,
    spawn_acceleration: f32,
    second_order_phase: f32,
    third_order_phase: f32,
}
CP3_Assets :: struct {
    coffee: rl.Texture2D,
    sandwich: rl.Texture2D,
    muffin: rl.Texture2D,
}
CP3_TUNING: CP3_Tuning
CP3_ASSETS: CP3_Assets

cp3_load_values :: proc(path: string, result: ^CP3_Tuning) {
    bytes, err := os.read_entire_file(path, context.allocator)
    if err != nil {
        fmt.eprintf("CP3: missing %s (run from project root)\n", path)
        return
    }
    defer delete(bytes)
    content := string(bytes)
    it := content
    for line in strings.split_lines_iterator(&it) {
        cleaned_line := strings.trim_space(line)
        if len(cleaned_line) == 0 || cleaned_line[0] == '#' { continue }
        key, separator, raw := strings.partition(cleaned_line, "=")
        if separator == "" { continue }
        v, ok := strconv.parse_f32(strings.trim_space(raw))
        if !ok || v <= 0 { continue }
        switch strings.trim_space(key) {
        case "customer_patience": result.customer_patience = v
        case "patience_decay": result.patience_decay = v
        case "shift_seconds": result.shift_seconds = v
        case "demo_seconds": result.demo_seconds = v
        case "spawn_interval": result.spawn_interval = v
        case "spawn_acceleration": result.spawn_acceleration = v
        case "second_order_phase": result.second_order_phase = v
        case "third_order_phase": result.third_order_phase = v
        }
    }
}
load_cp3_tuning :: proc() -> CP3_Tuning {
    t := CP3_Tuning{
        customer_patience = 34, patience_decay = 14,
        shift_seconds = 600, demo_seconds = 240,
        spawn_interval = 9, spawn_acceleration = 5,
        second_order_phase = 0.33, third_order_phase = 0.66,
    }
    cp3_load_values("data/tuning.txt", &t)
    cp3_load_values("data/spawn.txt", &t)
    t.shift_seconds = clamp(t.shift_seconds, f32(30), f32(3600))
    t.demo_seconds = clamp(t.demo_seconds, f32(30), f32(3600))
    fmt.printf("CP3 settings: patience=%.1f shift=%.1f spawn=%.1f\n", t.customer_patience, t.shift_seconds, t.spawn_interval)
    return t
}
load_cp3_assets :: proc() -> CP3_Assets {
    // Called once on boot, before the main game loop begins.
    assets := CP3_Assets{
        coffee = rl.LoadTexture("assets/coffee.png"),
        sandwich = rl.LoadTexture("assets/sandwich.png"),
        muffin = rl.LoadTexture("assets/muffin.png"),
    }
    if assets.coffee.id != 0 {
        fmt.println("BOOT: coffee.png loaded once into GPU memory")
    } else {
        fmt.eprintln("BOOT ERROR: assets/coffee.png could not be loaded")
    }
    if assets.sandwich.id != 0 {
        fmt.println("BOOT: sandwich.png loaded once into GPU memory")
    } else {
        fmt.eprintln("BOOT ERROR: assets/sandwich.png could not be loaded")
    }
    if assets.muffin.id != 0 {
        fmt.println("BOOT: muffin.png loaded once into GPU memory")
    } else {
        fmt.eprintln("BOOT ERROR: assets/muffin.png could not be loaded")
    }
    return assets
}
unload_cp3_assets :: proc() {
    rl.UnloadTexture(CP3_ASSETS.coffee)
    rl.UnloadTexture(CP3_ASSETS.sandwich)
    rl.UnloadTexture(CP3_ASSETS.muffin)
}
cp3_draw_sprite :: proc(texture: rl.Texture2D, x, y: i32) {
    if texture.id == 0 { return }
    // Same cached texture reused every frame.
    rl.DrawTextureEx(texture, rl.Vector2{f32(x), f32(y)}, 0, 0.70, rl.Color{255, 255, 255, 255})
}
