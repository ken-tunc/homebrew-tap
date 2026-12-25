# homebrew-tap

Homebrew formulae for my own tools.

```sh
brew install ken-tunc/tap/launchjob
```

| Formula | Description |
| --- | --- |
| [launchjob](https://github.com/ken-tunc/launchjob) | Schedule commands and Claude Code prompts with launchd |

The [launchjob workflow](.github/workflows/launchjob.yml) looks for a new release every day and updates the formula after testing it on macOS. To update at once, run it by hand:

```sh
gh workflow run launchjob.yml --repo ken-tunc/homebrew-tap
```
