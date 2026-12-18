# OpenCode Agent Instructions: Home Manager + NixOS Configuration

## Setup & Shell
- Work in `nix develop` shell with `nixd` LSP and `age` command  
  - Usually is already started if your PWD is in the project due to direnv
- To evaluate/preview configuration: `nix evaluate -f homes/sergsel/home.nix --json`
- To build home config for Home Manager: `home-maager build`
- To build system config for NixOS: `nixos-rebuild build`

## Key Directories & Boundaries
```
homes/         # User-specific home-manager configuration
homes/common/          # Shared modules (packages, shell, xdg)
systems/  # Machine-specific NixOS config
systems/common/        # Shared system modules
secrets/               # Encrypted secrets via agenix
```

## Configuration Flow
1. `homes/sergsel/home.nix` imports: `../common`, custom modules (niri, xdg, mpv)
2. Common modules provide base XDG, packages, shell setup
3. Machine-specific NixOS is in `systems/` directory with shared modules in `systems/common/`

## Critical Flakes & Channels
- Nixpkgs: `nixos-26.05`
- Home Manager: `release-26.05`
- Input channels are pinned in flake definitions; don't change without checking release notes

## Git & Secrets
- SSH signing by default (`programs.git.signing.signByDefault = true`)
- GPG SSH allowed signers stored at `~/.config/git/allowed-signers`
- Secrets encrypted via age (`.age` extensions) in `secrets/`:
  - Home Manager: syncthing keys/certs (`syncthing-key.age`, `syncthing-cert.age`)
  - System: i2pd-port, i2pd-site, tor-site, zt-identity-laptop, nix-key-laptop

## Stylization via stylix
- `stylix.nix` is main stylix configuration file
- `homes/common/stylix.nix` - home-manager-specific configuration
- `systems/common/stylix.nix` - system-specific configuration 
## Platform Quirks
- Language: `LC_ALL=ru_RU.UTF-8` and base language
- Flatpak enabled with app overrides in `services.flatpak.packages`
- Lanzaboote bootloader installed (`boot.lanzaboote.enable = true`, systemd-boot forced off)
- PKI bundle managed by sbctl at `/var/lib/sbctl` for lanzaboote

## Tor & Proxy Networks
- Tor: webtunnel client with bridges, used in services config
- I2P: port 49723, HTTP/SOCKS proxy auto-enabled via agenix-secrets
- ZeroTier One: join network `c7c8172af1d8956c` (identity encrypted at `/var/lib/zerotier-one`)
- Kubo IPFS: gateway `/tcp/8091`, API `/tcp/5001` via kubod client

## Nix Configuration & Storage
- Substitutor: `https://mirror.yandex.ru/nixos`
- btrfs + BEESD, auto-scrub enabled
- Zram backing device on `/dev/sda3` for performance stability

## CI/Security
- GitHub Dependabot workflows enabled; auto-generate PR not needed
- Verify flake integrity with `nix flake check`
