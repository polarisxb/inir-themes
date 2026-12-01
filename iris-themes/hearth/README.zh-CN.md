# Hearth（炉火）

[English](README.md) · **简体中文** · [返回主题列表](../../README.zh-CN.md)

给 [iNiR](https://github.com/snowarch/iNiR) 的 iRiS 做的深色主题，颜色全部取自壁纸，再在上面盖一层胶片漏光。为二次元壁纸设计：光、光环和玻璃都会染上画面本身的颜色。

<table>
<tr>
<td width="50%"><img src="screenshots/desktop-dusk.jpg" alt="黄昏壁纸下的桌面，强调色是橙色"><br><sub>黄昏壁纸：强调色变成橙色</sub></td>
<td width="50%"><img src="screenshots/desktop-festival.jpg" alt="夏日祭壁纸下的桌面，强调色是紫色"><br><sub>夏夜祭典壁纸：同一套主题变成紫色</sub></td>
</tr>
<tr>
<td width="50%"><img src="screenshots/control-center.jpg" alt="灵动岛展开成控制中心"><br><sub>灵动岛展开成控制中心</sub></td>
<td width="50%"><img src="screenshots/lock-screen.jpg" alt="锁屏：强调色细体时钟和玻璃卡片"><br><sub>锁屏</sub></td>
</tr>
</table>

<sub>截图来自 <a href="prototype.html">prototype.html</a>（HTML 原型）。真机上的漏光、光环和边框由 iRiS 自己的着色器绘制，细节会有差别。</sub>

## 长什么样

- **颜色取自壁纸**：强调色、高亮色和表面底色都从壁纸里取，换壁纸整个桌面跟着变。
- **胶片漏光**：光从左上角照进来，透过面板显出柔和的颗粒渐变，带一点色散。壁纸本身不做处理，所以视频壁纸会原样播放。玻璃是故意关掉的：漏光在不透明面板上效果最好，iRiS 自带的漏光主题也是这样搭配的。
- **灵动岛**：居中，像刘海一样从屏幕边框里长出来，由 [Lantern Design](../../designs/lantern/README.zh-CN.md) 画成一盏纸灯笼：壁纸颜色的烛光、竹篾、墨色的时间，鼠标移上去火苗会摇曳。把 Design 换回 iRiS，就会显示 Hearth 自己的表盘：一圈壁纸颜色的光环。旁边跟着一个托盘小岛。
- **全息边框**：屏幕四周一圈内圆角的窄边框，边缘泛着光盘背面那样的彩虹光。
- **小组件**：iRiS 设计，轻磨砂玻璃底板，细体数字，圆角 24 px。
- **Dock**：悬浮在底部，鼠标划过时图标依次放大。
- **锁屏**：大号细体时钟用强调色，天气、日程、播放器和登录都放在玻璃卡片上。
- **动效**：滑行式变形，曲线柔和，比 iRiS 默认慢一点。

## 安装

在仓库根目录运行：

```bash
bash install.sh hearth
```

克隆、更新和卸载见[主 README](../../README.zh-CN.md#安装)。

## 主题管什么，什么归你自己

iRiS 主题只负责外观。下面这些属于你自己的设置，主题改不了：

| 设置 | 怎么改 |
|---|---|
| 锁屏布局 | `install.sh` 会在应用主题之前运行 `inir iris lock iris`，套上 iRiS 自带布局（上面时钟和小芯片，下面播放器和登录）。其他布局：`centered`、`corner`、`minimal`、`bill`。换完布局要再运行一次 `inir iris theme apply:hearth`，因为每个布局都自带时钟粗细。`inir iris lock edit` 打开锁屏编辑器。 |
| 桌面上放哪些小组件、放在哪 | 右键桌面选 **Customize iRiS**，从组件架添加。原型里左边放时钟、日程、天气，右边放正在播放（Vinyl 黑胶样式）、歌词，以及待办、计时器、系统叠成的一组。在某个组件的选项里用 **Stack with** 把其他组件叠上去。 |
| Dock 放大多少 | **iRiS Settings › Dock**。主题只打开放大效果，倍数归你（默认 150%）。 |
| 壁纸本身 | <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>T</kbd> 打开壁纸选择器。 |

## 自己微调

最省事的是用 `prototype.html`：拖滑块调好后，点 `theme.json` 下面的 **复制**，覆盖 [`theme.json`](theme.json)。

也可以直接在 iRiS 里调（右键桌面选 **Customize iRiS**），再导出当前样子：

```bash
inir iris theme export
```

把输出贴进 `theme.json`，保持 `"id": "hearth"`，然后重新运行 `bash install.sh hearth`。

常改的键：

| 改什么 | 键 | 取值 |
|---|---|---|
| 颜色来源 | `iris.appearance.accent` / `highlight` | `wallpaper`，或 `custom` 加上 `theme.accentHue` / `theme.highlightHue`（0–359） |
| 表面特效 | `iris.appearance.texture` | `leak`、`flat`、`streak`、`afterglow` 等 |
| 漏光形状 | `iris.appearance.leak.shape` | `haze`、`lens`、`orbs`、`beam`、`burn` |
| 漏光强度 | `iris.appearance.leak.light` | 0–100 |
| 颗粒、色散 | `leak.grain`、`leak.prism` | 0–100 |
| 灰尘与光斑 | `iris.appearance.leak.dust` | 0–200 |
| 漏光对壁纸的曝光 | `iris.appearance.leak.wallpaper` | 0–100。Hearth 用 0，即不碰壁纸。静态图片可以设 35，让光也照在画面上；再配上 `leak.develop: true`（拍立得显影）和 `leak.dust`（灰尘与光斑）。视频壁纸请保持 0：大于 0 时，视频的每一帧都要被截下来重新调色。 |
| 小组件玻璃的磨砂程度 | `iris.widgets.blur` | 0–100（Hearth：45） |
| 玻璃面板 | `iris.appearance.glass.mode` | `off` 或 `wallpaper` |
| 灵动岛表盘 | `iris.bar.design` | `aura`、`comet`、`tide`、`marquee`、`halo` 等 |
| 光环颜色 | `iris.bar.faces.aura.colours` | `wallpaper`、`spectrum`、`sunset`、`accent` 等 |
| 灵动岛布局 | `iris.bar.layout` | `island`、`menubar`、`full`、`pods`、`left`、`right` |
| 灵动岛融进边框 | `iris.bar.notch` | `true` / `false` |
| 辅助小岛 | `iris.bar.auxiliary` | `tray`、`tools`、`sound`、`mic`、`none` |
| 屏幕边框 | `iris.surround.enable` / `style` | `true` / `false`；`holo` 或 `plain` |
| 全息光边亮度、光晕 | `surround.holoLight` / `holoHalo` | 5–100 / 0–100 |
| 小组件设计、底板、配色 | `iris.widgets.design` / `material` / `tint` | `iris`、`prism`、`instrument`、`readout`；`glass`、`tinted`、`clear`、`solid`；`wallpaper`、`system`、`spectrum`、`mono` |
| Dock 融进边框、悬停放大 | `iris.dock.notch` / `magnification` | `true` / `false` |
| 锁屏卡片、时钟颜色、时钟粗细 | `iris.lock.material` / `type.accent` / `type.clockWeight` | `glass`、`tint`、`none`；`accent`、`plain`、`highlight`；100–900 |
| 圆角 | `iris.appearance.theme.shape` | 30–160（%） |
| 变形风格、展开时长 | `iris.appearance.morph` / `theme.openTime` | `direct`、`liquid`、`glide`、`snap`、`elastic`；40–250（%） |

主题里没写到的设置，应用主题时会回到 iRiS 默认值。

## 排查问题

**桌面看起来还是原版 iRiS（默认灵动岛、磨砂很重的小组件）**：多半是主题没应用上。运行 `inir iris theme list`，Hearth 后面应该标着 `(active)`。如果没有，先 `git pull` 更新仓库，再运行一次 `bash install.sh hearth`。旧版脚本可能在 iRiS 读到文件之前就去应用；而且 iRiS 只在主题文件夹里的文件数量变化时才重新读取，所以更新后可能还在用旧值。现在的脚本每次都会等 iRiS 读完再应用。

**灵动岛不是灯笼**：Hearth 会穿上 Lantern Design，而且只有装好 Lantern 后 iRiS 才会列出 Hearth。看一下 **iRiS Settings › Style › Design**，应该显示 Lantern。如果那里没有 Lantern，重新运行 `bash install.sh hearth`（它会重装 Design，必要时重启 iNiR）。如果灵动岛变成空白，把 Design 换回 iRiS，再把 `inir logs --issues` 的输出贴到 issue 里。

**我想要光环，不要灯笼**：把 **iRiS Settings › Style › Design** 换回 iRiS，Hearth 自己的光环表盘就回来了。再应用一次 Hearth 会重新穿上灯笼。

**视频壁纸显示不对或卡顿**：保持 `iris.appearance.leak.wallpaper` 为 0（Hearth 默认值）。视频的配色取自它的一张静帧，所以跟随的是视频的整体色调，不会随每一帧变化。
