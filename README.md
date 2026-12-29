# Wickwalk · 灯行

Guide a small walking candle wick through the night, along roads that only exist from where you stand.

**[Play it](https://highestop.github.io/wickwalk/)**

![Wick lights the first lantern in Borrowed Light](docs/borrowed-light.webp)

## How it works

- **If it looks joined, it is joined.** Turn an arm or raise a platform until two paths meet on screen, then walk across, however far apart they really are.
- **Light every paper lantern.** Then step under the sky lantern and let it carry you off.
- **Light can be a road.** In the last level, some tiles are solid only while a lit lantern looks close to them, and some lanterns ride on the mechanisms you move.

## Levels

| # | Level | Mechanisms | Lanterns | Fewest moves |
| --- | --- | --- | --- | --- |
| 1 | First Ember | Turning arm | 1 | 2 |
| 2 | Rising Tide | Lift | 1 | 2 |
| 3 | The Long Way Round | Flipping arm, sliding platform | 2 | 4 |
| 4 | Borrowed Light | Lantern arm, counterweight lifts, night tiles | 4 | 8 |

A move is one turn or slide of a mechanism. Walking is free, and no move can leave you stuck.

| First Ember | Rising Tide | The Long Way Round |
| --- | --- | --- |
| ![First Ember](docs/first-ember.webp) | ![Rising Tide](docs/rising-tide.webp) | ![The Long Way Round](docs/long-way-round.webp) |

## Controls

- **Mouse or touch:** drag a marked block to turn or slide it. Tap a tile to walk there.
- **Keyboard:** `1`–`4` choose an unlocked level, `R` restart, `M` mute.

The interface follows your browser language, Chinese or English. Progress stays in your browser.

## Small on purpose

- One HTML file, about 15 KB gzipped. No dependencies, image files or audio files, and no network requests after it loads.
- WebGL draws the world. Web Audio synthesises every sound and the music as you play.

## Development

There is no build step. `site/` is the only directory that gets published.

```bash
node test/solve.mjs -v                  # explore every reachable state and print the shortest solutions
python3 -m http.server 8123 -d site     # play locally
```

The solver fails if a level cannot be solved, can strand the player, or lets mechanisms overlap. `test/play.sh` plays all levels with real mouse input. It needs [`agent-browser`](https://github.com/vercel-labs/agent-browser) with the game already open and started.

## Credits

Wickwalk is an independent, non-commercial project made for fun. Its perspective puzzles are inspired by the genre that games such as Monument Valley made popular. The name, character, art, levels and sound are original, it contains no assets from other games, and it is not affiliated with or endorsed by their makers.

## Feedback and license

- Found a bug or have an idea? Open an [issue](https://github.com/highestop/wickwalk/issues) using synthetic examples only. External pull requests are disabled.
- [MIT License](LICENSE).
