@echo off
cd /d "c:\Users\yuvra\OneDrive\Desktop\learning\flutter\arjun-kumar"
flutter build apk --debug > "%TEMP%\flutter_output.txt" 2>&1
echo EXIT_CODE=%ERRORLEVEL% >> "%TEMP%\flutter_output.txt"
