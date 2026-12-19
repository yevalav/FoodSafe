@echo off
cd /d "%USERPROFILE%\Documents\FoodSafe"
title FoodSafe - CMD

echo ===== FOODSAFE =====
echo.
echo Git:
git --version
echo.
echo Flutter:
flutter --version
echo.
echo Aktueller Branch und Git-Status:
git status
echo.
echo Flutter-Status:
flutter doctor
echo.
cmd /k