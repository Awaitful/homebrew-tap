# Awaitful for Mac, with Homebrew

```sh
brew install awaitful/tap/awaitful
```

The first time, Homebrew asks whether to trust this tap. After that, `brew upgrade` and
`brew uninstall awaitful` work by name.

Awaitful shows one sponsored line in your menu bar, or in a small panel, while your AI agent is
thinking, and you earn a share of what the advertiser paid. It never reads your code, your prompts,
or anything your agent says. It works with Claude Code, OpenAI Codex, Cursor, GitHub Copilot and Grok
Build. More at [awaitful.com](https://awaitful.com).

## Updates

Awaitful updates itself, so `brew upgrade` leaves it alone unless you add `--greedy`.

## Uninstalling

Awaitful adds hooks to your AI agents' settings, so take those out first: open Awaitful's Settings,
go to General, and choose Uninstall Awaitful. It opens in Terminal and asks before it changes
anything. Then:

```sh
brew uninstall awaitful
```

If you kept your Mac linked while uninstalling, your Awaitful settings stay for a later install.
`brew uninstall --zap awaitful` removes those too.

## Where things live

The app's releases, its update feed, and the source of Awaitful's editor and browser extensions are
at [Awaitful/awaitful](https://github.com/Awaitful/awaitful). Report problems there, and star or
watch it to follow releases.

This repository holds only the cask. Awaitful's release workflow writes it on every Mac release, so
a change made here directly is overwritten by the next one.
