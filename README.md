# Homebrew tap for Clast Browser

Homebrew formulae for [Clast Browser](https://github.com/clast-dev/browser).

## Install the nightly on Linux

The `clast-browser@nightly` formula installs the `clast-browser` command
(service, CLI and MCP server) from the newest nightly. It needs x86_64 Linux
with glibc 2.39 or newer. It does not install the window.

Homebrew loads formulae from taps outside its own only after you trust them:

```sh
brew trust --formula clast-dev/tap/clast-browser-nightly
brew install clast-dev/tap/clast-browser@nightly
clast-browser --version
```

`clast-browser@nightly` is an alias of `clast-browser-nightly`. The formula
pins one nightly's archive and its SHA-256 from the release's `SHA256SUMS`.
Homebrew downloads and checks that archive when it installs.

To move to a newer nightly, run `brew update` and then
`brew upgrade clast-browser-nightly`. To remove it, run
`brew uninstall clast-browser-nightly`. Browser data lives elsewhere and stays.

A formula without `@nightly` and a cask for the Mac app will follow once alpha
and release builds exist. The Mac cask also waits for signed and notarized
builds.

## How the formula is updated

The [Formula workflow](.github/workflows/formula.yml) runs every two hours.
It generates the formula with
`scripts/install.sh nightly --brew-formula` from clast-dev/browser, then
audits, installs and tests it before pushing a change. Every nightly stays
published, so an older formula keeps working.

Report problems in [clast-dev/browser](https://github.com/clast-dev/browser/issues).
