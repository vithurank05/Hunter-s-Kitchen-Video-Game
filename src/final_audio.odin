package cafe
import rl "vendor:raylib"

Cafe_Audio :: struct {
    ready, muted: bool,
    music: rl.Music,
    served, mistake, defend, finish: rl.Sound,
}
load_cafe_audio :: proc() -> Cafe_Audio {
    rl.InitAudioDevice()
    a := Cafe_Audio{ready = rl.IsAudioDeviceReady()}
    if !a.ready { return a }
    a.music = rl.LoadMusicStream("assets/audio/cafe_theme.wav")
    a.served = rl.LoadSound("assets/audio/served.wav")
    a.mistake = rl.LoadSound("assets/audio/mistake.wav")
    a.defend = rl.LoadSound("assets/audio/defend.wav")
    a.finish = rl.LoadSound("assets/audio/finish.wav")
    rl.SetMusicVolume(a.music, 0.32)
    rl.SetSoundVolume(a.served, 0.45)
    rl.SetSoundVolume(a.mistake, 0.40)
    rl.SetSoundVolume(a.defend, 0.40)
    rl.SetSoundVolume(a.finish, 0.45)
    rl.PlayMusicStream(a.music)
    return a
}
unload_cafe_audio :: proc(a: ^Cafe_Audio) {
    if a.ready {
        rl.StopMusicStream(a.music)
        rl.UnloadMusicStream(a.music)
        rl.UnloadSound(a.served)
        rl.UnloadSound(a.mistake)
        rl.UnloadSound(a.defend)
        rl.UnloadSound(a.finish)
        rl.CloseAudioDevice()
    }
}
update_cafe_audio :: proc(a: ^Cafe_Audio, before: Game, after: ^Game) {
    if !a.ready { return }
    if rl.IsKeyPressed(.M) {
        a.muted = !a.muted
        volume: f32 = 1
        if a.muted { volume = 0 }
        rl.SetMasterVolume(volume)
    }
    rl.UpdateMusicStream(a.music)
    if before.state != .Playing { return }
    if after.served > before.served { rl.PlaySound(a.served) }
    if after.mistakes > before.mistakes || after.missed > before.missed || after.bandit.raids > before.bandit.raids { rl.PlaySound(a.mistake) }
    if after.bandit.defended > before.bandit.defended { rl.PlaySound(a.defend) }
    if after.state == .Results { rl.PlaySound(a.finish) }
}
