# nix

**English** · [Español](README.es.md)

The configuration for my machines, in one flake. My PC runs Fedora, not NixOS: `dnf` owns the base system and the user-level tools come from here through home-manager. That lets me move packages from RPM to Nix in batches without reinstalling anything, and go back to the previous generation when a batch goes wrong.

| Flake output | Machine | Status |
|---|---|---|
| `og@main-pc` | Desktop PC, Fedora x86_64 | In daily use |
| `home-server` | Raspberry Pi 4, NixOS aarch64 | Taken from its `/etc/nixos`. It evaluates, but the Pi is not deployed from here yet |
| `ai-server` | AI server | Skeleton |

## How it fits together

```mermaid
flowchart LR
    inputs["Flake inputs<br/>nixpkgs, home-manager, NUR,<br/>sops-nix, third-party sources"]
    lock["flake.lock<br/>pinned versions"]
    pkgs["pkgs/<br/>how it is built"]
    overlay["overlays.default"]
    modules["modules/home/<br/>how it is configured"]
    host["hosts/main-pc/<br/>what gets installed"]
    secrets["secrets/secrets.yaml<br/>encrypted with age"]
    gen["home-manager generation<br/>packages, launchers, services"]

    inputs --> lock --> pkgs --> overlay --> host
    modules --> host
    host -- "home-manager switch" --> gen
    secrets -- "sops-nix decrypts on activation" --> gen
```

The rule for where things go: how a package is built belongs in `pkgs/`, how it is configured in `modules/`, and which machine gets it in `hosts/`.

```
flake.nix        inputs, hosts, overlay and templates
hosts/           one folder per machine
modules/home/    home-manager modules
modules/nixos/   modules for the servers (docker, tailscale...)
pkgs/            packages missing from nixpkgs, or broken there
secrets/         secrets encrypted with sops
templates/       Python and Rust dev shells
snippets/        copy-paste recipes; nothing imports them
```

## Usage

You need Nix with flakes enabled. Usernames and paths are mine, so this works better as a reference than as something to clone and run.

```sh
# build without activating, to check that it evaluates
home-manager build --flake ~/nix#og@main-pc

# apply
home-manager switch --flake ~/nix#og@main-pc

# update the inputs; every host shares the lock file
nix flake update

# if something breaks: list generations and run the previous one's `activate`
home-manager generations
```

Flakes only see files git knows about. If you add a module and Nix swears it does not exist, you are missing a `git add`.

To start a project with its own dev shell:

```sh
nix flake init -t ~/nix#python   # or #rust
direnv allow
```

## The PC

`hosts/main-pc/` is two files: `packages.nix`, the package list by category, and `home.nix`, with the modules, LibreWolf and the home-manager settings for a distro that isn't NixOS.

## The server

`hosts/home-server/` comes from the Pi's `/etc/nixos`, minus the commented-out code and a couple of personal folders. The password hash and the OpenClaw token read `REDACTED`.

| File | Contents |
|---|---|
| `configuration.nix` | Networking, SSH, Tailscale, Docker, NFS and a NixOS container for OpenClaw |
| `services/` | System services: the Joplin CLI and headless Anki |
| `home/mcp/` | MCP servers (Joplin, Anki, Navidrome, SearXNG) behind `mcp-proxy` |
| `home/services/` | Calibre for books and comics, and an HTTP trigger to sync Joplin |
| `flake.nix` | The Pi's own flake, pinned to NixOS 25.11 |

The root flake only loads `configuration.nix`; `home/` comes in through the Pi's own flake. To evaluate the whole system without building it:

```sh
nix eval --raw "path:$HOME/nix/hosts/home-server#nixosConfigurations.nixos.config.system.build.toplevel.drvPath"
```

Do not apply it as is: with `REDACTED` as the hash, the `admin` user has no valid password.

## Some custom packages

When something isn't packaged in nixpkgs or dnf, or the nixpkgs build doesn't work, I write a `.nix` for it. Each one lives in `pkgs/<name>/`, its source comes in as a flake input (`<name>-src`, pinned in `flake.lock`) and an overlay makes it available on every host. `snippets/` has a template for each kind of build.

| Build | Example |
|---|---|
| Rust / Cargo | `anyr`, the Anytype CLI |
| Python | `goodreads-mcp`, with the 1.x MCP SDK it needs next to it |
| npm / Bun | `grimmory-mcp`, through `bun2nix` |
| AppImage | `affine`, inside an FHS environment |
| Fixing a nixpkgs package | `trackma-qt`, which needed PyQt6 instead of PyQt5 |

## Secrets

Some services need API keys or passwords, and anything that goes into the Nix store can be read by any user on the machine. So secrets live encrypted in `secrets/secrets.yaml` with sops. `sops-nix` decrypts them when the configuration is activated and hands each service a file only my user can read. The private age key stays in `~/.config/sops/age/`, outside the repo.

```sh
sops secrets/secrets.yaml
```

## To do

- Sync the Pi server with this repo.
- Fill in `ai-server`.
- Move dotfiles to home-manager.
