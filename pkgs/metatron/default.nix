# dev shell for metatron, an AI-assisted pentesting tool
{ pkgs ? import <nixpkgs> { } }:

let
  pythonEnv = pkgs.python3.withPackages (ps: with ps; [
    # direct deps from requirements.txt
    anyio
    beautifulsoup4
    click
    httpx
    idna
    lxml
    mysql-connector-python
    pillow
    primp
    ddgs
    pygments
    reportlab
    requests
    rich
    typing-extensions
    litellm

  ]);
in
pkgs.mkShell {
  packages = [ pythonEnv ];

  shellHook = ''
    export PYTHONPATH="$PWD:$PYTHONPATH"
    echo "metatron dev env — run: python metatron.py"
  '';
}
