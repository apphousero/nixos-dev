{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  nodejs_22,
}:

buildNpmPackage (finalAttrs: {
  pname = "claude-agent-acp";
  version = "0.117.1";

  src = fetchFromGitHub {
    owner = "agentclientprotocol";
    repo = "claude-agent-acp";
    rev = "b8e62260816aa7dcc0840cc4b2cd2dedc758bb78";
    hash = "sha256-TjcMEDBRW1gcjaR7PR0O/23Xca3tp7MgCxaiQJi0I+E=";
  };

  npmDepsHash = "sha256-gAWu0qZbMyNdBb1tTWao/wLGC6Iv5cYg8ZojypIlNAY=";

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
