@ECHO OFF

PUSHD ..
Vendor\premake\Windows\premake5.exe --file=Build-Sandbox.lua vs2022
POPD

PAUSE