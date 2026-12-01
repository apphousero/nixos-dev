{ pkgs }:

let
  rebuiltPythonDeps = [
    "jsonpath-python"
    "mistralai"
    "opentelemetry-api"
    "opentelemetry-exporter-otlp-proto-common"
    "opentelemetry-exporter-otlp-proto-http"
    "opentelemetry-proto"
    "opentelemetry-sdk"
    "opentelemetry-semantic-conventions"
    "textual-speedups"
  ];
  noChecks = _: {
    doCheck = false;
    doInstallCheck = false;
  };
  pkgs' = pkgs.extend (
    _final: prev: {
      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
        (
          _pyFinal: pyPrev:
          pkgs.lib.genAttrs rebuiltPythonDeps (name: pyPrev.${name}.overridePythonAttrs noChecks)
        )
      ];
    }
  );
in
(pkgs.mistral-vibe.override { inherit (pkgs') python3; }).overridePythonAttrs noChecks
