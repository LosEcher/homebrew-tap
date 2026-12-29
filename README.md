# LosEcher Homebrew tap

Formulas for the [delivery-guard](https://github.com/LosEcher/delivery-guard) suite —
a free, MIT-licensed guard suite for AI coding agents.

## Install

```sh
brew install LosEcher/tap/fmtguard
brew install LosEcher/tap/sandbox-run
brew install LosEcher/tap/verify-gate
brew install LosEcher/tap/unirun
```

On Homebrew 7+, third-party taps must be trusted once before installing:

```sh
brew trust losecher/tap
```

Or tap once and use short names:

```sh
brew tap LosEcher/tap
brew install fmtguard sandbox-run verify-gate unirun
```

## Formulas

| Formula | Tool version | Source |
|---|---|---|
| `fmtguard` | 0.4.2 | [crates/fmtguard](https://github.com/LosEcher/delivery-guard/tree/main/crates/fmtguard) |
| `sandbox-run` | 0.1.3 | [crates/sandbox-run](https://github.com/LosEcher/delivery-guard/tree/main/crates/sandbox-run) |
| `verify-gate` | 0.3.1 | [crates/verify-gate](https://github.com/LosEcher/delivery-guard/tree/main/crates/verify-gate) |
| `unirun` | 0.5.0 | [crates/unirun](https://github.com/LosEcher/delivery-guard/tree/main/crates/unirun) |

Formulas install the prebuilt binaries from
[delivery-guard releases](https://github.com/LosEcher/delivery-guard/releases) for
macOS (arm64 / x86_64) and Linux (x86_64 / arm64), so no Rust toolchain is
needed. Sources are MIT licensed.

## Updating a formula

When a new delivery-guard release ships:

1. Update the release tag and per-platform `url`/`sha256` in `Formula/<tool>.rb`.
2. Update `version` to the tool's crate version.
3. Run `brew audit --strict --formula LosEcher/tap/<tool>`.
