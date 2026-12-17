{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  nodejs_22,
}:

buildNpmPackage (finalAttrs: {
  pname = "claude-agent-acp";
  version = "0.118.1";

  src = fetchFromGitHub {
    owner = "agentclientprotocol";
    repo = "claude-agent-acp";
    rev = "37be4f3713172c663ab048485f34e683e117bdc7";
    hash = "sha256-bxn0BN0v0YM+9TVLiPJcYfMEaArLQMrthgW19q2XB/Q=";
  };

  npmDepsHash = "sha256-IbD6CibSSLDW53OGTUQ6uB+KZcuBzJhWoA4w0g3N4xY=";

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
