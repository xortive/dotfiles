# Personal configuration

A public-safe, reusable Home Manager and nix-darwin foundation for existing
macOS and Linux installations. It does not manage an operating system and does
not take package authority away from a native package manager.

## Safety contract

This repository intentionally contains no fixed hostname, username, home path,
work identity, private URL, package tap, credential, certificate, or generated
application state. Machine-specific input belongs in an untracked `local.nix`
or in a separate private overlay.

Before any public push, install and retain the repository hook:

```sh
./bootstrap/install-git-hooks
./scripts/public-safety-scan
```

The hook scans both the working tree and every local commit being pushed. It
fails on forbidden work markers, local absolute paths, and common credential
shapes. A clean scan is required but is not a substitute for human review.

## Composition

- `homeManagerModules.personal` is the portable Home Manager module.
- `darwinModules.personal` is the portable nix-darwin base module.
- `lib.mkDarwinConfiguration` composes nix-darwin, embedded Home Manager, the
  base module, caller-supplied user values, and extra modules.

The initial modules deliberately deploy only inert source fragments under
`~/.config/dotfiles`. They do not claim an existing `.zshrc`, `.gitconfig`,
editor settings file, or an agent application's mutable state. A caller must
build and inspect the activation package before approving any per-file cutover.

## Bootstrap and rollback

1. Install the Nix package manager using the approved procedure for the host.
2. Keep the native package manager responsible for general developer tools.
3. For macOS, instantiate a named configuration with
   `lib.mkDarwinConfiguration`; on Linux, instantiate Home Manager standalone
   with `homeManagerModules.personal`.
4. Build the activation package and inspect generated targets before switching.
5. Authenticate and enroll secrets through the appropriate external process;
   never add generated credentials to this repository.

Rollback is the native activation tool's rollback operation. Do not remove a
legacy target until its replacement has been used successfully and its previous
content has a verified backup.
