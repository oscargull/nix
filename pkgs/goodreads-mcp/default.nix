# goodreads-mcp: read-only Goodreads MCP server (scrapes the site, no API key).
{ lib, python3Packages, src, mcp1 }:

let
  pyproject = lib.importTOML "${src}/pyproject.toml";
in
python3Packages.buildPythonApplication {
  pname = "goodreads-mcp";
  version = "${pyproject.project.version}-${src.shortRev or "dirty"}";
  inherit src;

  pyproject = true;

  build-system = with python3Packages; [
    hatchling
  ];

  # mcp 1.x from pkgs/mcp1 (nixpkgs' mcp is 2.x).
  dependencies = [ mcp1 ] ++ (with python3Packages; [
    httpx
  ]);

  pythonImportsCheck = [ "goodreads_mcp.server" ];

  doCheck = false;

  meta = {
    description = pyproject.project.description;
    homepage = "https://github.com/shreeyachand/goodreads-mcp";
    license = lib.licenses.mit;
    mainProgram = "goodreads-mcp";
  };
}
