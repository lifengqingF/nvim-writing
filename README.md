# Neovim for writing

English spelling highlights, automatic corrections to choose from, and a centered writing window. Tested with Neovim 0.9.1 on Windows. Neovim itself is a separate install.

## Quick install on Windows

For a fresh setup with Git and Neovim installed, run this in PowerShell.

~~~powershell
git clone https://github.com/lifengqingF/nvim-writing.git "$env:LOCALAPPDATA\nvim"
~~~

Restart Neovim and run :ZenMode. To update a cloned installation, run the following.

~~~powershell
git -C "$env:LOCALAPPDATA\nvim" pull --ff-only
~~~

## Windows without Git

1. Download the ZIP and extract it completely.
2. Close Neovim. Double-click Install.cmd in the extracted folder.
3. Open Neovim and run :ZenMode. Repeat the command to leave.

The installer copies plugin and pack into %LOCALAPPDATA%\nvim by default. It stops if that directory exists. It also respects XDG_CONFIG_HOME. Keep the extracted folder if you want a backup.

## Try a separate profile

If you already have a configuration, open PowerShell in the folder containing Install.cmd and run the following. This copies the setup to a fresh folder and launches it once.

~~~powershell
$base = if ($env:XDG_CONFIG_HOME) { $env:XDG_CONFIG_HOME } else { $env:LOCALAPPDATA }
$profilePath = Join-Path $base 'nvim-writing'
if (Test-Path $profilePath) { throw 'The writing profile already exists.' }
New-Item -ItemType Directory -Path $profilePath -ErrorAction Stop
Copy-Item -Path plugin,pack -Destination $profilePath -Recurse -ErrorAction Stop
cmd /c "set NVIM_APPNAME=nvim-writing&& nvim"
~~~

To open it again, run just the last command. Launching nvim normally still uses your original settings.

## macOS and Linux

Copy the plugin and pack folders into a new ~/.config/nvim-writing directory. If XDG_CONFIG_HOME is set, use that directory in place of ~/.config. Launch with NVIM_APPNAME=nvim-writing nvim. These platforms have not been tested.

## Writing

Type suguestion and pause for 350 ms before pressing Space. Use Ctrl+N or Ctrl+P to select, Ctrl+Y to accept, and Ctrl+E to dismiss. In Normal mode, use ]s and [s to move between spelling errors and z= to see corrections.

Zen Mode keeps the cursor centered even at the start of a document. The centering code uses the bundled plugin's layout functions. Retest it before upgrading the plugin.

Includes [zen-mode.nvim](https://github.com/folke/zen-mode.nvim) by folke under the [Apache License 2.0](pack/writing/start/zen-mode.nvim/LICENSE). The bundled runtime comes from the installed snapshot. The three custom scripts are in plugin/.

