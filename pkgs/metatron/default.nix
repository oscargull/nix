# metatron. AI automated pentestng tools
#
# if an import breaks on one of those jumps, pin that package
# back inline, e.g.:
#   (ps.primp.overridePythonAttrs (old: rec {
#     version = "1.2.1";
#     src = pkgs.python3Packages.fetchPypi {
#       pname = "primp"; inherit version; hash = lib.fakeHash;
#     };
#   }))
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
    litellm # appended unpinned in requirements.txt

    # transitive deps (certifi, charset-normalizer, soupsieve, mdurl,
    # markdown-it-py, urllib3, h11, httpcore) ride along automatically
  ]);
in
pkgs.mkShell {
  packages = [ pythonEnv ];

  shellHook = ''
    export PYTHONPATH="$PWD:$PYTHONPATH"
    echo "metatron dev env — run: python metatron.py"
  '';
}
