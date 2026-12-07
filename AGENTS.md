# AGENTS.md

## Repo shape (NixOS flake)
- Entrypoint: `flake.nix` (`nixosConfigurations.framework|desktop`; `formatter.x86_64-linux = nixfmt`).
- `mkHost` in `flake.nix` owns host wiring: sets `networking.hostName = <host>`; imports `configuration.nix`, `hosts/<host>/<host>.nix`, then Home Manager for user `hrolgard` with `./home/hrolgard.nix` + `./home/hosts/<host>.nix` (`useGlobalPkgs = true`, `useUserPackages = true`, `backupFileExtension = "backup"`).
- Shared system: `configuration.nix` + `modules/*.nix`. Host system: `hosts/<host>/<host>.nix` (+ `hardware-configuration.nix`). Shared HM: `home/hrolgard.nix` + `home/modules/*`. Per-host HM: `home/hosts/<host>.nix`.

## Commands (verified)
- Format Nix: `nix fmt`
- Build a host config (no activation): `nixos-rebuild build --flake .#framework` or `nixos-rebuild build --flake .#desktop`
- Apply on the target machine (preferred): `sudo nixos-rebuild switch --flake .#<framework|desktop>`
- No test/CI/lint/typecheck commands are defined in this repo.

## Repo-specific gotchas
- Do not set `networking.hostName` in host modules; `mkHost` owns it. Keep `system.stateVersion` / `home.stateVersion` aligned with existing values (`26.05`) unless intentionally migrating.
- Desktop-only system bits: imports `modules/gaming.nix` (NVIDIA stable + Steam/proton-cachyos/gamemode/gamescope), `modules/secureboot_lanzaboote.nix`, `modules/audio_production.nix`; `programs.hyprland` enable is currently commented out. Framework imports only `modules/audio_production.nix` at system level.
- `modules/secureboot_lanzaboote.nix` force-disables systemd-boot and expects manual `sbctl` setup (`pkiBundle = /var/lib/sbctl`); follow the module comment/docs before enabling or switching.
- Greeter pairing: Noctalia greeter is enabled (`modules/noctalia_greeter.nix`), while `modules/common-apps.nix` sets `services.displayManager.sddm.enable = false`; keep these consistent.
- Two different `audio_production.nix` files exist: `modules/audio_production.nix` (system: PipeWire JACK, RT limits, perf governor) vs `home/modules/audio_production.nix` (HM: REAPER/reaper-flake plugins, yabridge, plugin paths). Edit the intended layer.
- Home Manager may leave `*.backup` files on collision (`backupFileExtension = "backup"`); avoid creating conflicting managed-file targets.
- `configuration.nix` configures `noctalia.cachix.org` substituter/trusted key; preserve unless intentionally changing binary-cache trust.
