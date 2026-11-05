with import <nixpkgs> {};
callPackage ./default.nix {
  src = builtins.fetchGit {
    url = "https://github.com/stevelr/anytype";
    ref = "main";
  };
}

