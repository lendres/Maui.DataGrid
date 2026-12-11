@echo off
setlocal
title Copy NuGets to Local Testing

pushd "%~1\bin\Release" || exit /b 1

set "destination=..\..\..\..\NuGetTesting"
if not exist "%destination%\." mkdir "%destination%"
if not exist "%destination%\." (
    popd
    exit /b 1
)

for %%F in (*.nupkg) do (
    echo Copying the file: %%F
    copy /y "%%F" "%destination%" >nul || (
        popd
        exit /b 1
    )
)

popd
exit /b 0
