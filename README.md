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

## Set it on iPhone Duo

Start from the finished `<subject>.png`. Keep that full-resolution PNG. The [inner display](https://www.apple.com/iphone-duo/specs/) is 2670 × 1878 px in landscape; the [outer display](https://www.apple.com/iphone-duo/specs/) is 1398 × 2034 px. Apple’s wallpaper steps choose a photo from Photos, so the PNG needs to land in the Photos library.

### Get the PNG onto the phone

- **AirDrop.** Send the original PNG from a nearby Mac or iPhone. On a Mac, open the file, click Share, then AirDrop, or drag it onto the phone in Finder’s AirDrop window. [AirDrop](https://support.apple.com/guide/iphone/use-airdrop-to-send-items-to-nearby-devices-iphcd8b9f0af/ios) saves most items in the app they were sent from. Photos sent with AirDrop appear in Photos under Recently Saved. Some items land in Files instead.
- **iCloud Drive / Files.** Put the PNG in iCloud Drive on a Mac or at [iCloud.com](https://support.apple.com/guide/icloud/upload-and-download-files-mmad632d1df2/icloud). On the phone, open Files, tap Browse, then iCloud Drive. Leave the file as a PNG.
- **Photos.** Import the PNG into Photos on a Mac (`File > Import`, or drag the file into Photos). With [iCloud Photos](https://support.apple.com/en-us/108782) on, it syncs to the phone. iCloud stores PNG in its original format at full resolution. If Optimize Storage is on, the phone may keep a space-saving copy until the original downloads.

If the file is only in Files, save it into Photos before you set the wallpaper. When you share from Photos, open Options and choose Current to keep the original format. Most Compatible may convert to JPEG.

### Set Lock Screen and Home Screen

Apple’s current iPhone wallpaper docs cover Lock Screen and Home Screen. A separate wallpaper for the outer display versus the inner display is not documented.

1. In Settings, tap Wallpaper, then Add New Wallpaper, then Photos. Or touch and hold the Lock Screen to open the wallpaper gallery, then tap Add.
2. Pick the PNG. Leave the photo unzoomed and unmoved, then tap Add.
3. Tap Set as Wallpaper Pair so the same image is used on the Lock Screen and the Home Screen. If you tap Customize Home Screen, leave Blur off so the art stays sharp.

Fold iPhone Duo closed to use the outer display, then [unfold it](https://support.apple.com/guide/iphone/pose-iphone-duo-iphv3p93k1bm/ios) to use the inner display. This series is drawn so the closed view is the right half and opening reveals the left. How iOS fits one landscape PNG to those two displays is not documented. After you set it, check both poses.

### Tips

- Pinch-to-zoom and drag-to-reposition, while customizing a Lock Screen, can shift the fold. Leave the framing as Photos first shows it.
- Check the clock. The skill leaves the upper part of the closed view calm for the time. If the clock covers the subject, touch and hold the Lock Screen, tap Customize, and change the clock.
- If Depth Effect or a spatial 3D effect appears, turn it off. Skip the Spatial Scene tab when you add the wallpaper.
- If the wallpaper shifts when you tilt the phone, turn on Reduce Motion in Settings > Accessibility > Motion. That disables the parallax effect that moves wallpaper as you tilt. Current iPhone wallpaper docs do not list a Perspective Zoom switch.
- Leave Home Screen Blur off.
- If a case covers the left edge of the outer display, Settings > Display & Brightness > Shift Left Edge insets that edge.
- If iOS crops differently than the local preview, run [`scripts/preview.sh`](scripts/preview.sh) again and compare `right-half.png` and `outside-fit.png` with the phone. Real-device crop behavior is not yet verified.

## License

This project is MIT licensed. See [LICENSE](LICENSE).
