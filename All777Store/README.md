# ALL777Store Android App

這是一個封裝 https://all777store.com/ 網站的 Android WebView 應用程式。

## 功能特點

- 🌐 完整的 WebView 瀏覽器功能
- 📱 響應式設計，適配各種屏幕尺寸
- 🔒 安全的網路連接
- 📥 支持文件下載
- 🔄 自動緩存和離線支持
- 🎨 原生 Android 界面

## 系統要求

- Android 5.0 (API 21) 或更高版本
- 網路連接

## 構建說明

### 環境準備

1. 安裝 Android Studio
2. 安裝 Android SDK (API 21+)
3. 設置 ANDROID_HOME 環境變量
4. 安裝 Gradle

### 構建 APK

1. 打開命令提示符
2. 導航到項目目錄
3. 運行構建腳本：
   ```bash
   build-apk.bat
   ```

### 手動構建

```bash
# 清理項目
gradle clean

# 構建 APK
gradle assembleRelease
```

## 安裝說明

1. 在 Android 設備上啟用"未知來源"安裝
2. 將 APK 文件傳輸到設備
3. 點擊 APK 文件進行安裝

## 權限說明

- **INTERNET**: 訪問網路內容
- **ACCESS_NETWORK_STATE**: 檢查網路狀態
- **WRITE_EXTERNAL_STORAGE**: 下載文件到存儲
- **REQUEST_INSTALL_PACKAGES**: 安裝其他應用程式

## 技術規格

- **包名**: com.all777store.app
- **最低 SDK**: 21 (Android 5.0)
- **目標 SDK**: 34 (Android 14)
- **架構**: 通用 APK

## 自定義配置

如需修改目標網站，請編輯 `MainActivity.java` 中的 `TARGET_URL` 常量。

## 故障排除

### 構建失敗
- 確保已正確安裝 Android SDK
- 檢查 ANDROID_HOME 環境變量
- 確保 Gradle 版本兼容

### 應用程式無法加載網站
- 檢查網路連接
- 確認目標網站可訪問
- 檢查防火牆設置

## 聯繫信息

如有問題，請聯繫開發團隊。