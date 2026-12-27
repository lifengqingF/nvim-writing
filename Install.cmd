@echo off
setlocal
if not defined LOCALAPPDATA exit /b 1
set "dest=%LOCALAPPDATA%\nvim"
if defined XDG_CONFIG_HOME set "dest=%XDG_CONFIG_HOME%\nvim"
set "site=%LOCALAPPDATA%\nvim-data\site"
if defined NVIM_APPNAME goto custom
if exist "%dest%" goto existing
if defined XDG_DATA_HOME set "site=%XDG_DATA_HOME%\nvim-data\site"
for /d %%P in ("%site%\pack\*") do if exist "%%P\start\zen-mode*" goto existing
if not exist "%~dp0plugin\zen_center.lua" goto failed
if not exist "%~dp0pack\writing\start\zen-mode.nvim\plugin\zen-mode.vim" goto failed
mkdir "%dest%" || goto failed
xcopy "%~dp0plugin" "%dest%\plugin" /E /I /Q || goto failed
xcopy "%~dp0pack" "%dest%\pack" /E /I /Q || goto failed
echo Installed in "%dest%". Restart Neovim and type :ZenMode
if not defined NVIM_INSTALL_QUIET pause
exit /b 0
:existing
echo Existing configuration or Zen Mode detected. No changes made.
echo See README.md to try this as a separate profile.
goto stop
:custom
echo Custom NVIM_APPNAME detected. See README.md for separate profile instructions.
goto stop
:failed
echo Installation incomplete. Check that the ZIP was fully extracted and the destination is writable.
:stop
if not defined NVIM_INSTALL_QUIET pause
exit /b 1

