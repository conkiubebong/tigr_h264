# Encoder benchmark: fps and PSNR of a native release build on generated
# 720p and 1080p sources, with 1 and several processes; every stream is also
# decoded with ffmpeg and compared with the encoder's reconstruction.
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tests\bench_encoder.ps1 -Ffmpeg PATH
param(
    [Parameter(Mandatory = $true)][string]$Ffmpeg,
    [string]$Daomai = 'daomai',
    [int]$Frames = 120,
    [int[]]$Procs = @(1, 8, 18)
)
$root = Split-Path $PSScriptRoot -Parent
$dir = Join-Path $root 'work\enc_bench'
New-Item -ItemType Directory -Force $dir | Out-Null
$exe = Join-Path $dir 'h264_encode.exe'
& $Daomai build (Join-Path $root 'tools\h264_encode.tg') --path $root --strict --release -o $exe
if ($LASTEXITCODE -ne 0) { Write-Host 'FAILED (build)'; exit 1 }

$failed = 0
foreach ($size in @(@('720p', 1280, 720, 4000000), @('1080p', 1920, 1080, 8000000))) {
    $label, $w, $h, $rate = $size
    $sources = @(
        @('testsrc2', "testsrc2=size=${w}x${h}:rate=30", 'null'),
        @('mandelbrot+noise', "mandelbrot=size=${w}x${h}:rate=30", 'noise=alls=6:allf=t:all_seed=1')
    )
    foreach ($source in $sources) {
        $name, $src, $filter = $source
        $yuv = Join-Path $dir "$label-$name.yuv"
        & $Ffmpeg -v error -y -f lavfi -i $src -frames:v $Frames -vf $filter -pix_fmt yuv420p -f rawvideo $yuv
        foreach ($p in $Procs) {
            $slices = 1
            if ($p -gt 1) { $slices = 2 * $p }
            $bits = Join-Path $dir 'out.h264'
            $rec = Join-Path $dir 'out.rec'
            $dec = Join-Path $dir 'out.dec'
            # timing run without writing the reconstruction
            $report = & $exe $yuv $w $h $bits --bitrate $rate --slices $slices --procs $p
            & $exe $yuv $w $h $bits --bitrate $rate --slices $slices --procs $p --recon $rec | Out-Null
            $log = & $Ffmpeg -v warning -xerror -err_detect explode -y -i $bits -f rawvideo -pix_fmt yuv420p $dec 2>&1
            $match = 'MATCH'
            if ($LASTEXITCODE -ne 0 -or $log -or (Get-FileHash $dec).Hash -ne (Get-FileHash $rec).Hash) { $match = 'MISMATCH'; $failed++ }
            Write-Host "$label $name procs=$p slices=$slices $match | $($report -join ' | ')"
        }
        Remove-Item $yuv
    }
}
if ($failed -gt 0) { exit 1 }
exit 0
