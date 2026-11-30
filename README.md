# nixos-dev

[AppHouse NixOS Hosts Flake](https://nixos.wiki/wiki/flakes): same configuration, different scoped hosts.

To be used in upstream flakes but WSL can be used as standalone.

Also provides a `homeModules.default` output for non-NixOS systems where Nix is used as a package manager.

The exported `nixosModules` and `homeModules.default` do not set `system.stateVersion` / `home.stateVersion`. Set them in each consumer host to the release it was first installed with, and never bump them afterwards.

## Prerequisites `nerd-fonts`

In order for `nerd-fonts` to work in `WSL2` use [this repo ryanoasis/nerd-fonts](https://github.com/ryanoasis/nerd-fonts) as a source:
and run the following command in `Powershell` in `Windows`
`& ([scriptblock]::Create((iwr 'https://to.loredo.me/Install-NerdFont.ps1')))`

## Apply to Current NixOS System

### __x86_64__

```sh
sudo nixos-rebuild switch --flake .#wsl-x86_64 --show-trace
sudo nixos-rebuild switch --flake github:apphousero/nixos-dev#wsl-x86_64
```

### __ARM64__

```sh
sudo nixos-rebuild switch --flake .#wsl-aarch64 --show-trace
sudo nixos-rebuild switch --flake github:apphousero/nixos-dev#wsl-aarch64
```

## WSL Options

The WSL module exposes options under `nixos-dev.wsl` for locating per-user
Windows executables (VS Code, `explorer`, `powershell`, ...) from inside WSL.
They default to the Linux user and `/mnt/c`, so most setups need no changes.
Override them in a downstream flake when the Windows account name differs from
the Linux user, or the C: drive is mounted elsewhere:

```nix
{
  # inside a NixOS module of your downstream flake
  nixos-dev.wsl = {
    # Linux user created inside WSL, wired to `wsl.defaultUser`.
    # Defaults to "andrei".
    defaultUser = "john";
    # Windows-side username used to build per-user Windows paths.
    # Defaults to `wsl.defaultUser` (i.e. the value above).
    windowsUsername = "john";
    # Mount point of the Windows C: drive inside WSL. Defaults to "/mnt/c".
    windowsMount = "/mnt/c";
  };
}
```

## Image Paste (WSL)

`omp` and Claude Code read clipboard images on WSL by running `powershell.exe`
from `PATH`. The WSL module keeps the Windows `PATH` out
(`appendWindowsPath = false`) and installs a `powershell.exe` symlink instead.
Copy a screenshot on Windows (`Win+Shift+S`), then press `Alt+V` in the prompt.
This also works inside the bundled tmux config, which leaves `M-v` unbound.

- `omp`: Windows Terminal handles `Ctrl+V` itself, so `homeModules.default`
  binds `app.clipboard.pasteImage` to `Ctrl+V` and `Alt+V` in
  `~/.omp/agent/keybindings.yml`.
- Claude Code: `Alt+V` is its default on WSL; no config needed.
- `vibe`: clipboard image paste is macOS-only upstream
  ([mistral-vibe#1684](https://github.com/mistralai/mistral-vibe/issues/1684));
  attach a saved file with `@path/to/image.png` instead.

## USB Devices (USB/IP)

The WSL module enables `wsl.usbip`, which installs the `usbip` client and
udev inside WSL. WSL2 has no direct USB passthrough, so devices are shared
from Windows over USB/IP using [usbipd-win](https://github.com/dorssel/usbipd-win)
(x64 and ARM64).

One-time setup in an **elevated** `PowerShell` on Windows:

```powershell
winget install --interactive --exact dorssel.usbipd-win
usbipd list                     # find the BUSID of the device, e.g. 4-1
usbipd bind --busid <BUSID>     # share it (persists across reboots)
```

Attach the device to WSL (non-elevated is fine after `bind`):

```powershell
usbipd attach --wsl --busid <BUSID>
```

Inside WSL, verify with `usbip port`. While attached, the device is unavailable
to Windows; release it with `usbipd detach --busid <BUSID>`.

To re-attach devices automatically after `wsl --shutdown`, list their bus IDs
in a downstream flake:

```nix
{
  wsl.usbip = {
    autoAttach = [ "4-1" ];
    # required when .wslconfig uses networkingMode=mirrored
    # snippetIpAddress = "127.0.0.1";
  };
}
```

Disable it with `wsl.usbip.enable = false;`.

## Use as Home Manager Module (non-NixOS)

### Apply Directly

```sh
# aarch64 (use #home-x86_64 on x86_64)
nix run home-manager -- switch --flake github:apphousero/nixos-dev#home-aarch64

# or from local checkout
home-manager switch --flake .#home-aarch64
```

## Apply as Standalone Home Manager (non-NixOS)

### __x86_64__

```sh
# 1. Determinate Nix
curl --proto '=https' --tlsv1.2 -sSf -L \
  https://install.determinate.systems/nix | sh -s -- install
. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh

# 2. Home Manager CLI
nix profile install home-manager/master#home-manager

# 3. Apply your flake
home-manager switch --flake github:apphousero/nixos-dev#home-aarch64
# OR
home-manager switch --flake github:apphousero/nixos-dev#home-x86_64
```

If _refresh_ is not done use:

```sh
home-manager switch --flake github:apphousero/nixos-dev#home-aarch64 --refresh
```

## Bump Versions

```sh
nix flake update
```

## Garbage Collection

Perform a cleanup from time to time:

```sh
sudo nix-collect-garbage -d
```

## Rollback

```sh
sudo nixos-rebuild switch --rollback
```

## Development - Test Build

Depending on your architecture, choose one of the following:

```sh
nix build .#nixosConfigurations.wsl-x86_64.config.system.build.toplevel --show-trace
nix build .#nixosConfigurations.wsl-aarch64.config.system.build.toplevel --show-trace
```

## Build ISO

The `dev-*` and `desktop-*` configurations are bootable installer ISOs
(`installation-cd-minimal` plus the `development` / `desktop` modules):

```sh
nix build .#nixosConfigurations.desktop-x86_64.config.system.build.isoImage
nix build .#nixosConfigurations.dev-aarch64.config.system.build.isoImage
nix build github:apphousero/nixos-dev#nixosConfigurations.desktop-x86_64.config.system.build.isoImage
```

The image is written to `result/iso/`.

## Build WSL Distro From Scratch

### Use Ubuntu WSL

Install ```nix``` package manager (single-user):

```sh
sh <(curl -L https://nixos.org/nix/install) --no-daemon
```

Follow the next instruction from _install script_ then proceed.

Build into a ```result```, which is a symlink:

```sh
nix build github:apphousero/nixos-dev#nixosConfigurations.wsl-aarch64.config.system.build.tarballBuilder \
        --extra-experimental-features nix-command --extra-experimental-features flakes \
        --out-link result \
    && echo "Running result..." \
    && sudo ./result/bin/nixos-wsl-tarball-builder \
    && sudo mv nixos.wsl nixos-wsl.tar.gz \
    && sudo chown andrei:users nixos-wsl.tar.gz
```

Move resulting file to host OS user folder:

```sh
mkdir  /mnt/c/Users/{{username}}/NixOS
mv nixos-wsl.tar.gz /mnt/c/Users/{{username}}/NixOS
```

Change to ```powershell``` on host OS and run:

```powershell
cd $env:USERPROFILE\NixOS\
wsl --import NixOS $env:USERPROFILE\NixOS\ nixos-wsl.tar.gz --version 2
```

