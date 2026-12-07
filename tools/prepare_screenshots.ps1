$ErrorActionPreference = 'Stop'
Set-Location (Split-Path $PSScriptRoot -Parent)
Add-Type -AssemblyName System.Drawing
$shots = @(Get-ChildItem -Filter 'capture_*.png' -File | Sort-Object Name)
if ($shots.Count -lt 5) { throw 'Capture at least five genuine gameplay frames with F12 first.' }
New-Item -ItemType Directory -Path 'store/screenshots' -Force | Out-Null
$i = 0
foreach ($shot in $shots) {
    $i++
    $source = [System.Drawing.Image]::FromFile($shot.FullName)
    $bitmap = New-Object System.Drawing.Bitmap 1920,1080
    $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
    try {
        $graphics.Clear([System.Drawing.Color]::Black)
        $graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $scale = [Math]::Min(1920.0 / $source.Width, 1080.0 / $source.Height)
        $w = [int][Math]::Round($source.Width * $scale)
        $h = [int][Math]::Round($source.Height * $scale)
        $x = [int]((1920 - $w) / 2); $y = [int]((1080 - $h) / 2)
        $graphics.DrawImage($source, $x, $y, $w, $h)
        $target = Join-Path (Get-Location) ('store/screenshots/gameplay_{0:D2}.png' -f $i)
        $bitmap.Save($target, [System.Drawing.Imaging.ImageFormat]::Png)
        Write-Host $target
    } finally { $graphics.Dispose(); $bitmap.Dispose(); $source.Dispose() }
}
