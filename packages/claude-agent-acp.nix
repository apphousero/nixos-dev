{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  nodejs_22,
}:

buildNpmPackage (finalAttrs: {
  pname = "claude-agent-acp";
  version = "0.113.0";

  src = fetchFromGitHub {
    owner = "agentclientprotocol";
    repo = "claude-agent-acp";
    rev = "764fb84f9f668dc1b490aa726ee982c1e53ccd7e";
    hash = "sha256-w5Pnpb157/pZY9sEhZUMw7UpAM/gedG+29AshM8Hd78=";
  };

  npmDepsHash = "sha256-HVrn5HhGLmglPn3YaHzsM5YbnwvqEGzj3uXHxQUB4Wg=";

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
