# PortProton-NixOS

[PortProton](https://github.com/Castro-Fidel/PortProton_ALT) — Wine/Proton game launcher and prefix manager — packaged for NixOS.

## Installation

### 1. Using flakes (recommended)

Add to your `flake.nix`:

```nix
{
  inputs = {
    portproton-nixos.url = "github:Redm00use/PortProton-NixOS";
  };

  outputs = { self, nixpkgs, portproton-nixos, ... }:
    let system = "x86_64-linux"; in {
      # Add overlay to your nixpkgs
      nixosConfigurations.your-host = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          {
            nixpkgs.overlays = [ portproton-nixos.overlays.default ];
          }
          # ...
        ];
      };
    };
}
```

Or add the package directly to `environment.systemPackages` or `home.packages`:

```nix
{ portproton-nixos, ... }:
{
  home.packages = [ portproton-nixos.packages.${system}.portproton ];
}
```

### 2. Without flakes

```nix
{ config, pkgs, ... }:
let
  portproton-nixos = builtins.fetchTarball {
    url = "https://github.com/Redm00use/PortProton-NixOS/archive/main.tar.gz";
  };
in {
  nixpkgs.overlays = [
    (import "${portproton-nixos}/overlay.nix")
  ];
}
```

Then add `portproton` to your packages:

```nix
environment.systemPackages = with pkgs; [ portproton ];
```

## Usage

Run from terminal:

```bash
portproton
```

Or launch via desktop entry "PortProton" in your app menu.

## How it works

- The package wraps PortProton's bash launcher with all necessary runtime dependencies
- On NixOS, it's launched through `steam-run` to provide an FHS-compatible environment
- PortProton downloads its own Wine/Proton builds, DXVK/VKD3D, and libraries at runtime
- Everything is stored in `~/PortProton/` directory

## Dependencies

- **steam-run** — provides FHS environment for dynamically-linked binaries
- **yad / zenity** — GUI dialog toolkit
- **wget / curl** — downloading Wine builds and plugins
- **cabextract, icoutils, pciutils, usbutils** — Wine utilities
- **python3** — for some plugin scripts

## License

MIT — see [LICENSE](LICENSE)
