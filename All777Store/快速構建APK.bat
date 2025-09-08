@echo off
echo ========================================
echo    ALL777Store APK 快速構建工具
echo ========================================
echo.

echo 正在檢查項目結構...
if not exist "app\src\main\java\com\all777store\app\MainActivity.java" (
    echo 錯誤: 找不到 MainActivity.java 文件
    pause
    exit /b 1
)

if not exist "app\src\main\AndroidManifest.xml" (
    echo 錯誤: 找不到 AndroidManifest.xml 文件
    pause
    exit /b 1
)

echo ✅ 項目結構檢查完成
echo.

echo 選擇構建方法:
echo 1. 使用 Android Studio (需要安裝 Android Studio)
echo 2. 上傳到 GitHub 自動構建 (推薦)
echo 3. 使用在線構建服務
echo 4. 查看構建說明
echo.

set /p choice="請選擇 (1-4): "

if "%choice%"=="1" goto android_studio
if "%choice%"=="2" goto github_build
if "%choice%"=="3" goto online_build
if "%choice%"=="4" goto show_help
goto invalid_choice

:android_studio
echo.
echo 📱 Android Studio 構建方法:
echo 1. 下載並安裝 Android Studio: https://developer.android.com/studio
echo 2. 打開 Android Studio
echo 3. 選擇 "Open an existing Android Studio project"
echo 4. 導航到當前目錄並打開
echo 5. 等待項目同步完成
echo 6. 點擊 Build → Build Bundle(s) / APK(s) → Build APK(s)
echo 7. APK 將生成在 app\build\outputs\apk\debug\ 目錄
echo.
pause
goto end

:github_build
echo.
echo 🚀 GitHub 自動構建方法:
echo 1. 創建 GitHub 帳戶 (如果沒有)
echo 2. 創建新的 Repository
echo 3. 將整個 Android\All777Store 文件夾上傳到 GitHub
echo 4. GitHub Actions 將自動構建 APK
echo 5. 在 Actions 標籤頁下載構建好的 APK
echo.
echo 已為您準備好 GitHub Actions 配置文件: .github\workflows\build.yml
echo.
pause
goto end

:online_build
echo.
echo 🌐 在線構建服務:
echo 1. AppVeyor: https://www.appveyor.com/
echo 2. Travis CI: https://travis-ci.com/
echo 3. Bitrise: https://www.bitrise.io/
echo 4. Codemagic: https://codemagic.io/
echo.
echo 這些服務都支持免費的 Android 項目構建
echo.
pause
goto end

:show_help
echo.
echo 📖 詳細構建說明:
type "構建說明.md"
echo.
pause
goto end

:invalid_choice
echo.
echo ❌ 無效選擇，請重新運行腳本
pause
goto end

:end
echo.
echo 感謝使用 ALL777Store APK 構建工具！
echo 如有問題，請查看 構建說明.md 文件
pause
