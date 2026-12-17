# football live scores CLI, from github:codeezer/livescore-cli
{
  stdenv,
  makeWrapper,
  python3,
  source,
}:

let
  # requirements.txt lists: requests, bs4 (beautifulsoup4)
  pythonEnv = python3.withPackages (ps: with ps; [
    requests
    beautifulsoup4
  ]);
in
stdenv.mkDerivation {
  pname = "livescore";
  version = "${source.shortRev}";
  src = source;

  nativeBuildInputs = [
    pythonEnv
    makeWrapper
  ];

  installPhase = ''
    mkdir -p $out/bin $out/lib

    # copy the entrypoint
    cp livescore.py $out/bin/livescore
    chmod +x $out/bin/livescore

    # copy the library
    cp -r lib $out/

    # wrap so it finds python deps and the lib/ at runtime
    wrapProgram $out/bin/livescore \
      --prefix PYTHONPATH : "$out" \
      --prefix PYTHONPATH : "$PYTHONPATH" \
      --set PYTHONNOUSERSITE 1
  '';
}
