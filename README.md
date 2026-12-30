[![NixOS 26.05+](https://img.shields.io/badge/NixOS-26.05%2B-a6e3a1?labelColor=45475a)](https://nixos.org/)
[![License MIT](https://img.shields.io/badge/License-MIT-cba6f7.svg?labelColor=45475a)](LICENSE.md)
[![Portal](https://img.shields.io/badge/Portal-typovrak.tv%2Fnixos-eba0ac?labelColor=45475a)](https://typovrak.tv/nixos)
[![Discord join us](https://img.shields.io/badge/Discord-Join%20us-74c7ec?labelColor=45475a&logo=discord&logoColor=white)](https://typovrak.tv/discord)

# NixOS Podman

> Declarative NixOS module to initialize a rootless podman environment.

## 🧩 Part of the gpaulissen NixOS ecosystem

This module is part of ```gpaulissen NixOS```, a fully modular and declarative operating system configuration built entirely with :

- 🧱 **30+ standalone modules :** Each managing a specific tool, feature or aesthetic like ```zsh```, ```i3```, ```lighdm```, ```polybar```, ```gtk``` and more.
- 🎨 **Catppuccin Mocha :** The default theme across terminal, GUI, and login interfaces.
- 🛡️ **100% FOSS compliant :** No proprietary software included unless explicitly chosen.
- 🧑‍💻 **Built for developers :** Optimized for speed, keyboard-centric workflows and expressive CLI tooling.

*Explore the full system : 👉 [github.com/gpaulissen/nixos](https://github.com/gpaulissen/nixos)*

> [!CAUTION]
> This module is opinionated, it may **override**, **replace**, or **remove** files and settings **without** prompt. To avoid unexpected changes, **back up** your existing files or **fork** this module to take full control. **Follow this documentation** to avoid any of this problem.

## 📦 Features

- 🔒 **Secure rootless podman :** Sets up the environment as described in [Basic Setup and Use of Podman in a Rootless environment](https://github.com/podman-container-tools/podman/blob/main/docs/tutorials/rootless_tutorial.md).
- 📦 **Podman installed :** Adds ```podman``` and ```podman-compose``` to ```environment.systemPackages```.
- 🔄 **Idempotent :** Safe to run on every ```nixos-rebuild``` without overwriting existing keys.
- ⚙️ **Minimal configuration :** Zero friction setup with sensible defaults.
- 💾 **No backup needed :** No ```rm -rf``` in this module.

## 📂 Repository structure

```bash
❯ tree -a -I ".git*"
.
├── configuration.nix # module configuration
├── LICENSE.md        # MIT license
└── README.md         # this documentation

1 directory, 3 files
```

## ⚙️ Prerequisites

### 1. NixOS version
Requires NixOS 24.11 or newer.

### 2. User validation
The target user must be defined in ```config.username```. See [typovrak main nixos configuration](https://github.com/gpaulissen/nixos) for more details.

### 3. Backup
No backup needed for this module.

## ⬇️ Installation

### 🚀 Method 1 : Out-of-the-box

Fetch the module directly in your [main nixos configuration](https://github.com/gpaulissen/nixos) at ```/etc/nixos/configuration.nix``` using fetchGit
```nix
# /etc/nixos/configuration.nix

let
  nixos-podman = fetchGit {
    url = "https://github.com/gpaulissen/nixos-podman.git";
    ref = "main";
#   rev = "<YOUR REV>"; 
  };
in
{
  imports = [
    /etc/nixos/hardware-configuration.nix # system hardware settings
    /etc/nixos/variables.nix # defines config.username and other variables, see https://github.com/gpaulissen/nixos for more details
    (import "${nixos-podman}/configuration.nix")
  ];
}
```

Once imported, rebuild your system to apply changes
```bash
sudo nixos-rebuild switch
```

### 🍴 Method 2 : Fork

Want to **personalize** this module ?

Fork it and add this custom module in your [main nixos configuration](https://github.com/gpaulissen/nixos) at ```/etc/nixos/configuration.nix``` using fetchGit
```nix
let
  nixos-podman = fetchGit {
    url = "https://github.com/<YOUR_USERNAME>/nixos-podman.git";
    ref = "main";
#   rev = "<YOUR REV>"; 
  };
in {
  imports = [
    /etc/nixos/hardware-configuration.nix # system hardware settings
    /etc/nixos/variables.nix # defines config.username and other variables, see https://github.com/gpaulissen/nixos for more details
    (import "${nixos-podman}/configuration.nix")
  ];
}
```

Get the latest commit hash by executing
```bash
git clone https://github.com/<YOUR_USERNAME>/nixos-podman.git &&
cd nixos-podman &&
git log -1 --pretty=format:"%H"
```

## 🎬 Usage

## 📚 Learn more

- 🔐 [Basic Setup and Use of Podman in a Rootless environment](https://github.com/podman-container-tools/podman/blob/main/docs/tutorials/rootless_tutorial.md).
- 🧠 [Podman NixOS manual](https://search.nixos.org/options?channel=unstable&show=virtualisation.podman&from=0&size=50&sort=relevance) : All available options to configure Podman.
- 📦 [Podman package on Nix](https://search.nixos.org/packages?channel=unstable&show=podman&from=0&size=50&sort=relevance) : Version, description and available flags.

## 🌐 Discover my NixOS system portal

Dive into [typovrak.tv/nixos](https://typovrak.tv/nixos) Catppuccin mocha green themed **gateway** to my GitHub and NixOS setup.

Browse **every module**, example and config in a sleek with an interactive interface that feels just like your desktop.

---

<p align="center"><i>Made with 💜 by <a href="https://typovrak.tv">typovrak</a></i></p>
