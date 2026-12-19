# iTofu's Homebrew tap

Homebrew formulae for [iTofu](https://github.com/iTofu)'s tools.

## agyq

[agyq](https://github.com/iTofu/agyq) shows local quota snapshots for multiple
Antigravity CLI accounts.

```sh
brew install iTofu/tap/agyq
agyq setup
agyq add
```

Open a new `agy` session to start capturing readings. Run `agyq setup --remove`
before uninstalling to restore the previous status line.

## rxr

[rxr](https://github.com/iTofu/rxr) keeps per-pane session history for the Rex terminal across
server restarts and prefills the resume command for interrupted agent sessions.

```sh
brew install iTofu/tap/rxr
rxr setup
```

See the [rxr README](https://github.com/iTofu/rxr) for what `rxr setup` changes, upgrading and
removal.
