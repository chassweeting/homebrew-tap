# Homebrew tap

Homebrew formulae by [@chassweeting](https://github.com/chassweeting).

## Copilot Session Viewer

[Browse your local GitHub Copilot CLI sessions](https://github.com/chassweeting/copilot-session-viewer) in the terminal.

```sh
brew install chassweeting/tap/copilot-session-viewer
session-tui
```

Homebrew builds it from source, and installs Rust to do so if you don't already have Homebrew's copy.

To update or remove it:

```sh
brew upgrade copilot-session-viewer
brew uninstall copilot-session-viewer
```

## Publishing a new version

1. In `copilot-session-viewer`, update `version` in `Cargo.toml`, run `cargo build` to update `Cargo.lock`, and merge.
2. Tag that commit, for example `v0.2.0`, and push the tag.
3. Get the checksum of its archive:

   ```sh
   curl -sL https://github.com/chassweeting/copilot-session-viewer/archive/refs/tags/v0.2.0.tar.gz | shasum -a 256
   ```

4. Update `url` and `sha256` in `Formula/copilot-session-viewer.rb`, then push. The first version points to a commit, not a
   tag, so also delete its `version` line when you switch; Homebrew reads the version from the tag.
