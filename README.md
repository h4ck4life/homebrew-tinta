# homebrew-tinta

Homebrew tap for [Tinta](https://github.com/h4ck4life/tinta), a lean keyboard-first native text editor.

```sh
brew tap h4ck4life/tinta
brew install --cask tinta
```

Or in one command:

```sh
brew install --cask h4ck4life/tinta/tinta
```

Tinta requires macOS 12 Monterey or newer. Builds are currently unsigned; if macOS blocks the first launch, right-click **Tinta.app** → **Open**, or run:

```sh
xattr -dr com.apple.quarantine /Applications/Tinta.app
```
