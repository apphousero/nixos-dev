# Packages

Custom Nix packages for `nixos-dev`.

## claude-agent-acp

[claude-agent-acp](https://github.com/agentclientprotocol/claude-agent-acp) - an ACP-compatible coding agent powered by the Claude Agent SDK (TypeScript).

- npm: [@agentclientprotocol/claude-agent-acp](https://www.npmjs.com/package/@agentclientprotocol/claude-agent-acp)
- Binary: `claude-agent-acp`
- Install: default `npmInstallHook` (devDependencies pruned, bin from upstream `package.json`)

### Updating claude-agent-acp

```sh
# Update to the latest npm version
./packages/update-claude-agent-acp.sh

# Update to a specific version
./packages/update-claude-agent-acp.sh 0.58.1

# Preview changes without writing
./packages/update-claude-agent-acp.sh --dry-run 0.58.1
```

## aoaoe

[agent-of-agent-of-empires](https://github.com/Talador12/agent-of-agent-of-empires) - autonomous supervisor for agent-of-empires sessions (OpenCode/Claude Code).

- npm: [aoaoe](https://www.npmjs.com/package/aoaoe)
- Binaries: `aoaoe`, `aoaoe-chat`
- Runtime: shells out to `aoe`, `tmux`, `gh` (and optionally `claude`/`opencode`); `tmux`+`gh` are prefixed onto PATH by `wrapProgram` around the npm-generated bin, `aoe` resolves from the ambient PATH on `useAoe` hosts.

### Updating aoaoe

```sh
# Update to the latest npm version
./packages/update-aoaoe.sh

# Update to a specific version
./packages/update-aoaoe.sh 8.0.0

# Preview changes without writing
./packages/update-aoaoe.sh --dry-run 8.0.0
```

## mistral-vibe

[mistral-vibe](https://github.com/mistralai/mistral-vibe) - Mistral CLI, re-exported from nixpkgs with all its tests disabled (`doCheck = false; doInstallCheck = false`): the ~2900 Textual/pytest-asyncio tests take too long and there is no aarch64 cache hit, so every rebuild would run them.

nixpkgs builds vibe against pinned `opentelemetry-api` / `textual` versions, so the python deps listed in `rebuiltPythonDeps` are rebuilt from source too; their tests are disabled the same way. If a nixpkgs bump makes more deps rebuild, list them with `nix build --dry-run .#packages.<system>.mistral-vibe` ("will be built") and add the missing ones.

- Binary: `vibe`
- Version follows the pinned `nixpkgs`; no update script needed.
- Applied to `pkgs.mistral-vibe` by the overlay in `nixosModules.development` / `desktop` / `wsl`; also available directly as `nixos-dev.packages.${system}.mistral-vibe`.
- Installed (`vibe` on `PATH`) only by the exported `nixosModules.development` / `desktop` / `wsl`, not by this flake's own `nixosConfigurations`.


## Updating all

`./packages/update-all.sh` runs every `update-*.sh` above (pi-acp, claude-agent-acp, aoaoe) in order and stops on the first failure. `prefetch-npm-deps` runs from this flake's locked nixpkgs.
