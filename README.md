# nix

Monorepo with the Nix configuration for all my machines. One repo, one
`flake.lock`, a folder per host, shared pieces in `modules/`.

## Layout

```
nix/
├── flake.nix            # wires every host, package, overlay and template
├── flake.lock           # one shared lockfile for all hosts
├── hosts/
│   ├── home-server/     # NixOS host
│   │   ├── configuration.nix
│   │   └── hardware-configuration.nix
│   ├── ai-server/       # NixOS host
│   │   ├── configuration.nix
│   │   └── hardware-configuration.nix
│   └── main-pc/         # Fedora + standalone home-manager
│       ├── home.nix     # entry: username, imports
│       ├── base.nix     # phase 0: the pre-nixify set
│       ├── cli.nix      # phase 1: RPM→nix CLI replacements
│       ├── gui.nix      # phase 2: RPM→nix GUI replacements
│       ├── review.nix   # phase 3: review-first candidates
│       └── local.nix    # tier 2: pinned upstream release derivations
├── modules/             # anything shared between hosts (nixos/ and home/ split)
│   ├── nixos/           # NixOS modules (servers import these)
│   └── home/            # home-manager modules (main-pc; servers later)
├── pkgs/                # custom packages (see below)
├── templates/           # flake templates: nix flake init -t ~/nix#python
└── snippets/            # "how do I do X again" boilerplate — not imported
```

The NixOS `hosts/*` files are **minimal placeholders**. On each machine,
port its current `/etc/nixos/configuration.nix` into
`hosts/<name>/configuration.nix` and copy the real
`/etc/nixos/hardware-configuration.nix` over the stub before the first
switch.

## How each machine builds itself

The flake exposes named outputs and each machine picks its own; everything
else in the repo is ignored there (Nix evaluates lazily).

**home-server / ai-server (NixOS)**

```sh
sudo nixos-rebuild switch --flake ~/nix#home-server
sudo nixos-rebuild switch --flake ~/nix#ai-server
```

Omitting `#name` uses the machine's `networking.hostName`, which matches
the output names here.

**main-pc (Fedora, home-manager only — never `nixos-rebuild`)**

```sh
home-manager switch --flake ~/nix#og@main-pc
```

The repo can live at any path on each machine; only the `--flake`
argument matters.

## Custom packages (pkgs/)

One file (or folder with `default.nix`) per package, registered in
`pkgs/default.nix`. Exposed as a flake output and as an overlay:

```sh
nix run ~/nix#livescore-cli -- -t bpl   # packages output
```

```nix
# and inside any main-pc module, thanks to the pre-applied overlay:
home.packages = [ pkgs.livescore-cli ];
```

Rule of thumb: **how to build it** goes in `pkgs/`; **which hosts have it
and how it's configured** goes in `modules/` or `hosts/`.


## Templates and snippets

- `templates/` — `nix flake init -t ~/nix#python` (or `#rust`) in a new
  project dir copies a dev-shell flake there. Pairs well with direnv
  (`nix flake init -t` then `direnv allow`).
- `snippets/` — copy-paste boilerplate (old nixpkgs pins, npm/python/rust/
  go-from-git packaging, overrideAttrs, overlays, .desktop launchers).

## Committing to just one host's folder

- Commit one host only:
  `git add hosts/ai-server && git commit -m "ai-server: tweak ollama"`
  (or `git commit hosts/ai-server -m "..."`).
- Prefix messages with the host name to make history easy to filter.
- View one host's history: `git log -- hosts/ai-server`.
- Push is always the whole repo; each device pulls and builds its own
  output.

## Things worth knowing

- **Flakes only see git-tracked files.** `git add` new files (even before
  committing) or the rebuild commands won't see them. The full project
  trees under `pkgs/` are gitignored on purpose.
- **One shared `flake.lock`** means updating inputs moves all hosts
  together. To update: `nix flake update`, then rebuild each machine.
- **`hardware-configuration.nix` stays per host** — machine-specific.
- **Secrets don't go in plaintext.** Use sops-nix or agenix.
- **Imperative installs** (`nix profile install`, e.g. livescore-cli from
  its own repo) live outside this repo. Move them into `pkgs/` +
  `home.packages` when they should be version-controlled here.
