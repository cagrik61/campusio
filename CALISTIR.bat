@echo off
chcp 65001 > NUL
cd /d "%~dp0"
echo.
if not exist "android" (
  echo === Ilk kurulum: Flutter proje dosyalari olusturuluyor ===
  call C:\src\flutter\bin\flutter.bat create --project-name campusio --org com.campusio --platforms android,web,windows .
)
call C:\src\flutter\bin\flutter.bat pub get
echo.
echo === CampusIO baslatiliyor (ilk derleme 1-2 dk surebilir) ===
echo Hazir olunca Edge kendiliginden acilacak. Bos sayfa gorursen F5 ile yenile.
echo Kapatmak icin bu pencerede q tusuna bas.
echo.
start "" cmd /c "timeout /t 60 /nobreak > NUL & start msedge http://localhost:8080"
call C:\src\flutter\bin\flutter.bat run -d web-server --web-port 8080
pause
