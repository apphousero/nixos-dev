{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  nodejs_22,
}:

buildNpmPackage (finalAttrs: {
  pname = "pi-acp";
  version = "0.0.36";

  src = fetchFromGitHub {
    owner = "svkozak";
    repo = "pi-acp";
    rev = "0f7cafcf761949d6b9a5d2d8e9a4d90a279066f1";
    hash = "sha256-a/96CITPWY0EablzibxhbD3H4QYusWFBbo1nSz0YZKs=";
  };

  npmDepsHash = "sha256-15pACGGJYxTnlfsfsWmKh7gNx5wHyNSWYNXRIfruthw=";

  nodejs = nodejs_22;

  npmBuildScript = "build";

  meta = {
    description = "ACP (Agent Client Protocol) adapter for pi coding agent";
    homepage = "https://github.com/svkozak/pi-acp";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
    mainProgram = "pi-acp";
  };
})
