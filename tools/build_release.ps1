param([string[]]$RuntimeDlls = @())
$ErrorActionPreference = 'Stop'
Set-Location (Split-Path $PSScriptRoot -Parent)
if (-not (Get-Command odin -ErrorAction SilentlyContinue)) { throw 'Odin not found. Install the same Windows toolchain used for CP6.' }
New-Item -ItemType Directory -Path dist -Force | Out-Null
$zip = Join-Path (Get-Location) 'dist/CampusCafe-Windows-x64.zip'
$log = Join-Path (Get-Location) 'dist/build-and-test.log'
# Remove any previous candidate so a failed rebuild cannot masquerade as the latest release.
Remove-Item -LiteralPath $zip -Force -ErrorAction SilentlyContinue
Remove-Item -LiteralPath "$zip.sha256.txt" -Force -ErrorAction SilentlyContinue
$required = @('src/main.odin','README.md','ATTRIBUTION.md','data/tuning.txt','data/spawn.txt','data/ai.txt','data/difficulty/easy.txt','data/difficulty/medium.txt','data/difficulty/hard.txt','assets/coffee.png','assets/sandwich.png','assets/muffin.png','assets/snack_bandit.png','assets/student_1.png','assets/student_2.png','assets/student_3.png','assets/audio/cafe_theme.wav','assets/audio/served.wav','assets/audio/mistake.wav','assets/audio/defend.wav','assets/audio/finish.wav')
foreach ($file in $required) { if (-not (Test-Path -LiteralPath $file -PathType Leaf)) { throw "Missing required game file: $file" } }
Start-Transcript -Path $log -Force | Out-Null
try {
    Write-Host "Build date: $(Get-Date -Format o)"
    & odin version
    & odin test src -define:ODIN_TEST_THREADS=1
    if ($LASTEXITCODE -ne 0) { throw 'Tests failed. No release was created.' }
    & odin build src -out:CampusCafe.exe
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path CampusCafe.exe)) { throw 'Build failed.' }
    $stage = Join-Path (Get-Location) 'release-stage'
    if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
    New-Item -ItemType Directory -Path $stage | Out-Null
    Copy-Item CampusCafe.exe,assets,data,README.md,ATTRIBUTION.md $stage -Recurse
    foreach ($dll in $RuntimeDlls) { Copy-Item -LiteralPath $dll -Destination $stage }
    # Preserve the notices for the actual installed toolchain where available.
    $noticeDir = Join-Path $stage 'licenses'
    New-Item -ItemType Directory -Path $noticeDir | Out-Null
    Copy-Item 'docs/DEPENDENCY-NOTICES.md' -Destination $noticeDir
    $odinDir = Split-Path (Get-Command odin).Source -Parent
    $roots = @($odinDir, (Split-Path $odinDir -Parent))
    foreach ($notice in @(@{Path='LICENSE';Name='Odin-LICENSE.txt'}, @{Path='vendor/raylib/LICENSE';Name='Raylib-LICENSE.txt'})) {
        $found = $false
        foreach ($root in $roots) {
            $candidate = Join-Path $root $notice.Path
            if (Test-Path -LiteralPath $candidate -PathType Leaf) {
                Copy-Item -LiteralPath $candidate -Destination (Join-Path $noticeDir $notice.Name)
                $found = $true
                break
            }
        }
        if (-not $found) { Write-Warning "Could not locate $($notice.Name). Include the correct notice from your installed toolchain before publication." }
    }
    Copy-Item 'tools/PLAY.cmd' -Destination $stage
@'
Extract the entire ZIP. Double-click PLAY.cmd or open CampusCafe.exe in this folder.
Keep assets and data next to the executable. Enter = full shift, D = four-minute demo.
See README.md for controls. This candidate requires a real test on a second Windows PC before publication.
'@ | Set-Content (Join-Path $stage 'PLAY.txt')
    Compress-Archive -Path "$stage\*" -DestinationPath $zip -Force
    $hash = (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash
    Set-Content -LiteralPath "$zip.sha256.txt" -Value "$hash  CampusCafe-Windows-x64.zip"
    Write-Host "Candidate release: $zip"
    Write-Host "SHA256: $hash"
    Write-Host 'Extract and test this exact ZIP on another Windows machine before publishing.'
} finally { Stop-Transcript | Out-Null }
