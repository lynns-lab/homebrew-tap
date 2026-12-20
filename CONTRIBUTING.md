# Contributing to the tap

Automated formula checks and bottle publication only accept pull requests
from branches in this repository opened by `lynnswap` or `github-actions[bot]`.
For a change from a fork, run the checks locally.

## Formulae

Add or update each tool in its own `Formula/<name>.rb` pull request. Keep build
dependencies, installation steps and functional tests in the Formula. Source URLs
must be public before bottle CI runs.

See Homebrew's [Formula Cookbook](https://docs.brew.sh/Formula-Cookbook)
for the formula format and [tap guide](https://docs.brew.sh/How-to-Create-and-Maintain-a-Tap)
for the repository layout.

## Check a change

Run the script tests from the repository root. The installer tests use temporary
homes, commands and Homebrew prefixes.

```sh
python3 -B -m unittest discover -s scripts -p 'test_*.py'
```

If you change the installer, also run `brew style scripts/install-homebrew.sh`.
