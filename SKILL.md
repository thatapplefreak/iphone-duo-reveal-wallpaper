---
name: iphone-duo-reveal-wallpaper
description: Create, revise, or check iPhone Duo reveal wallpapers. Use for a foldable wallpaper whose right half is the outside screen and whose left half reveals a surprise when opened, including tabletop fantasy scenes, other themes, and precise edits to existing artwork.
license: MIT
---

# iPhone Duo Reveal Wallpaper

Make one continuous landscape picture with two readings. Compose the closed view first. When the phone opens like a book, keep that view on the right and reveal the hidden story to its left. Generate the finished art unless asked only for a prompt, plan, or review.

## Fix the frame before painting

Use width × height, measured from the upper left. [Apple display specifications](https://www.apple.com/iphone-duo/specs/) give the panel sizes; the right-half convention below is the composition for this series.

| View | Composition |
| --- | --- |
| Open | **2670 × 1878 px** landscape, 445:313 (≈1.422:1). Use the entire image. |
| Midpoint | **x = 1335**, 50% across, between columns 1334 and 1335 counting from zero. Never draw the fold. |
| Closed / outside | **Right 50%**, x = 1335–2669. Make this 1335 × 1878 crop a complete portrait. Center the main silhouette near 75% of the full width. Leave the upper part calm and dark for the clock. |
| Reveal | **Left 50%**, x = 0–1334. Keep every spoiler here. Center the surprise near 20–25%. |
| Transition | Let the ordinary scene extend left of the fold. Transform it around 40–47% (x ≈ 1068–1255); finish all reveal details before 48% (x ≈ 1282). Keep the last 2% before the fold ordinary. |

The physical outer panel is **1398 × 2034** in portrait. It is slightly narrower in proportion than half the open canvas. Check both the right half and a centered, aspect-fitted crop within it (about 1291 × 1878 at native size). Leave extra room at both edges for zoom or positioning. Treat these as design previews, not a promise of automatic iOS cropping.

## Plan the reveal

Use the [public wallpaper gallery](https://drive.google.com/drive/folders/1eycABSQovAxGmkyb0hQW9yI4-yTK3Q_s?usp=drive_link) as optional inspiration. If useful, look at one or two examples and notice how a detail in the closed view takes on a new meaning when opened. Follow the user's brief. Do not copy a composition or assume a fantasy theme, palette, or art style from the examples. If the gallery is unavailable, continue without it.

The bundled [outside view](assets/outside.png) and [open view](assets/red-dragon.png) illustrate one possible reveal offline. For revisions, use the full original the user specified, never a thumbnail or a generated substitute.

1. Pick one subject, one secret, and one object that connects them. Use the user's brief first. For “another like these,” choose a fresh subject; for a new direction, vary the premise as well as the palette. A dragon and a game table are examples, not requirements.
2. For example, a painted miniature on a desk might guard a tiny stone arch. Follow a river on the paper map into a lava cavern where the arch is life-sized and four adventurers face the living creature. Use this setup only when it fits the brief.
3. For other themes, tell a similarly connected story. For example, let an orrery's fine brass orbit become a planetary ring hiding a tiny expedition on the left. Keep the right interesting on its own. Make opening the phone change what the viewer understands.
4. Use image generation for the artwork. If no image tool is available, deliver a ready-to-use prompt and crop instructions and say that no image was rendered. Supply the selected image directly for edits. Adapt this brief, naming the two focal points, the bridge and the lighting:

> One borderless landscape wallpaper, 2670:1878. The RIGHT HALF alone shows [complete subject and setting], centered at three-quarters width, with breathing room above. Opening to the LEFT reveals [unexpected event]. [Physical detail] continues left across the middle, becoming [imagined detail] only between 40% and 47% of full width. Keep the entire surprise left of 48%. Unify perspective and light. No split, portal frame, hinge, phone, clock, lettering overlay, watermark, or UI. [Palette and style.]

## Preserve the craft

- Follow the requested style. If none is specified, default to detailed 16-bit pixel art with natural proportions. For pixel art, use one pixel size, intentional clusters, stepped contours, small bright glints, limited shade ramps and restrained dithering across figures, props, light and background. Avoid smooth painted inserts, blurry gradients, oversized cartoon heads, grid overlays and coarse mosaics.
- For a native pixel art export, use an **890 × 626** logical grid and enlarge exactly **3×** with nearest neighbor. For the example's pixel density, **748 × 526** at **4×** gives **2992 × 2104**, midpoint **1496**. Keep an approved source's dimensions on isolated edits. Use percentages at other sizes. Never squeeze the subject or shift the fold to fit. If the aspect ratio is wrong, recompose or extend scenery before export.
- Keep horns, limbs, wings, joints and tails connected. Inspect canonical references for named creatures and locations. Direct the head and visible pupils at the actual target. Preserve the miniature's independent pose. For multiple eyes or heads, check each sightline.
- When present, roll the same sheet in one continuous cylinder along the complete edge with a spiral at the near end. Use a real seven-die reference: d4, d6, d8, d10, percentile d10, d12, d20. Check valid distinct numbers, percentile tens, perspective and facet shapes. For a front-facing 20, center the apex above the triangular face; five triangles share that vertex. Preserve accepted details on later passes.

## Check and deliver

Run `bash "<skill-dir>/scripts/preview.sh" "<artwork>" "<new-preview-directory>"` with ImageMagick 7. The script creates inspection crops only. Without it, make the equivalent crops manually.

- Inspect **right-half.png** and **outside-fit.png** alone at phone size. Look for a complete subject, clear clock space, no revealing scenery or clipped focal details.
- Inspect **transition.png** and the full artwork. Check the 48% limit, continuity across the midpoint, gaze, anatomy, prop geometry and consistent pixels. If anything leaks, shift the transformation left and fill with ordinary scenery. Do not mask the problem with a seam.
- For a local fix, work from the last approved original, composite only the requested region and compare pixels outside it. Keep previews internal. Deliver one full-resolution PNG by default. Use a lowercase hyphenated subject name and `-v2`, `-v3`, etc. for versions.
- To put the finished PNG on the phone, see [Set it on iPhone Duo](README.md#set-it-on-iphone-duo).
