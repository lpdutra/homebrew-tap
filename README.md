# lpdutra/tap

Homebrew formulae and casks.

```sh
brew tap lpdutra/tap
```

| Name | Install | |
|---|---|---|
| Garimpo | `brew install --cask garimpo` | Ready-made app for macOS 26+ on Apple Silicon |
| Garimpo | `brew install garimpo` | Prebuilt for macOS 15 and 26 on Apple Silicon and for Linux (x86_64, arm64); builds from source elsewhere |

Homebrew may ask you to trust the tap before installing a formula from it: `brew trust lpdutra/tap`.

Bottles (prebuilt packages) are made by the **Bottles** workflow in the Actions tab: run it after a
formula update, then commit the formula it keeps as an artifact, which has the new `bottle do` block.
When the version changes, remove the old `bottle do` block in the same commit as the new version.

Garimpo is a fast, light file search and replace tool: <https://github.com/lpdutra/Garimpo_Search_Tool>
