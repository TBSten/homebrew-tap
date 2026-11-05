# homebrew-tap

Homebrew formulae for [katachi](https://github.com/TBSten/katachi).

```sh
brew install tbsten/tap/katachi
katachi --version
```

`Formula/katachi.rb` is updated by katachi's release workflow (`.github/workflows/publish.yml` in
the katachi repository): on every GitHub Release it uploads `katachi-cli-<version>.tar.gz` to the
release and rewrites `url` and `sha256` here.
