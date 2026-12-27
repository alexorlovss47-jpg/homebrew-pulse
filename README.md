# homebrew-pulse

Homebrew tap for [Pulse](https://github.com/alexorlovss47-jpg/pulse) — a native
system monitor for macOS on Apple Silicon that reads real temperatures and
energy consumption **without sudo**.

## Install

```bash
brew install --cask alexorlovss47-jpg/pulse/pulse
```

One command: it taps this repository, downloads the DMG, and puts Pulse in
`/Applications`. Pulse then lives in the menu bar (status item), not in the
Dock.

If Homebrew asks you to trust the tap, accept it or run:

```bash
brew trust alexorlovss47-jpg/pulse
```

## Upgrade

```bash
brew update
brew upgrade --cask pulse
```

## Uninstall

```bash
brew uninstall --cask pulse
```

To remove preferences and application data as well:

```bash
brew uninstall --zap --cask pulse
```

## Note on code signing

Pulse is ad-hoc signed and **not notarized** by Apple (notarization requires a
paid Apple Developer account). Installing through Homebrew avoids the
Gatekeeper prompt, because Homebrew clears the quarantine flag as part of a
cask install.

If you install the DMG by hand instead, macOS may refuse to open it. In that
case right-click → **Open** → **Open**, or run:

```bash
xattr -dr com.apple.quarantine /Applications/Pulse.app
```

## Requirements

- macOS 11 Big Sur or later
- **Apple Silicon only** (arm64). The build targets `aarch64-apple-darwin`:
  temperatures and power come from Apple's CLPC counters via IOKit, and those
  keys are specific to Apple chips.

## Updating this tap

When a new release is published, update `version` and `sha256` in
`Casks/pulse.rb`:

```bash
VERSION=<new version>
curl -sL -o pulse.dmg \
  "https://github.com/alexorlovss47-jpg/pulse/releases/download/v${VERSION}/Pulse_${VERSION}_aarch64.dmg"
shasum -a 256 pulse.dmg
```

Then commit and push. Homebrew picks it up on the user's next `brew update`.

## License

The cask definition is MIT, same as the application.
