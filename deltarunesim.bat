set "GAME=%LOCALAPPDATA%\com.deltarunesim.launcher\game\files"
set "PORT=8099"
set "TRY=0"
set "PYARGS="
set "BR="

cd /d "%GAME%"
if not exist "index.html" goto nopage

set "PYEXE=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
if exist "%PYEXE%" goto pyok
set "PYEXE=py"
set "PYARGS=-3"
where py >nul 2>nul
if errorlevel 1 goto nopy
:pyok

:pick
"%PYEXE%" %PYARGS% -c "import socket;s=socket.socket();s.bind(('127.0.0.1',%PORT%));s.close()" 2>nul
if not errorlevel 1 goto run
set /a PORT+=1
set /a TRY+=1
if %TRY% GEQ 15 goto noport
goto pick

:run
start "" /b "%PYEXE%" %PYARGS% -m http.server %PORT% --bind 127.0.0.1
timeout /t 2 /nobreak >nul

if exist "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe" set "BR=%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe"
if not defined BR if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "BR=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not defined BR if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "BR=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"

if defined BR goto app
echo.
echo  Chrome NOT FOUND - opening default browser instead
echo.
start "" http://127.0.0.1:%PORT%
goto done
:app
start "" "%BR%" --app=http://127.0.0.1:%PORT% --js-flags=--max-old-space-size=25000
:done

echo.
echo  Game:  http://127.0.0.1:%PORT%
echo  Stop:  close this window
echo.
pause
exit /b 0

:nopage
echo.
echo  index.html NOT FOUND
echo  Folder: %GAME%
echo.
pause
exit /b 1

:nopy
echo.
echo  Python NOT FOUND
echo.
pause
exit /b 1

:noport
echo.
echo  No free port found (tried 15)
echo  Run: netsh interface ipv4 show excludedportrange protocol=tcp
echo.
pause
exit /b 1
'@