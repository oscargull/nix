# nix

[English](README.md) · **Español**

La configuración de mis máquinas en un solo flake. Mi PC es Fedora, no NixOS: el sistema base lo lleva `dnf` y las herramientas de usuario salen de aquí con home-manager. Así puedo ir pasando paquetes de RPM a Nix por tandas, sin reinstalar nada, y si una tanda sale mal vuelvo a la generación anterior.

| Salida del flake | Máquina | Estado |
|---|---|---|
| `og@main-pc` | PC de escritorio, Fedora x86_64 | En uso diario |
| `home-server` | Raspberry Pi 4, NixOS aarch64 | Sale de su `/etc/nixos`. Evalúa, pero la Pi todavía no se despliega desde aquí |
| `ai-server` | Servidor de IA | Esqueleto |

## Cómo encaja

```mermaid
flowchart LR
    inputs["Inputs del flake<br/>nixpkgs, home-manager, NUR,<br/>sops-nix, código de terceros"]
    lock["flake.lock<br/>versiones fijadas"]
    pkgs["pkgs/<br/>cómo se construye"]
    overlay["overlays.default"]
    modules["modules/home/<br/>cómo se configura"]
    host["hosts/main-pc/<br/>qué se instala"]
    secrets["secrets/secrets.yaml<br/>cifrado con age"]
    gen["Generación de home-manager<br/>paquetes, lanzadores, servicios"]

    inputs --> lock --> pkgs --> overlay --> host
    modules --> host
    host -- "home-manager switch" --> gen
    secrets -- "sops-nix descifra al activar" --> gen
```

La regla para saber dónde va cada cosa: cómo se construye un paquete va en `pkgs/`, cómo se configura en `modules/`, y qué máquina lo lleva en `hosts/`.

```
flake.nix        inputs, hosts, overlay y plantillas
hosts/           una carpeta por máquina
modules/home/    módulos de home-manager
modules/nixos/   módulos para los servidores (docker, tailscale...)
pkgs/            paquetes que no están en nixpkgs, o que están rotos
secrets/         secretos cifrados con sops
templates/       dev shells de Python y Rust
snippets/        recetas para copiar y pegar; nada las importa
```

## Uso

Hace falta Nix con flakes activados. Los nombres de usuario y las rutas son los míos, así que esto sirve más de referencia que para clonarlo y lanzarlo.

```sh
# construir sin activar, para ver si evalúa
home-manager build --flake ~/nix#og@main-pc

# aplicar
home-manager switch --flake ~/nix#og@main-pc

# actualizar los inputs; el lock es común a todos los hosts
nix flake update

# si algo se rompe: listar generaciones y ejecutar el `activate` de la anterior
home-manager generations
```

Los flakes solo ven archivos que git conoce. Si creas un módulo y Nix jura que no existe, falta un `git add`.

Para empezar un proyecto con su dev shell:

```sh
nix flake init -t ~/nix#python   # o #rust
direnv allow
```

## El PC

`hosts/main-pc/` son dos archivos: `packages.nix`, la lista de paquetes por categorías, y `home.nix`, con los módulos, LibreWolf y los ajustes de home-manager para una distro que no es NixOS.

## El servidor

`hosts/home-server/` sale del `/etc/nixos` de la Pi, sin el código comentado ni un par de carpetas personales. El hash de la contraseña y el token de OpenClaw están cambiados por `REDACTED`.

| Archivo | Contenido |
|---|---|
| `configuration.nix` | Red, SSH, Tailscale, Docker, NFS y un contenedor de NixOS para OpenClaw |
| `services/` | Servicios del sistema: Joplin por terminal y Anki sin pantalla |
| `home/mcp/` | Servidores MCP (Joplin, Anki, Navidrome, SearXNG) detrás de `mcp-proxy` |
| `home/services/` | Calibre para libros y cómics, y un disparador HTTP para sincronizar Joplin |
| `flake.nix` | El flake propio de la Pi, fijado a NixOS 25.11 |

El flake de la raíz solo carga `configuration.nix`; `home/` entra únicamente por el flake de la Pi. Para evaluar el sistema completo sin construirlo:

```sh
nix eval --raw "path:$HOME/nix/hosts/home-server#nixosConfigurations.nixos.config.system.build.toplevel.drvPath"
```

No lo apliques tal cual: con `REDACTED` como hash, el usuario `admin` se queda sin contraseña válida.

## Algunos paquetes propios

Cuando algo no está empaquetado en nixpkgs ni en dnf, o el de nixpkgs no funciona, le escribo un `.nix`. Cada uno vive en `pkgs/<nombre>/`, su código entra como input del flake (`<nombre>-src`, fijado en `flake.lock`) y un overlay lo deja disponible en todos los hosts. En `snippets/` hay una plantilla para cada tipo de build.

| Build | Ejemplo |
|---|---|
| Rust / Cargo | `anyr`, el CLI de Anytype |
| Python | `goodreads-mcp`, con el SDK de MCP 1.x que necesita al lado |
| npm / Bun | `grimmory-mcp`, con `bun2nix` |
| AppImage | `affine`, dentro de un entorno FHS |
| Arreglar un paquete de nixpkgs | `trackma-qt`, que necesitaba PyQt6 en vez de PyQt5 |

## Secretos

Algunos servicios necesitan API keys o contraseñas, y todo lo que entra en el Nix store lo puede leer cualquier usuario de la máquina. Por eso los secretos viven cifrados en `secrets/secrets.yaml` con sops. `sops-nix` los descifra al activar la configuración y le da a cada servicio un archivo que solo puede leer mi usuario. La clave privada de age se queda en `~/.config/sops/age/`, fuera del repo.

```sh
sops secrets/secrets.yaml
```

## Pendiente

- Sincronizar el servidor de la Pi con este repo.
- Rellenar `ai-server`.
- Mover los dotfiles a home-manager.
