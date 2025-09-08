@echo off
echo 正在構建 ALL777Store APK...
echo.

REM 檢查是否安裝了 Android SDK
if not exist "%ANDROID_HOME%" (
    echo 錯誤: 未找到 ANDROID_HOME 環境變量
    echo 請確保已安裝 Android SDK 並設置 ANDROID_HOME 環境變量
    pause
    exit /b 1
)

REM 檢查是否安裝了 Gradle
gradle --version >nul 2>&1
if errorlevel 1 (
    echo 錯誤: 未找到 Gradle
    echo 請確保已安裝 Gradle 並添加到 PATH 環境變量
    pause
    exit /b 1
)

echo 開始構建...
echo.

REM 清理項目
echo 清理項目...
call gradle clean

REM 構建 APK
echo 構建 APK...
call gradle assembleRelease

if errorlevel 1 (
    echo.
    echo 構建失敗！
    pause
    exit /b 1
)

echo.
echo 構建成功！
echo APK 文件位置: app\build\outputs\apk\release\app-release.apk
echo.

REM 複製 APK 到項目根目錄
if exist "app\build\outputs\apk\release\app-release.apk" (
    copy "app\build\outputs\apk\release\app-release.apk" "..\..\All777Store.apk"
    echo APK 已複製到: ..\..\All777Store.apk
)

echo.
echo 構建完成！
pause