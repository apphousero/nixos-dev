{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  nodejs_22,
}:

buildNpmPackage (finalAttrs: {
  pname = "claude-agent-acp";
  version = "0.116.0";

  src = fetchFromGitHub {
    owner = "agentclientprotocol";
    repo = "claude-agent-acp";
    rev = "e03a7ec7969fcce7953003e48482cfadcff003c8";
    hash = "sha256-RurO2ZRMhc2IzMX3065PDXeIlYq9rPnWXbaP/qDDpXo=";
  };

  npmDepsHash = "sha256-fnUQvu/RwXTw/Q2BE/5YzaJnqdlk8f0c2IdiuxhmnpM=";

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
