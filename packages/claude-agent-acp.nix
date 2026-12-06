{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  nodejs_22,
}:

buildNpmPackage (finalAttrs: {
  pname = "claude-agent-acp";
  version = "0.115.0";

  src = fetchFromGitHub {
    owner = "agentclientprotocol";
    repo = "claude-agent-acp";
    rev = "2c2c6008bfbb2f510e3d5fafb7b1ef0ca94ce243";
    hash = "sha256-vm2i9yFmxgYDHe4h4Iuqu87JPtIcgFrU9VJmUxS1dNM=";
  };

  npmDepsHash = "sha256-X2YoZaGmpZ5/RevEu4mr51AHAzc20CDDmU3ION+gnko=";

  nodejs = nodejs_22;

  npmBuildScript = "build";

  meta = {
    description = "An ACP-compatible coding agent powered by the Claude Agent SDK (TypeScript)";
    homepage = "https://github.com/agentclientprotocol/claude-agent-acp";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
    mainProgram = "claude-agent-acp";
  };
})
