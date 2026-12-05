<a href="https://empryo.com">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="screenshots/empryo-banner-light.svg">
    <img src="screenshots/empryo-banner-dark.svg" width="840" alt="Ambient music, made for Empryo: the Empryo mote floats above the Ambient music tab">
  </picture>
</a>

# Ambient music for Empryo

Calm, never-looping ambient music that plays inside [Empryo](https://empryo.com) and follows what your agents are doing.

New to Empryo? It is an AI coding harness for desktop and terminal that maps your projects, edits code by name and checks its own work. [Download it](https://empryo.com/download) or [read the docs](https://empryo.com/docs).

The music is generated on your computer as it plays, so there is nothing to download and no track to repeat.

<img src="screenshots/player-dark.png" alt="The player strip above the message box playing Amniotic rain, with waves moving to the music">

<table>
<tr><th>Style menu</th><th>Settings</th></tr>
<tr>
<td valign="top">

<img src="screenshots/menu-dark.png" alt="Style menu with Favorites and the four style groups, Amniotic rain playing">

</td>
<td valign="top">

<img src="screenshots/settings-dark.png" alt="Settings with the side menu, style filter, pinned noise key, now-playing chip and style cards">

<img src="screenshots/settings-behavior-dark.png" alt="Behavior settings, with new windows set not to start playing">

</td>
</tr>
</table>

<details>
<summary><b>See light and dark side by side</b></summary>
<br>

<table>
<tr><th></th><th>Dark</th><th>Light</th></tr>
<tr><th>Player</th><td><img src="screenshots/player-dark.png" alt="Player strip on a dark theme"></td><td><img src="screenshots/player-light.png" alt="Player strip on a light theme"></td></tr>
<tr><th>Style menu</th><td><img src="screenshots/menu-dark.png" alt="Style menu on a dark theme"></td><td><img src="screenshots/menu-light.png" alt="Style menu on a light theme"></td></tr>
<tr><th>Settings</th><td><img src="screenshots/settings-dark.png" alt="Settings on a dark theme"></td><td><img src="screenshots/settings-light.png" alt="Settings on a light theme"></td></tr>
<tr><th>Behavior</th><td><img src="screenshots/settings-behavior-dark.png" alt="Behavior settings on a dark theme"></td><td><img src="screenshots/settings-behavior-light.png" alt="Behavior settings on a light theme"></td></tr>
</table>

</details>

## Install

In Empryo, install a morph from GitHub with:

```
edheltzel/empryo-ambient-music/ambient-music.json
```

Or open the Morphs panel and paste this repo's `ambient-music.json` link.

## Features

- **Player strip** above the message box: play/stop, volume, style menu, and soft waves that move with the music. Click its icon to open Settings.
- **24 styles** in four groups (Primordial, Kindle, Amnion, Bloom), plus **Favorites** and **Yours**, including two white-noise rain styles for focus: Amniotic rain and Spore rain.
- **Settings** with a side menu, search, and a style filter. The noise key and what is playing stay pinned while you scroll.
- **Noise colors**: white, pink, brown, or a brown-white blend, each shown with its top frequency.
- **Follows your agents**: livelier while one is working, with a chime when something waits for you.
- **Pauses when you're away**, so it does not keep your computer awake.
- **Quiet new windows**: a new window does not start playing unless you turn that on in Settings.
- **Describe your own**: ask the agent for a mood and it builds a new style.
- **Play a link**: SoundCloud or a direct audio stream. YouTube does not play inside Empryo.
- **Follows your theme**: colors match any Empryo theme, and the background animations are stronger on light themes so they stay visible.
- **Shortcut**: ⌥⌘P plays or stops.

## Sound quality

| Setting | What changes |
|---|---|
| Performance | Lightest on your computer. Bells and hiss sound duller and the echo fades sooner. |
| Balanced | The default. Close to full detail with a medium echo, at much less work. |
| High quality | Full detail and the longest echo. Uses the most CPU and battery. |

## Release

`publish.fish` (fish) and `publish.sh` (POSIX sh: runs in sh, bash, zsh and dash) do the same job: copy the live morph with its settings reset to defaults, then create this repo and tag the release. Both need `jq`, `git` and `gh`.

## License

MIT. See [LICENSE](LICENSE).
