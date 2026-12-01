# iNiR Themes

**English** · [简体中文](README.zh-CN.md)

Themes for [iNiR](https://github.com/snowarch/iNiR), the desktop shell for the [niri](https://github.com/YaLTeR/niri) compositor. Each theme is a plain settings file plus a small install script: clone the repository, run one command, and the theme is applied.

<p align="center">
  <img src="iris-themes/hearth/screenshots/desktop-dusk.jpg" alt="Hearth on the iRiS desktop: an anime dusk wallpaper, glass widgets on both sides, the Island at the top and the Dock at the bottom" width="100%">
</p>

## Themes

| Theme | For | What it looks like |
|---|---|---|
| [**Hearth**](iris-themes/hearth/README.md) | iRiS | Dark, every colour taken from the wallpaper. A soft film light leak on the panels, the Island as a paper lantern (the Lantern Design), a holographic screen frame, lightly frosted glass widgets and slow, gentle motion. Made for anime wallpapers, still or video. |

## Designs

A Design is one step deeper than a theme: it brings its own QML and can draw parts of iRiS a theme cannot reach, such as the Island itself.

| Design | What it draws |
|---|---|
| [**Lantern**](designs/lantern/README.md) | The Island at rest as a paper lantern lying on its side: candlelight in the wallpaper's colours, bamboo ribs, the time in ink. Hearth wears it. |

More are on the way. Themes live under `iris-themes/` (and later `themes/` for Material and Waffle colour themes), Designs under `designs/`.

## Install

You need niri and iNiR already installed, with the theme's family active (for Hearth: iRiS, switch with <kbd>Super</kbd>+<kbd>Shift</kbd>+<kbd>W</kbd>).

```bash
git clone https://github.com/polarisxb/inir-themes.git
cd inir-themes
bash install.sh          # lists what is here
bash install.sh hearth   # installs and applies Hearth, with the Lantern Design it wears
bash install.sh lantern  # installs only the Lantern Design
```

The script copies the theme into `~/.config/inir/iris/themes/` and applies it with the `inir` command. Without `inir` on your `PATH` it still copies the file; pick the theme in **iRiS Settings › Style › Themes**.

> [!TIP]
> Applying an iRiS theme replaces every iRiS look setting the theme covers, and resets the ones it leaves out to iRiS's defaults. To keep the look you have now, save it first: `inir iris theme save:my-look`. It shows up under Themes next to the others.

### Update

```bash
cd inir-themes
git pull
bash install.sh hearth
```

### Remove

Pick another theme in **iRiS Settings › Style › Themes**, then delete the file:

```bash
rm ~/.config/inir/iris/themes/hearth.json
```

## Preview without installing

Every theme comes with `prototype.html`, an interactive mock-up of the desktop wearing it. Open it in any browser (double-click is enough): click the Island, the Dock, the widgets and the lock screen, drop in your own wallpaper, tune the theme with the sliders and copy the `theme.json` it builds.

The prototype is an approximation drawn in HTML. iNiR computes the colours and draws the effects with its own shaders, so the real desktop will differ in the details. The screenshots in this repository are taken from the prototype.

## Repository layout

```
inir-themes/
├── install.sh              # bash install.sh <name>
├── designs/
│   └── lantern/            # an iRiS Design: plugin.json, design.json, island/Face.qml, parts/
├── iris-themes/
│   └── hearth/
│       ├── theme.json      # the theme iNiR reads
│       ├── install.sh      # what install.sh runs for this theme
│       ├── prototype.html  # interactive preview
│       ├── screenshots/
│       └── README.md
├── LICENSE
└── README.md
```

## Compatibility

Hearth was built against iNiR 3.1.1 and the iRiS family from the iNiR hub as of 30 November 2026, and every key in `theme.json` is checked against iRiS's own list of settings a theme may carry. iNiR moves quickly: if a later release renames a setting, iRiS ignores that key and keeps its default, and the rest of the theme still applies. Issues and pull requests are welcome.

## Credits

- [iNiR](https://github.com/snowarch/iNiR) by snowarch, the shell these themes are for. This repository has no iNiR code in it, only settings files that use iNiR's setting names.
- [niri](https://github.com/YaLTeR/niri) by YaLTeR, the compositor.
- The prototype uses [Geist](https://vercel.com/font), [Archivo](https://fonts.google.com/specimen/Archivo) and [Material Symbols](https://fonts.google.com/icons), loaded from Google Fonts. Its wallpapers are drawn by the page itself, and the song, lyrics and sample text in it are made up for the demo.

This project is not affiliated with iNiR or niri.

## License

[MIT](LICENSE) © 2026 polarisxb
