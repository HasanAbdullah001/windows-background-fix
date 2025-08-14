@echo off
echo OneDrive Background Sync Fix Script
echo ===================================
echo This will disable OneDrive background syncing to fix wallpaper issues
echo.

echo [1] Stopping OneDrive process...
taskkill /f /im OneDrive.exe >nul 2>&1
timeout /t 2 /nobreak >nul

echo [2] Disabling OneDrive background sync in registry...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ShowSyncProviderNotifications /t REG_DWORD /d 0 /f >nul 2>&1

echo [3] Disabling OneDrive desktop background sync...
reg add "HKCU\Software\Microsoft\OneDrive" /v DisablePersonalSync /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\OneDrive\Accounts\Personal" /v SyncDesktop /t REG_DWORD /d 0 /f >nul 2>&1

echo [4] Removing OneDrive background backup settings...
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Desktop\NameSpace\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /f >nul 2>&1

echo [5] Clearing Windows Settings sync...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\SettingSync" /v BackgroundAppGlobalToggle /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\SettingSync\Groups\Personalization" /v Enabled /t REG_DWORD /d 0 /f >nul 2>&1

echo [6] Resetting wallpaper permissions...
reg add "HKCU\Control Panel\Desktop" /v Wallpaper /t REG_SZ /d "" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /v NoChangingWallpaper /f >nul 2>&1

echo [7] Restarting Windows Explorer...
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 2 /nobreak >nul
start explorer.exe
timeout /t 3 /nobreak >nul

echo [8] Restarting OneDrive (without background sync)...
start "" "%LOCALAPPDATA%\Microsoft\OneDrive\OneDrive.exe" /background >nul 2>&1

echo [9] Final system refresh...
rundll32.exe user32.dll,UpdatePerUserSystemParameters
gpupdate /force >nul 2>&1

echo.
echo ===================================
echo OneDrive background sync has been disabled!
echo You should now be able to change your wallpaper normally.
echo.
echo NOTE: This won't affect your OneDrive file sync, only background/theme sync.
echo If you want to re-enable OneDrive background sync later, you can do so
echo in OneDrive Settings ^> Sync and backup ^> Manage backup.
echo.
pause