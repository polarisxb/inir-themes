# Hearth

**English** · [简体中文](README.zh-CN.md) · [Back to all themes](../../README.md)

A dark iRiS theme for [iNiR](https://github.com/snowarch/iNiR) that takes every colour from your wallpaper and lays a film light leak over it. Made with anime wallpapers in mind: the light, the aura and the glass all pick up the picture's own colours.

<table>
<tr>
<td width="50%"><img src="screenshots/desktop-dusk.jpg" alt="Desktop with a dusk wallpaper, orange accents"><br><sub>Dusk wallpaper: the accent turns orange</sub></td>
<td width="50%"><img src="screenshots/desktop-festival.jpg" alt="Desktop with a summer festival wallpaper, violet accents"><br><sub>Festival wallpaper: the same theme turns violet</sub></td>
</tr>
<tr>
<td width="50%"><img src="screenshots/control-center.jpg" alt="The Island opened into the Control Center"><br><sub>The Island opened into the Control Center</sub></td>
<td width="50%"><img src="screenshots/lock-screen.jpg" alt="Lock screen with a light accent clock and glass cards"><br><sub>Lock screen</sub></td>
</tr>
</table>

<sub>Screenshots are from <a href="prototype.html">prototype.html</a>, an HTML mock-up. The real iRiS draws the leak, the aura and the frame with its own shaders, so details differ.</sub>

## What it looks like

- **Colour from the wallpaper.** Accent, highlight and the surface tint all come from the wallpaper. Change the wallpaper and the whole desktop follows.
- **Film light leak.** Light falls in from the top-left corner and glows through the panels as a soft grain gradient, with a little prism split. The wallpaper itself is left alone, so video wallpapers play exactly as they are. Glass is off on purpose: the leak reads best on solid panels, as iRiS's own leak looks have it.
- **The Island.** Centred at the top and grown out of the screen frame like a notch, drawn by the [Lantern Design](../../designs/lantern/README.md) as a paper lantern: candlelight in the wallpaper's colours, bamboo ribs, the time in ink, a flicker under the pointer. Take the Design off and Hearth's own face shows instead, an aura of wallpaper colour round the Island. A tray island sits beside it.
- **Holographic frame.** A thin frame with rounded inner corners round the screen, its edge catching rainbow light like the back of a CD.
- **Widgets.** iRiS widgets on lightly frosted glass, light figures, 24 px corners.
- **Dock.** Floats at the bottom; icons grow as the pointer passes over them.
- **Lock screen.** A large, light clock in the accent colour, glass cards for the weather, the next event, the player and the sign-in.
- **Motion.** Glide morphing on a gentle curve, a little slower than iRiS's default.

## Install

From the root of the repository:

```bash
bash install.sh hearth
```

See the [main README](../../README.md#install) for cloning, updating and removing.

## What the theme sets, and what stays yours

An iRiS theme carries the look. Some things are your own settings, which a theme cannot change:

| Setting | How to set it |
|---|---|
| Lock screen layout | `install.sh` runs `inir iris lock iris` before applying the theme, which picks iRiS's own layout (clock and chips on top, player and sign-in below). Other layouts: `centered`, `corner`, `minimal`, `bill`. Run `inir iris theme apply:hearth` again after changing it, because each layout brings its own clock weight. `inir iris lock edit` opens the lock screen editor. |
| Which widgets are on the desktop, and where | Right-click the desktop and choose **Customize iRiS**, then add widgets from the shelf. The prototype puts the clock, agenda and weather on the left, and Now Playing (Vinyl style), Lyrics and a stack of To-do, Timers and System on the right. Make a stack with **Stack with** in one widget's options. |
| How much the Dock magnifies | **iRiS Settings › Dock**. The theme turns magnification on; the size stays yours (150 % by default). |
| The wallpaper | <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>T</kbd> opens the wallpaper picker. |

## Tune it

The easy way is `prototype.html`: move the sliders, then press **Copy** under `theme.json` and paste it over [`theme.json`](theme.json).

Or tune iRiS itself (right-click the desktop, **Customize iRiS**) and export what you see:

```bash
inir iris theme export
```

Paste the output into `theme.json`, keep `"id": "hearth"`, then run `bash install.sh hearth` again.

Keys you are most likely to change:

| What | Key | Values |
|---|---|---|
| Where colour comes from | `iris.appearance.accent` / `highlight` | `wallpaper`, or `custom` plus `theme.accentHue` / `theme.highlightHue` (0 to 359) |
| Surface effect | `iris.appearance.texture` | `leak`, `flat`, `streak`, `afterglow`, … |
| Leak shape | `iris.appearance.leak.shape` | `haze`, `lens`, `orbs`, `beam`, `burn` |
| Leak strength | `iris.appearance.leak.light` | 0 to 100 |
| Grain, prism split | `leak.grain`, `leak.prism` | 0 to 100 |
| Dust and bokeh | `iris.appearance.leak.dust` | 0 to 200 |
| How much the leak exposes the wallpaper | `iris.appearance.leak.wallpaper` | 0 to 100. Hearth uses 0, which leaves the wallpaper alone. For still pictures, 35 lays the light over the picture too; pair it with `leak.develop: true` for the Polaroid rise and `leak.dust` for motes and bokeh. Keep 0 for video wallpapers: above it, every video frame is captured and graded again. |
| How frosted the widget glass is | `iris.widgets.blur` | 0 to 100 (Hearth: 45) |
| Glass panels | `iris.appearance.glass.mode` | `off` or `wallpaper` |
| Island face | `iris.bar.design` | `aura`, `comet`, `tide`, `marquee`, `halo`, … |
| Aura colours | `iris.bar.faces.aura.colours` | `wallpaper`, `spectrum`, `sunset`, `accent`, … |
| Island layout | `iris.bar.layout` | `island`, `menubar`, `full`, `pods`, `left`, `right` |
| Island grows out of the frame | `iris.bar.notch` | `true` / `false` |
| Island beside the Island | `iris.bar.auxiliary` | `tray`, `tools`, `sound`, `mic`, `none` |
| Screen frame | `iris.surround.enable` / `style` | `true` / `false`; `holo` or `plain` |
| Holographic light and halo | `surround.holoLight` / `holoHalo` | 5 to 100 / 0 to 100 |
| Widget design, plate, colours | `iris.widgets.design` / `material` / `tint` | `iris`, `prism`, `instrument`, `readout`; `glass`, `tinted`, `clear`, `solid`; `wallpaper`, `system`, `spectrum`, `mono` |
| Dock grows out of the frame, magnifies | `iris.dock.notch` / `magnification` | `true` / `false` |
| Lock cards, clock colour, clock weight | `iris.lock.material` / `type.accent` / `type.clockWeight` | `glass`, `tint`, `none`; `accent`, `plain`, `highlight`; 100 to 900 |
| Corners | `iris.appearance.theme.shape` | 30 to 160 (%) |
| Morph style, open time | `iris.appearance.morph` / `theme.openTime` | `direct`, `liquid`, `glide`, `snap`, `elastic`; 40 to 250 (%) |

Settings the theme leaves out go back to iRiS's defaults when you apply it.

## Troubleshooting

**The desktop still looks like plain iRiS (default Island, heavily frosted widgets).** The theme probably was not applied. Run `inir iris theme list`: Hearth should say `(active)`. If it does not, run `bash install.sh hearth` again from an up-to-date clone (`git pull` first). Earlier versions of the script could apply the theme before iRiS had read the file, and iRiS only rereads its themes folder when the number of files in it changes, so an update could keep the old values. The script now waits for iRiS each time.

**The Island is not a lantern.** Hearth wears the Lantern Design, and iRiS lists Hearth only once Lantern is installed. Check **iRiS Settings › Style › Design**: it should say Lantern. If Lantern is missing there, run `bash install.sh hearth` again (it reinstalls the Design and restarts iNiR if it has to). If the Island goes blank, switch the Design to iRiS and send `inir logs --issues` in an issue.

**I want the aura, not the lantern.** Switch **iRiS Settings › Style › Design** to iRiS. Hearth's own face, the aura, comes back. Applying Hearth again puts the lantern back on.

**A video wallpaper looks wrong or stutters.** Keep `iris.appearance.leak.wallpaper` at 0 (Hearth's default). Colours for a video come from a still frame of it, so they follow the video's overall look rather than each moment.
