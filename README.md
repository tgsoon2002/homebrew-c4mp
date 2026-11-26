# homebrew-c4mp

Homebrew tap for [c4mp](https://github.com/tgsoon2002/c4mp) (formerly c4pm): a zoomable C4 architecture map you and
your AI agents share (plan, code and board). The formula installs the prebuilt binary for macOS (Apple Silicon, Intel)
or Linux (x64) from [c4mp-releases](https://github.com/tgsoon2002/c4mp-releases).

## Install

```sh
brew install tgsoon2002/c4mp/c4mp
c4mp --version
```

## Coming from c4pm

This tap was renamed from `homebrew-c4pm` and the formula from `c4pm` to `c4mp`. `brew update && brew upgrade` moves
an existing install to `c4mp`; the `c4pm` command stays as an alias for two versions.

## Upgrade

```sh
brew update
brew upgrade c4mp
```

## Uninstall

```sh
brew uninstall c4mp
brew untap tgsoon2002/c4mp
```

macOS: brew installs avoid the Gatekeeper download mark, so the unsigned binary runs without the "cannot be opened"
prompt.

Source (Apache-2.0): [github.com/tgsoon2002/c4mp](https://github.com/tgsoon2002/c4mp). Downloads and release notes:
[github.com/tgsoon2002/c4mp-releases](https://github.com/tgsoon2002/c4mp-releases).
