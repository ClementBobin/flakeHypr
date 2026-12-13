# 🧊 flakeHypr (fork from [richendots](https://github.com/richen604/richendots))

My personal dotfiles from the flake template of hydenix

---

## Table of Contents

* [About](#about)
* [Features](#features)
* [Contents / Structure](#contents--structure)
* [Requirements](#requirements)
* [Installation](#installation)
* [Configuration](#configuration)
* [Usage](#usage)
* [Customization](#customization)
* [Modules](#modules)
* [Contributing](#contributing)
* [License](#license)
* [Roadmap / TODO](#roadmap--todo)

---

## About

flakeHypr is a personal setup for managing dotfiles and system configuration using **Nix flakes**.
It is heavily inspired by / based on the flake template by *hydenix*, with adaptations specific to my workflow and machine(s).
Some modules are specific to my system; you’re welcome to use parts of what you need as a reference.

---

## 🚀 Project Description

flakeHypr is an advanced Nix Flake configuration for the Hyprland Wayland compositor that enables highly customizable and reproducible desktop environments.

Hyprland is known for its dynamic tiling and eye-catching visual effects, while NixOS brings immutable infrastructure and declarative configuration to the desktop. This project blends both to provide a powerful, maintainable, and visually stunning setup.

---

## ✨ Key Features

| Feature |	Description |
| --- | --- |
| 🔧 Modular Structure |	Organized configuration modules for easy customization and maintenance |
| 🎨 Hyprland Integration |	Pre-configured with optimized Hyprland settings and visual enhancements |
| ⚡ Performance Optimized |	Lightweight and fast with efficient defaults |
| 🔄 Multi-System Support |	Works consistently across different NixOS systems |
| 🧩 Dependency Management |	Nix handles all dependencies and versioning |
| 🔐 Secure Defaults |	Privacy-conscious and security-hardened settings |

---

## 📁 Contents / Structure

```
├── flake.nix               # flake-parts imports; inputs are in .tack/
├── hosts/<host>/           # Machine settings: boot, hardware, stateVersion
├── modules/
│   │                       # Every .nix file here is loaded by import-tree (except _*/)
│   ├── meta.nix            # Host inventory (user, Home Manager source, deploy address)
│   ├── parts.nix           # Builds nixosConfigurations and packages from the inventory
│   ├── devshell.nix        # nix develop
│   ├── formatter.nix       # nix fmt
│   ├── deploy.nix          # deploy-rs nodes
│   ├── system/common/      # Shared NixOS modules, grouped by feature
│   ├── system/hosts/<host>/# Which system features a host enables
│   ├── hm/common/          # Shared Home Manager modules
│   ├── hm/desktops/        # hydenix and caelestia desktop layers
│   ├── hm/hosts/<host>/    # Which user features a host enables
│   └── _wrapper/           # Custom packages and the ops-deploy script
├── secretspec.toml         # Which secrets exist; values live in Bitwarden
└── .envrc                  # direnv loads the dev shell
```

### Adding a host

1. Add it to `modules/meta.nix`.
2. Create `hosts/<host>/`, `modules/system/hosts/<host>/` and `modules/hm/hosts/<host>/`.
3. If it uses the hydenix desktop, add its name to `validHostnames` in `shellHydenix.nix`.

### Commands

```bash
direnv allow                   # or: nix develop (deploy-rs, secretspec, bw, tack, nh, ops-deploy)
ops-deploy build <host>        # build without switching
ops-deploy push <host>         # needs deploy.hostname in meta.nix
```

### Secrets

[SecretSpec](https://secretspec.dev/) declares secrets in `secretspec.toml` and reads
them from Bitwarden. Nothing secret is stored in this repository.

```bash
bw login                                  # once
export BW_SESSION="$(bw unlock --raw)"    # each terminal
secretspec set GITHUB_TOKEN               # store a value
secretspec run -- <command>               # run with secrets in the environment
```

Secrets are resolved when you run a command. NixOS does not decrypt them at boot.

### Inputs

Inputs are pinned with [tack](https://github.com/manic-systems/tack) in `.tack/pins.toml`.

```bash
tack look                # what has moved upstream
tack update <name>       # update one pin (edit its url first)
tack undo                # revert the last change
```

`hydenix` points at a local checkout. On a machine without it, change its `url` in
`.tack/pins.toml` to `github:ClementBobin/hydenix/v1.19.0` and run `tack update hydenix`.

---

## 💻 Requirements

To use flakeHypr, you’ll typically need:

- 🐧 Nix with flakes enabled

- 🧠 Basic understanding of NixOS and Hyprland

- 💾 System compatible with the modules used

- 🛠️ Ability to manage your system config (root/admin)

---

## 📦 Installation

Enable Flakes (if not already enabled):

```bash

echo "experimental-features = nix-command flakes" | sudo tee -a /etc/nixos/configuration.nix
sudo nixos-rebuild switch

```

Clone the Repository:

```bash

git clone https://github.com/ClementBobin/flakeHypr.git
cd flakeHypr
```

Review Configuration (optional but recommended):
Examine the flake.nix and adjust system-specific settings as needed.

Install the Configuration:

```bash

sudo nixos-rebuild switch --flake .#your-hostname

```

Replace your-hostname with your actual system hostname.
Adjust the host name / module names to your particular setup.

---

## ⚙️ Configuration

* Each host has its own configuration under `hosts/`
* Shared modules are in `modules/`
* Settings / options for modules can be found in those module directories

You can enable, disable or modify modules for your machine by editing the appropriate host flake input(s).

---

## Usage

* To update dependencies: run `nix flake update` (this will update `flake.lock`)
* To switch system configuration or regenerate dotfiles: rebuild via the flake (using `nix build` / `nixos-rebuild` / `home-manager` etc., depending on target)
* For debugging: check logs for module failures / conflicts

---

## Customization

You’re welcome to:

* Use parts of this configuration for your setup
* Copy modules you like
* Adapt host configurations
* Extend modules with your own custom scripts, options, etc.

If you repurpose or redistribute, please retain or credit authorship where relevant.

---

## Modules

Some example modules included:

* Host-specific settings under `hosts/`
* UI, service, or environment modules under `modules/`
* Possibly modules for window manager, display, fonts, networking, etc. (depending on what’s in `modules/`)

---

## 🤝 Contributing

We welcome contributions to flakeHypr! Here's how you can help:

### 🐛 Reporting Bugs

Open an issue via GitHub
Include:
    
    - Your NixOS version
    - Relevant hardware details
    - Logs and config snippets

### 💡 Suggesting Features

Create an issue and label it enhancement

Clearly describe:
    
    - The use case
    - Suggested implementation or configuration options

---

## 📄 License

This project is licensed under the **GPL‑3.0 License**.

---

## Roadmap / TODO

Some upcoming or desired items include (see `TODO.md` for fuller list):

* Clean up / refactor host‑specific modules to be more generic
* Expand documentation for using / customizing modules
* Add testing or CI verification of configuration for different hosts
* Possibly package more modules for reuse by others

