# Homebrew tap

```sh
brew install --cask neelrocketbots/tap/helmr
```

| Cask | App |
| --- | --- |
| `helmr` | [Helmr](https://github.com/neelrocketbots/helmr): turns your Mac into a GitHub Actions self-hosted runner and keeps it working |

Helmr updates itself, so `brew upgrade` leaves it alone unless you add `--greedy`. The
[update workflow](.github/workflows/update-helmr.yml) moves the cask to each new release.
