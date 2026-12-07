package cafe
import rl "vendor:raylib"
import "core:fmt"
main :: proc() {
    rl.InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, "Campus Cafe")
    if !rl.IsWindowReady() { return }
    defer rl.CloseWindow()
    rl.SetExitKey(rl.KeyboardKey(0))
    rl.SetTargetFPS(60)
    CP3_TUNING = load_cp3_tuning()
    CP3_ASSETS = load_cp3_assets()
    defer unload_cp3_assets()
    // CP4 follows the same load-at-boot resource discipline as CP3.
    CP4_CONFIG = load_cp4_config()
    cp5_load_all()
    CP4_SPRITE = rl.LoadTexture("assets/snack_bandit.png")
    CP4_STUDENTS = load_cp4_students()
    if CP4_SPRITE.id != 0 { fmt.println("BOOT: raccoon chef bandit loaded once") }
    defer unload_cp4_student_assets()
    defer rl.UnloadTexture(CP4_SPRITE)
    audio := load_cafe_audio()
    defer unload_cafe_audio(&audio)
    capture_index: i32 = 0
    game := Game{state = .Intro, difficulty = .Medium, selected = -1, feedback = "Welcome to Campus Cafe"}
    for !rl.WindowShouldClose() {
        actions := read_actions(game.state, game.help_open)
        dt := min(rl.GetFrameTime(), f32(0.1))
        before := game
        update_game(&game, actions, dt)
        update_cafe_audio(&audio, before, &game)
        rl.BeginDrawing()
        render_game(&game)
        if audio.ready && audio.muted { text("MUTED", 1240, 8, 17, MUTED) }
        rl.EndDrawing()
        if rl.IsKeyPressed(.F12) {
            capture_index += 1
            // Keep prior genuine captures even after replaying or restarting.
            for rl.FileExists(rl.TextFormat("capture_%03i.png", capture_index)) {
                capture_index += 1
            }
            rl.TakeScreenshot(rl.TextFormat("capture_%03i.png", capture_index))
        }
    }
}
