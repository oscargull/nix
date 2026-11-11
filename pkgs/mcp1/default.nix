# MCP python SDK, 1.x series.
#
# nixpkgs' python3Packages.mcp is 2.x, which removed mcp.server.fastmcp some services need
{ lib, python3Packages, src }:

let
  version = "1.30.0";
in
python3Packages.buildPythonPackage {
  pname = "mcp"; # python import name stays `mcp`
  inherit version src;

  pyproject = true;

  build-system = with python3Packages; [
    hatchling
    uv-dynamic-versioning
  ];

  UV_DYNAMIC_VERSIONING_BYPASS = version;

  dependencies = with python3Packages; [
    anyio
    httpx
    httpx-sse
    pydantic
    pydantic-settings
    starlette
    python-multipart
    sse-starlette
    uvicorn
    jsonschema
    pyjwt
    typing-extensions
    typing-inspection
  ];

  pythonImportsCheck = [ "mcp" ];

  doCheck = false;

  meta = {
    description = "Model Context Protocol SDK (python), 1.x series";
    homepage = "https://github.com/modelcontextprotocol/python-sdk";
    license = lib.licenses.mit;
  };
}
