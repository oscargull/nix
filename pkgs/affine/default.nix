# affine: AFFiNE desktop app, upstream's Electron AppImage (stable channel)
# wrapped by appimageTools. The image is extracted at build time and run
# inside a bubblewrap FHS env that supplies the host-side libraries
# Electron expects (gtk3, nss, atk, cups, dbus, udev, alsa, ...) — the
# default env already carries them all, hence no extraPkgs.
#
# To bump: change `version`, prefetch the new URL for the hash
#   nix-prefetch-url --type sha256 <url> | xargs nix hash convert --hash-algo sha256 --to sri
{
  lib,
  fetchurl,
  appimageTools,
}:

appimageTools.wrapType2 (finalAttrs: {
  pname = "affine";
  version = "0.27.4";

  src = fetchurl {
    url = "https://github.com/toeverything/AFFiNE/releases/download/v${finalAttrs.version}/affine-${finalAttrs.version}-stable-linux-x64.appimage";
    hash = "sha256-EC/wk+o69wZ4k+dq6FuKXVgYqpLIeF05kxK9j0aPXKw=";
  };

  # ship the upstream launcher entry + icon with the package ($out/bin/affine
  # is created by the FHS env wrapper); modules/home/affine.nix layers a
  # hiPrio xdg.desktopEntries copy on top with the window class set
  extraInstallCommands = ''
    install -Dm 644 ${finalAttrs.contents}/AFFiNE.desktop $out/share/applications/affine.desktop
    install -Dm 644 ${finalAttrs.contents}/affine-electron.png $out/share/icons/hicolor/512x512/apps/affine.png
    substituteInPlace $out/share/applications/affine.desktop \
      --replace-fail 'Exec=AFFiNE %U' 'Exec=affine %U' \
      --replace-fail 'Icon=affine-electron' 'Icon=affine'
  '';

  meta = {
    description = "Workspace with fully merged docs, whiteboards and databases";
    homepage = "https://affine.pro/";
    changelog = "https://github.com/toeverything/AFFiNE/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
    mainProgram = "affine";
  };
})
