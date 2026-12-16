# salishdev Homebrew tap

```sh
brew install --cask salishdev/tap/mx-relay
```

Or in a Brewfile:

```ruby
tap "salishdev/tap"
cask "salishdev/tap/mx-relay"
```

## Releasing a new version

After publishing a GitHub release of the app, update `version` and `sha256` in its cask:

```sh
shasum -a 256 MX-Relay-notarized.zip
brew style Casks/mx-relay.rb
```

Then commit and push; `brew upgrade` picks it up.
