# Nutria Homebrew tap

Install the [Nutria programming language](https://nutrialang.org/) on macOS or Linux
(Apple Silicon/ARM64 or Intel/AMD64).

```sh
brew tap nutria-lang/brew https://github.com/nutria-lang/brew
brew install nutria-lang/brew/nutria
nutria --help
```

The explicit tap URL is needed because the repository is named `brew`, not
`homebrew-brew`. Installing the fully qualified name limits Homebrew's trust
to the Nutria formula instead of the whole tap.

To update an existing installation:

```sh
brew update
brew upgrade nutria-lang/brew/nutria
```

The formula installs the official prebuilt archives and pins a SHA-256 for
each platform. No Go toolchain is needed. For a new Nutria release, update the
version, four URLs and hashes against the release's `SHA256SUMS`, then run
`brew test nutria-lang/brew/nutria`.
