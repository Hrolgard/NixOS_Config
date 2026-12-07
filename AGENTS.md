# AGENTS.md

## Repo shape (NixOS flake)
- Entrypoint: `flake.nix` (`nixosConfigurations.framework|desktop`; `formatter.x86_64-linux = nixfmt-tree`).
- `mkHost` owns host wiring: sets `networking.hostName = <host>`; imports `system/configuration.nix`, `system/hosts/${hostName}`, then Home Manager for user `hrolgard` with `./home/hrolgard.nix` + `./home/hosts/<host>.nix` (`useGlobalPkgs = true`, `useUserPackages = true`, `backupFileExtension = "backup"`).
- Layout is layer-first: `system/` = NixOS (OS/services/hardware/boot/DM); `home/` = Home Manager (user apps/config/dotfiles). Each has `modules/` (shared) and `hosts/` (machine-only deltas).

## Commands (verified)
- Format Nix: `nix fmt`
- Build a host config (no activation): `nixos-rebuild build --flake .#framework` or `nixos-rebuild build --flake .#desktop`
- Apply on the target machine (preferred): `sudo nixos-rebuild switch --flake .#<framework|desktop>`
- No test/CI/lint/typecheck commands are defined in this repo.

## Repo-specific gotchas
- Do not set `networking.hostName` in host modules; `mkHost` owns it. Keep `system.stateVersion` / `home.stateVersion` aligned with existing values (`26.05`) unless intentionally migrating.
- Placement rule: system = hardware/services/OS integration/users/nix (incl. system-integrated programs like Steam/Gamescope/Gamemode). Home = user packages + user config/dotfiles/theming (default for GUI/CLI apps). Host dirs = machine-only deltas.
- Desktop-only system bits: `system/modules/gaming.nix` (NVIDIA stable + Steam/proton-cachyos/gamescope) and `system/modules/secureboot-lanzaboote.nix`. Framework is minimal (pro-audio + bluetooth).
- Gamemode is intentional on both hosts but for different reasons: `system/modules/gamemode.nix` is the single owner; `system/modules/gaming.nix` and `system/modules/pro-audio.nix` both import it (desktop imports both; NixOS dedupes module imports by path).
- `system/modules/secureboot-lanzaboote.nix` force-disables systemd-boot and expects manual `sbctl` setup (`pkiBundle = /var/lib/sbctl`); follow the module comment/docs before enabling or switching.
- Greeter pairing: Noctalia greeter is enabled (`system/modules/noctalia-greeter.nix`), while `system/modules/desktop-session.nix` sets `services.displayManager.sddm.enable = false`; keep these consistent.
- Name split to avoid collision: `system/modules/pro-audio.nix` (PipeWire JACK/RT limits, imports gamemode) vs `home/modules/reaper.nix` (REAPER/reaper-flake plugins, yabridge, plugin paths). Edit the intended layer.
- Host-specific HM lives in `home/hosts/<host>.nix` (e.g. desktop DP-1/Umbriel output, vkBasalt profile, `btop-cuda`, REAPER import). Keep framework free of desktop monitor/GPU-only bits.
- Home Manager may leave `*.backup` files on collision (`backupFileExtension = "backup"`); avoid creating conflicting managed-file targets.
- `system/configuration.nix` configures `noctalia.cachix.org` substituter/trusted key; preserve unless intentionally changing binary-cache trust.
