# vsenderov/tap

My Homebrew tap.

## aerospace-patched

[AeroSpace](https://github.com/nikitabobko/AeroSpace),
the i3-like tiling window manager for macOS,
built from the `dump-tree` branch of my fork:
<https://github.com/vsenderov/AeroSpace/tree/dump-tree>.
It is the upstream release plus one commit
that adds the read-only command `aerospace dump-tree`
(and its man page `aerospace-dump-tree(1)`).
The command prints the exact layout tree of a workspace as JSON,
which [Workspaces](https://github.com/vsenderov/workspaces) uses
to rename a workspace without losing its layout.

The build is ad-hoc signed and not notarized,
and it runs on Apple silicon only.

### Install

```sh
brew tap vsenderov/tap
brew trust --tap vsenderov/tap   # Homebrew 7 loads casks from third-party taps only after you trust them
brew install --cask vsenderov/tap/aerospace-patched
```

The cask conflicts with the official `nikitabobko/tap/aerospace`.
Uninstall that first:

```sh
brew uninstall --cask nikitabobko/tap/aerospace
```

After installing, switch AeroSpace on in
System Settings > Privacy & Security > Accessibility.
macOS treats every ad-hoc signed build as a new app,
so this is needed again after each update.
If the switch is on but AeroSpace still has no access,
remove the entry with the minus button and add it again.

### Update

```sh
brew update
brew upgrade --cask vsenderov/tap/aerospace-patched
```

New versions are built from the fork
(the patch rebased onto the new upstream tag)
and published as a release of the fork,
named `v<upstream version>-dumptree`.

### Roll back to the official build

```sh
brew uninstall --cask vsenderov/tap/aerospace-patched
brew install --cask nikitabobko/tap/aerospace
```

If Homebrew refuses to load the official cask,
trust its tap first: `brew trust --tap nikitabobko/tap`.

## License

The tap itself (cask definitions and documentation) is MIT licensed, see [LICENSE](LICENSE).
AeroSpace is licensed by its authors under its own license, which ships inside the release zip (`legal/`).
