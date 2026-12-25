# Differential test of the encoder against an independent decoder: encodes
# generated sources, decodes each stream with ffmpeg (any error is fatal) and
# requires the decoded frames to equal the encoder's reconstruction.
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tests\verify_encoder_ffmpeg.ps1 -Ffmpeg PATH
param([Parameter(Mandatory = $true)][string]$Ffmpeg, [string]$Daomai = 'daomai')
$root = Split-Path $PSScriptRoot -Parent
$dir = Join-Path $root 'work\enc_verify'
New-Item -ItemType Directory -Force $dir | Out-Null
$exe = Join-Path $dir 'h264_encode.exe'
& $Daomai build (Join-Path $root 'tools\h264_encode.tg') --path $root --strict --release -o $exe
if ($LASTEXITCODE -ne 0) { Write-Host 'FAILED (build)'; exit 1 }

# name, width, height, lavfi source, frames, encoder options
$cases = @(
    @('crop',    320, 180, 'testsrc2=size=320x180:rate=30', 40, '--bitrate 600000 --slices 3 --gop 16'),
    @('qp0',     176, 144, 'testsrc2=size=176x144:rate=30', 12, '--qp 0 --slices 2'),
    @('qp12',    176, 144, 'mandelbrot=size=176x144:rate=30', 20, '--qp 12'),
    @('qp51',    176, 144, 'testsrc2=size=176x144:rate=30', 20, '--qp 51 --slices 9'),
    @('noise0',  96, 80, 'nullsrc=size=96x80:rate=30,geq=random(1)*255:random(2)*255:random(3)*255', 8, '--qp 0'),
    @('noise30', 192, 128, 'nullsrc=size=192x128:rate=30,geq=random(1)*255:random(2)*255:random(3)*255', 10, '--qp 30 --slices 8'),
    @('pan',     352, 288, 'testsrc2=size=704x576:rate=30,crop=352:288:n*7:n*3', 40, '--qp 28 --slices 4'),
    @('fastpan', 256, 144, 'mandelbrot=size=1024x576:rate=30,crop=256:144:n*29:n*13', 24, '--qp 24'),
    @('life',    320, 240, 'life=size=320x240:rate=30:seed=1:mold=10:ratio=0.1:death_color=#C83232:life_color=#00ff00', 40, '--bitrate 400000 --idr-every 11'),
    @('tiny',    16, 16, 'testsrc2=size=16x16:rate=30', 20, '--qp 20'),
    @('narrow',  18, 130, 'testsrc2=size=18x130:rate=30', 20, '--qp 22 --slices 3'),
    @('workers', 640, 360, 'testsrc2=size=640x360:rate=30', 40, '--bitrate 1500000 --slices 8 --procs 4 --idr-every 13')
)
$failed = 0
foreach ($c in $cases) {
    $name, $w, $h, $src, $n, $opt = $c
    $yuv = Join-Path $dir "$name.yuv"
    $bits = Join-Path $dir "$name.h264"
    $rec = Join-Path $dir "$name.rec"
    $dec = Join-Path $dir "$name.dec"
    & $Ffmpeg -v error -y -f lavfi -i $src -frames:v $n -pix_fmt yuv420p -f rawvideo $yuv
    $report = & $exe $yuv $w $h $bits --recon $rec ($opt -split ' ')
    if ($LASTEXITCODE -ne 0) { Write-Host "FAILED $name (encoder exit $LASTEXITCODE)"; $failed++; continue }
    $log = & $Ffmpeg -v warning -xerror -err_detect explode -y -i $bits -f rawvideo -pix_fmt yuv420p $dec 2>&1
    if ($LASTEXITCODE -ne 0 -or $log) { Write-Host "FAILED $name (decode) $log"; $failed++; continue }
    $want = (Get-Item $yuv).Length
    if ((Get-Item $dec).Length -ne $want -or (Get-FileHash $dec).Hash -ne (Get-FileHash $rec).Hash) {
        Write-Host "FAILED $name (decoded frames differ from the reconstruction)"; $failed++; continue
    }
    Write-Host "ok $name  $($report -join '  ')"
}
if ($failed -gt 0) { Write-Host "FAILED: $failed case(s)"; exit 1 }
Write-Host 'ALL STREAMS MATCH'
exit 0
