# ❄️ My NixOS Rice & Dotfiles

A modular, flake-based NixOS setup with Home Manager, running the **Umbriel** compositor and the **Noctalia** shell on a Lenovo L13 Gen2 (Intel).

**My humble NixOS rice**
![My NixOS desktop](./pics/screenshot.png)

## ✨ The setup

| Part                 | Choice                                      |
| -------------------- | ------------------------------------------- |
| OS                   | NixOS unstable (flakes + Home Manager)      |
| Compositor           | Umbriel (scrolling layout)                  |
| Shell / bar          | Noctalia                                    |
| Terminal             | Ghostty (Tokyo Night)                       |
| Prompt               | Zsh + Starship                              |
| Launcher             | Noctalia, Fuzzel                            |
| Files                | Luciole, Yazi                               |
| Editor               | Neovim (Nixvim), VSCodium                   |
| Browser              | Zen (Flatpak)                               |
| GTK / icons / cursor | Tokyonight Dark, Papirus, BreezeX Rosé Pine |
| Fonts                | Inter, JetBrainsMono Nerd Font              |

## ⌨️ Keybinds

`Mod` is usually the Super key.

| Keys           | Action              |
| -------------- | ------------------- |
| `Mod`          | App launcher        |
| `Mod + T`      | Terminal            |
| `Mod + Z`      | Browser             |
| `Mod + E`      | File manager        |
| `Mod + N`      | Neovim              |
| `Mod + Q`      | Close window        |
| `Mod + O`      | Overview            |
| `Mod + F`      | Maximize            |
| `Mod + V`      | Toggle floating     |
| `Mod + Arrows` | Move focus          |
| `Mod + Space`  | Scratchpad          |
| `Print`        | Screenshot a region |

All keybinds are in [`config/umbriel/config.laptop.toml`](config/umbriel/config.laptop.toml).

## 📁 Structure

```
config/      App configs (Umbriel, Noctalia, Ghostty, Starship...)
devices/     Per-machine NixOS configuration
home/        Home Manager modules
modules/     Reusable NixOS modules
pkgs/        Custom packages
pics/        Images and screenshots
flake.nix    Entry point
```

## 🚀 Installation

> [!WARNING]
> This is built for **my** laptop. Before using it, replace `hardware-configuration.nix` with your own, change the username `abeddx` hostname `episodecode` and the Git details, and check the auto-login setting in `modules/umbriel.nix`.

```bash
git clone https://github.com/AbedDX/nixos-dotfiles.git ~/.dotfiles
cd ~/.dotfiles
cp /etc/nixos/hardware-configuration.nix devices/laptop/episodecode/
sudo nixos-rebuild switch --flake .#hostname
```

DisplayLink needs its driver downloaded by hand first (the build error shows how). If you don't need it, set `displaylink.enable = false`.
