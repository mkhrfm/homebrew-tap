# mkhrfm Homebrew tap

Install [Nana](https://github.com/mkhrfm/nana) on Apple Silicon macOS or
x86-64 Linux with glibc. The formula uses prebuilt GitHub release archives
and checks their SHA-256 digests. The macOS build has no Developer ID
signature or Apple notarization.

```sh
brew install mkhrfm/tap/nana
nana --version
```

To update, run `brew update` and `brew upgrade mkhrfm/tap/nana`.
To remove Nana, run `brew uninstall mkhrfm/tap/nana`. Remove the tap with
`brew untap mkhrfm/tap` if you no longer use it.

## Updating the formula

For each new release, update the version and both digests in
`Formula/nana.rb` using the verified release archives and SHA256SUMS.
Run `brew test mkhrfm/tap/nana` against the newly installed version.
