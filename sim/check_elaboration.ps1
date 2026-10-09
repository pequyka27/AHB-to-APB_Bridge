param([string]$Verilator = 'verilator_bin.exe')
$ErrorActionPreference = 'Stop'
$compiler = (Get-Command $Verilator -ErrorAction Stop).Source
$savedPath = $env:PATH
$env:PATH = (Split-Path -Parent $compiler) + [IO.Path]::PathSeparator + $savedPath
Push-Location $PSScriptRoot
try {
    New-Item -ItemType Directory -Path 'build' -Force | Out-Null
    foreach ($rd in 0,1) {
        foreach ($wd in 0,1) {
            $log = "build/elaboration-r$rd-w$wd.log"
            & $compiler --lint-only --language 1364-2005 --top-module cmsdk_ahb_to_apb "-GREGISTER_RDATA=$rd" "-GREGISTER_WDATA=$wd" -f rtl.f *> $log
            $compilerExit = $LASTEXITCODE
            if ($compilerExit -ne 0) { Get-Content -LiteralPath $log; throw "Bridge elaboration failed: R=$rd W=$wd" }
            Write-Output "PASS bridge R=$rd W=$wd"
        }
    }
    & $compiler --lint-only --language 1364-2005 --top-module cmsdk_apb_test_slave -f rtl.f *> 'build/elaboration-slave.log'
    if ($LASTEXITCODE -ne 0) { Get-Content -LiteralPath 'build/elaboration-slave.log'; throw 'Test-slave elaboration failed.' }
    Write-Output 'PASS test slave; no functional/UVM tests ran.'
} finally { Pop-Location; $env:PATH = $savedPath }
