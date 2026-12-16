# salishdev Homebrew tap

```sh
brew install --cask salishdev/tap/mx-relay
brew install --cask salishdev/tap/hex
```

Or in a Brewfile:

```ruby
tap "salishdev/tap"
cask "salishdev/tap/mx-relay"
cask "salishdev/tap/hex"
```

## Releasing a new version

After publishing a GitHub release of the app, update `version` and `sha256` in its cask:

```sh
shasum -a 256 MX-Relay-notarized.zip   # Hex: the release's SHA256SUMS lists Hex-<version>.zip
brew style Casks/mx-relay.rb
```

Then commit and push; `brew upgrade` picks it up.
