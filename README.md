# iPhone Duo Reveal Wallpaper

Create a single wallpaper that tells a story in two views. The right half stands alone on the outside screen. Opening the phone reveals the rest of the scene on the left.

| Closed · right half | Open · full wallpaper |
| :---: | :---: |
| <img alt="A painted dragon miniature on a desk beside a rolled map and dice" src="assets/outside.png" width="268"> | <img alt="The map becomes a lava cavern where four adventurers face the living dragon" src="assets/red-dragon.png" width="536"> |

**A natural 20.** With the phone closed, it’s game night. “Can we find the entrance?” a player asks. The d20 comes to rest beside a painted red dragon guarding a tiny stone arch. A perfect roll.

Unfold the phone and follow the river off the map. Ink turns to lava, the little arch becomes a fortress gate, and four adventurers look up as a very real dragon lowers its head.

*“You found the entrance,” says the game master. “And the dragon found you.”*

## Reference gallery

[Browse the iPhone Duo Wallpapers collection on Google Drive](https://drive.google.com/drive/folders/1eycABSQovAxGmkyb0hQW9yI4-yTK3Q_s?usp=drive_link). Try covering the left half of a wallpaper, then uncover it. Notice which detail connects the two views. Try the same trick with a different subject, palette, or style.

## Try it

In **ChatGPT**, type `@`, select **iPhone Duo Reveal Wallpaper**, then describe your subject. In **Codex**, pick it from `/skills` or use `$iphone-duo-reveal-wallpaper`.

> A brass orrery sits on a night watchman's desk. Follow one of its rings across the fold and reveal a tiny crew repairing a broken ring around Saturn. Use indigo shadows and amber instrument lights.

> Show a ship in a bottle on a windowsill. Open the phone to discover the same ship being lifted out of the sea by a giant octopus. Let the grain of the wooden sill become the waves.

The default is detailed 16-bit pixel art. Ask for another style or attach a previous wallpaper for a targeted edit. Rendering requires an image-capable agent. Without one, the skill produces an image prompt and a layout guide.

## Install

- **ChatGPT:** Download this repository as a ZIP. In [Skills](https://chatgpt.com/skills), choose **Add → Upload from your computer** if available. If prompted for a folder, select the extracted folder containing [SKILL.md](SKILL.md).
- **Codex:** Clone the repository into your personal skills directory:

```sh
git clone https://github.com/thatapplefreak/iphone-duo-reveal-wallpaper.git ~/.agents/skills/iphone-duo-reveal-wallpaper
```

For a single project, use `.agents/skills/iphone-duo-reveal-wallpaper` inside the project instead. See [OpenAI's skills guide](https://learn.chatgpt.com/docs/build-skills).

## How the reveal works

The [inner display](https://www.apple.com/iphone-duo/specs/) gives a **2670 × 1878 px** landscape canvas. The design puts the fold at **x = 1335**. Coordinates start at zero on the left.

| Region | What goes there |
| --- | --- |
| Right · x = 1335–2669 | A self-contained portrait. Place the subject near 75% of the full width. |
| Left · x = 0–1334 | The surprise. Keep its focal point near 20–25%. |
| Transition · 40–47% | Turn a familiar detail into part of the hidden scene. End before 48% so nothing gives it away at the fold. |

The outside screen is proportionally narrower than the right half. Check the crop on the device before setting it. The skill creates artwork, not a phone setting.

## Check a crop locally

With Bash and [ImageMagick 7](https://imagemagick.org/), run this from the repository root:

```sh
bash scripts/preview.sh assets/red-dragon.png previews
```

Substitute your own PNG and a **new** output directory. The script leaves your input alone and writes three PNGs:

- `right-half.png` — the exact right half, omitting the center column for odd widths.
- `outside-fit.png` — a centered approximation of the 1398:2034 outer display.
- `transition.png` — the 38–55% strip around the fold for a visual check.

The example is a 748 × 526 pixel grid. The script accepts proportional artwork within 1% of the target aspect ratio. It checks geometry; you decide whether the surprise stays hidden.

## License

This project is MIT licensed. See [LICENSE](LICENSE).
