@echo off
REM Generator GCODE CADA v3.0 - Szybkie uruchomienie w przeglądarce
REM =================================================================

Echo.
Echo ════════════════════════════════════════════════════════
Echo   🚀 Generator GCODE CADA v3.0 - Szybkie Uruchomienie
Echo ════════════════════════════════════════════════════════
Echo.

set APLIKACJA=generator v2.0.html
set SCIEZKA=%USERPROFILE%\Desktop\wrok\%APLIKACJA%

if not exist "%SCIEZKA%" (
    Echo ❌ Błąd: Plik nie znaleziony!
    Echo 📍 Szukane w: %SCIEZKA%
    Echo.
    pause
    exit /b 1
)

Echo 📂 Ścieżka:  %SCIEZKA%
Echo ⏳ Otwieranie w przeglądarce...
Echo.

start "" "%SCIEZKA%"

Echo ✅ Plik otwarty!
Echo.
Echo 💡 Wskazówka: Jeśli przeglądarka się nie otworzyła automatycznie,
Echo             skopiuj tę ścieżkę do paska adresu:
Echo             %SCIEZKA%
Echo.
Echo 📌 Dodatkowe opcje uruchomienia:
Echo    - start-server.ps1  : Uruchom na lokalnym serwerze (port 8888)
Echo    - DEPLOYMENT_GUIDE.md: Szczegółowy poradnik wdrażania
Echo.
pause
