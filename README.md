# Ambient music for Empryo

Calm, never-looping ambient music that plays inside [Empryo](https://empryo.com) and follows what your agents are doing.

The music is generated on your computer as it plays, so there is nothing to download and no track to repeat.

![The player strip above the message box, with waves moving to the music](screenshots/player.png)

| Style menu | Settings |
|---|---|
| ![Style menu with groups in two columns](screenshots/menu.png) | ![Settings window with style cards, volume and sound quality](screenshots/settings.png) |

## Install

In Empryo, install a morph from GitHub with:

```
edheltzel/empryo-ambient-music/ambient-music.json
```

Or open the Morphs panel and paste this repo's `ambient-music.json` link.

## Features

- **Player strip** above the message box: play/stop, volume, style menu, and soft waves that move with the music.
- **22 styles** in four groups (Primordial, Kindle, Amnion, Bloom), plus **Favorites** and **Yours**.
- **Noise colours**: white, pink, brown, or a brown-white blend, each shown with its top frequency.
- **Follows your agents**: livelier while one is working, with a chime when something waits for you.
- **Pauses when you're away**, so it does not keep your computer awake.
- **Describe your own**: ask the agent for a mood and it builds a new style.
- **Play a link**: SoundCloud or a direct audio stream. YouTube does not play inside Empryo.
- **Shortcut**: ⌥⌘P plays or stops.

## Sound quality

| Setting | What changes |
|---|---|
| Performance | Lightest on your computer. Bells and hiss sound duller and the echo fades sooner. |
| Balanced | The default. Close to full detail with a medium echo, at much less work. |
| High quality | Full detail and the longest echo. Uses the most CPU and battery. |

## Release

`publish.fish` (fish) and `publish.sh` (POSIX sh: runs in sh, bash, zsh and dash) do the same job: copy the live morph with its settings reset to defaults, then create this repo and tag the release. Both need `jq`, `git` and `gh`.

## Licence

MIT. See [LICENSE](LICENSE).
