# Migration status

## Phase 1 scope

The public foundation remains intentionally conservative:

- flake inputs pin Nixpkgs, Home Manager, nix-darwin, and the VS Code extension
  manifest;
- the flake exposes reusable modules and a parameterized Darwin constructor,
  without host outputs or machine identity;
- the base has no Nix-owned developer packages;
- the Homebrew module is enabled with empty declarations and no cleanup;
- generic Git and shell fragments are deployed under new inactive paths only;
- a portable VS Code settings/keybindings/extension profile is declared, but
  activation remains blocked on target-file review and Settings Sync sign-out;
- agent live configuration remains deferred because its ownership is mixed or
  not yet proven immutable.

`flake.lock` is committed from an isolated Nix evaluation environment. It pins
the configured release branches to immutable revisions and must be refreshed
only through `nix flake lock` followed by review.

## Ordered progress

| Plan step | Status | Evidence / remaining work |
| --- | --- | --- |
| Phase 0 — preserve and measure | Complete | The private overlay's Phase 0 inventory records the backup, target ownership table, and collision baseline. |
| Phase 1.1 — personal flake and reusable Darwin base | Complete | `flake.nix` exposes reusable Home Manager and Darwin modules plus `lib.mkDarwinConfiguration`. |
| Phase 1.2 — low-risk portable immutable content | Complete, not cut over | Inert Git, Zsh/prompt, Jujutsu guard, and Vim fragments use new `.config/dotfiles` targets only. |
| Phase 1.3 — Homebrew module and inventory capture | Complete, declaration intentionally empty | The module uses `cleanup = "none"`; package selection remains a later reviewed decision. |
| Phase 1.4 — build and inspect Darwin activation | Complete, not switched | On the target macOS host, `nix flake check --all-systems` passed and the generic native Darwin `system.build.toplevel` closure built successfully. Its Home Manager activation derivation exists and its generated home targets have no collision with the preserved legacy inventory. |

| Phase 3.1 — portable VS Code composition | Complete, not activated | `nix-vscode-extensions` is pinned and a small marketplace extension manifest plus portable settings/keybindings are declared. A native VS Code placeholder satisfies the Home Manager 24.11 API without installing the application. |
| Phase 3.2 — VS Code Settings Sync boundary | Pending manual action | Settings Sync must be disabled and signed out for every managed profile before any activation. |
| Phase 3.3 — native-app target verification | Pending | Inspect the target paths and conflict report against the native VS Code build before cutover. |

The private overlay may now compose its work-only agent and editor settings. No legacy target is approved for cutover.

## Required gates before activation

1. `nix flake check --all-systems` passed both in the isolated evaluator and natively on the target host.
2. The native generic Darwin activation closure built without switching.
3. Every generated home target was compared with the preserved legacy inventory; none overlap.
4. The native package-manager inventory was captured; its declarations remain intentionally empty pending review.
5. The public-safety scan and pre-push hook pass.

No legacy target has been approved for cutover.
