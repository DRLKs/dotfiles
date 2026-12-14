# DRLKs’ dotfiles

My keyboard-driven Arch Linux desktop runs Hyprland on Wayland. I start it from a TTY, use Alacritty and Yazi for most file work, and dictate into the focused window with a local Whisper model. The desktop uses the Dracula palette and JetBrainsMono Nerd Font.

![Illustrated shortcut guide showing Alacritty and Yazi tiled side by side in Hyprland](docs/media/shortcuts.png)

<details>
<summary>Watch the workspace shortcuts in action · 10 seconds</summary>

![Animated illustration showing a terminal opening, Yazi tiling beside it, and Yazi moving to workspace 2](docs/media/workspaces.gif)

[Open the MP4](docs/media/workspaces.mp4)

</details>

## Try the workflow

Start on workspace 1. Press **Super + T** to open a terminal, then **Super + Shift + E** to tile Yazi beside it. With Yazi focused, press **Super + Shift + 2** to send it to workspace 2. **Super + 2** takes you there. Use **Super + 1** to return to the terminal.

| Shortcut | Action |
| --- | --- |
| Super + Space | Launch an app with Fuzzel |
| Super + B | Open Firefox |
| Super + E | Open Thunar |
| Super + arrow key | Focus a neighboring window |
| Super + 1–9 or 0 | Switch to a workspace (0 selects 10) |
| Super + Shift + number | Move the focused window to that workspace |
| Super + V / F / W | Toggle floating / toggle fullscreen / close |
| Super + S | Capture a screen region with Hyprshot |
| Super + D | Start or stop [dictation](#dictation) |
| Super + L | Lock the session |

## Install on Arch Linux

Review [install.sh](install.sh) before running it. For just one application, copy its files from [config](config/) and skip the installer.

> [!IMPORTANT]
> The installer upgrades the system, installs official and AUR packages through pacman and yay, and links the configs into your home directory. It replaces existing symlinks and moves regular files or directories to `.bak` paths. Back up anything you want to keep, including older backups. It also enables NetworkManager and Docker and adds your user to the Docker group.

Run as your regular user with Git and sudo available. Keep the checkout in place because the symlinks point into it.

```bash
git clone https://github.com/DRLKs/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The keyboard layout defaults to Spanish. Change `kb_layout` in [hyprland.lua](config/hypr/hyprland.lua) before your first session if needed. Reboot, log in on a TTY and run the following command.

```bash
start-hyprland
```

## Make it yours

| Where | What to change |
| --- | --- |
| [Hyprland](config/hypr/hyprland.lua) | Keybindings, dwindle layout, animations and solid background |
| [Waybar](config/waybar/) · [Fuzzel](config/fuzzel/) · [Mako](config/mako/) | Status bar, launcher and notifications |
| [Alacritty](config/alacritty/) · [Neovim](config/nvim/) · [Yazi](config/yazi/) | Terminal, editor and file manager |
| [Hypridle](config/hypr/hypridle.conf) · [Hyprlock](config/hypr/hyprlock.conf) | Idle timers and lock screen |
| [Bash](.bashrc) | Shell prompt, lazy loading and the `y` function, which changes into the directory you leave Yazi in |

Keep private Bash settings in `~/.bashrc.local`. Bash sources it at the end of interactive startup if it exists.

### Laptop behavior

On my MSI Modern 15, Hyprland reads `/sys/class/power_supply/ADP1/online`. On battery it disables blur and shadows and makes Alacritty opaque. If your laptop uses another adapter name, check `/sys/class/power_supply/` and adjust the path in `onBattery()`. Without that file, the desktop keeps its default effects.

Hypridle dims the screen after 2½ minutes, locks at 5 minutes, turns off the display at 5½ minutes and suspends at 15 minutes.

## Dictation

[dictar](bin/dictar) records through PipeWire, transcribes locally with whisper.cpp and types the result with wtype. Download the model once.

```bash
mkdir -p ~/.local/share/whisper
curl -fL -o ~/.local/share/whisper/ggml-base.bin \
  https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-base.bin
```

Focus a text field and press **Super + D**. Speak while the notification is green. Press **Super + D** again and keep the field focused while the orange notification is visible. Red indicates an error.

To use another model, set `DICTAR_MODEL` to its absolute path in the environment that starts Hyprland. The script writes transcripts to `$XDG_RUNTIME_DIR/dictar/log` and keeps the latest recording in the same directory.
