# Runs the tests of tigr_h264 from a clean checkout.
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Daomai PATH]
# gen_enc_vectors.tg is a generator, not a test.
param([string]$Daomai = 'daomai')
$root = Split-Path $PSScriptRoot -Parent
$out = Join-Path ([IO.Path]::GetTempPath()) ('tigr_h264-tests-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory $out | Out-Null
$failed = 0

$tests = @('test_bits', 'test_limits')
# the encoder supports Windows x64 native builds only, and needs the mem video kernels
$probe = Join-Path $out 'probe.tg'
Set-Content $probe -Encoding ascii "import mem`ndef main():`n    print(mem.sad_u8_rect(0, 4, 0, 4, 4, 4))`nmain()"
& $Daomai build $probe -o (Join-Path $out 'probe.exe') *> $null
if ($env:OS -ne 'Windows_NT') { Write-Host 'SKIPPED test_encoder: the encoder supports Windows only' }
elseif ($LASTEXITCODE -eq 0) { $tests += 'test_encoder' }
else { Write-Host 'SKIPPED test_encoder: this compiler has no mem video kernels' }

foreach ($test in $tests) {
    $exe = Join-Path $out "$test.exe"
    & $Daomai build (Join-Path $PSScriptRoot "$test.tg") --path $root --path (Join-Path $PSScriptRoot 'support') --strict --release -o $exe
    if ($LASTEXITCODE -ne 0) { Write-Host "FAILED $test (build)"; $failed++ }
    else {
        & $exe
        if ($LASTEXITCODE -ne 0) { Write-Host "FAILED $test (exit $LASTEXITCODE)"; $failed++ }
    }
}

Remove-Item -Recurse -Force $out
if ($failed -gt 0) { Write-Host "FAILED: $failed test file(s)"; exit 1 }
Write-Host 'ALL TEST FILES PASSED'
exit 0
