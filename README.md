## Get Started

Start by doing the initial flake with

`sudo nixos-rebuild switch --flake .#{your hostname here}` (ZwakkTower, TKF13, Enzo)

then from then on you can just run `nr` to update the system config and updating flake.lock file, and `ni` to just install the currently cached flake.

OR

From the Live CD, just run `sudo nixos-install --root /mnt --flake .#your-hostname` after cloning and mounting the disks.

`sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode destroy,format,mount /tmp/disk-config.nix` will format/mount the disks for you.

## Structure

(Made with `tree`)
```
├── keys                --- public keys
├── modules
│   ├── home-config     --- home-manager
│   ├── packages        --- my own packages
│   └── system          --- system packages
├── _obsolete           --- old config stuff I didn't want to immediately delete yet
│   └── modules
├── overlays            --- custom overlays
├── scripts             --- bash scripts as helpers or to be imported later
│   ├── decomps
│   ├── hypridle
│   └── mpv
├── secrets             --- all secrets
└── _wallpapers         --- saved wallpapers for any desktop
    ├── 3x2
    └── ultrawide_21x9
```

## Networking notes

You can include just `iwd` or `networkmanager` and `iwd` together. I'm okay with running `impala` for hosts that ONLY have wireless and don't need a full blown connection manager (I'm sure I'll regret this but the minimalism just feels good okay?)

## SOPS notes

To add a new key to the existing sops-setup, add or copy a user one to `.config/sops/age/keys.txt` and add the new system one `ssh-keygen -A && sudo cat /etc/ssh/ssh_host_ed25519_key.pub | ssh-to-age` to the `.sops.yaml` file and then run `sops --config .sops.yaml updatekeys secrets/secrets.yaml`

## Cheat Sheets

### Nix
```
ni      install flake as is
nr      update system config and flake
rbwin   boot into windows partition (assuming you have one)
```

### Keyboard Shortcuts
```
Mod+Shift+M     Open URL from clipboard with MPV
Mod+Shift+S     Start Screengrab to clipboard
Mod+P           Pin window to all workspaces
```

## Inspiration/credit

- https://wearewaylandnow.com/

- https://github.com/wueestry/nixos-config
- https://github.com/TLATER/dotfiles/
- https://github.com/xhos/nixdots/
- https://github.com/dc-tec/nixos-config/
- https://github.com/khaneliman/khanelinix
- https://0xda.de/blog/2024/07/framework-and-nixos-sops-nix-secrets-management/
- https://www.reddit.com/r/NixOS/comments/1igd1ep/suggestions_for_opinionated_configs/