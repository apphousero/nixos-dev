{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  nodejs_22,
}:

buildNpmPackage (finalAttrs: {
  pname = "claude-agent-acp";
  version = "0.120.1";

  src = fetchFromGitHub {
    owner = "agentclientprotocol";
    repo = "claude-agent-acp";
    rev = "0c7c1c053dfd69ebf7d984efb4c068d5a5090eb8";
    hash = "sha256-bTn1X6EelsB0ahQvMRpEBihzNZMAx/fP5Jq8osn2a8I=";
  };

  npmDepsHash = "sha256-StosJhsAKrBK3enCeNrgmZbA6tsZ4aZtGJGnz0/Smu0=";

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
