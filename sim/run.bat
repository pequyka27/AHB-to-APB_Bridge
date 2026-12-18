@echo off
setlocal

cd /d "%~dp0"

set TEST=%~1
if "%TEST%"=="" set TEST=base_test
set SEED=%~2
if "%SEED%"=="" set SEED=1

call xvlog -sv -L uvm -f filelist.f
if errorlevel 1 exit /b %errorlevel%

call xelab tb_top -debug typical -s top_sim -L uvm
if errorlevel 1 exit /b %errorlevel%

call xsim top_sim -sv_seed %SEED% -testplusarg "UVM_TESTNAME=%TEST%" -R
endlocal
