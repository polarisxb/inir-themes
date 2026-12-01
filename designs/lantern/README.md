# Lantern

**English** · [简体中文](README.zh-CN.md) · [Back to the repository](../../README.md)

An iRiS Design that draws one thing: the Island at rest, as a paper lantern lying on its side. Candlelight comes through the paper, warmed by your wallpaper's accent; bamboo ribs cross it and bow toward the ends; the time is written on the paper in ink. Under the pointer the flame comes up and flickers, then settles when you move away.

<p align="center">
  <img src="preview-island.jpg" alt="The Island as a paper lantern, over a dusk wallpaper (peach light) and a festival wallpaper (lilac light)" width="100%">
</p>

<sub>From <a href="../../iris-themes/hearth/prototype.html">Hearth's prototype</a>: the colour follows the wallpaper. The real Island is drawn by iRiS and the Design's QML, so it will differ in the details.</sub>

## What it changes, and what it leaves alone

- **Changes:** the Island at rest (the face showing the time), the Design's mark and its picture in **iRiS Settings › Style › Design**.
- **Leaves alone:** everything else. `design.json` sets no values, so your colours, materials, shapes, motion and every other setting stay as your theme has them. The Island's outline and its other moments (music, notifications, the open pages) are still iRiS's.

It is made for [Hearth](../../iris-themes/hearth/README.md), which wears it, but works with any iRiS look.

## Install

From the root of the repository:

```bash
bash install.sh lantern    # the Design on its own
bash install.sh hearth     # Hearth, which installs Lantern and wears it
```

The script copies the Design to `~/.local/share/inir/plugins/lantern/` and links it into the shell at `~/.config/quickshell/inir/modules/lantern`, the way the iNiR Hub installs plugins. If iRiS does not list it right away, `inir restart` makes it look again.

Then wear it in **iRiS Settings › Style › Design** (Hearth does this for you).

> [!NOTE]
> This is the first version, and it has only been run in the HTML prototype so far. If the Island goes blank or something looks wrong, switch the Design back to iRiS, run `inir logs --issues` and open an issue with what it prints.

### After an iNiR update

If an update rebuilds the shell folder and the Design disappears from **Style › Design**, run `bash install.sh lantern` again.

### Remove

Switch **iRiS Settings › Style › Design** back to iRiS, then:

```bash
rm ~/.config/quickshell/inir/modules/lantern
rm -r ~/.local/share/inir/plugins/lantern
```

## Files

| File | What it is |
|---|---|
| `plugin.json` | The plugin manifest iNiR reads: a Design for iRiS, providing `modules/lantern` |
| `design.json` | The Design's values; empty, so your own look stays |
| `island/Face.qml` | The Island at rest |
| `parts/Insignia.qml` | Its mark: a lantern on its cord |
| `parts/Preview.qml` | Its picture in Settings › Design |
| `hub.json` | The listing, in the iNiR Hub's format |
