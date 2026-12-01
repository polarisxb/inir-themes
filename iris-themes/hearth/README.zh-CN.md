# Hearth（炉火）

[English](README.md) · **简体中文** · [返回主题列表](../../README.zh-CN.md)

给 [iNiR](https://github.com/snowarch/iNiR) 的 iRiS 做的深色主题，颜色全部取自壁纸，再在上面盖一层胶片漏光。为二次元壁纸设计：光、灰尘和玻璃都会染上画面本身的颜色。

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
- **胶片漏光**：光从左上角照进来，透过面板显出颗粒渐变，带一点色散、灰尘和光斑。换壁纸时，新壁纸会像拍立得一样从一片乳白里慢慢显影。玻璃是故意关掉的：漏光在不透明面板上效果最好，iRiS 自带的漏光主题也是这样搭配的。
- **灵动岛**：居中，像刘海一样从屏幕边框里长出来，外面绕着一圈壁纸颜色的柔光，鼠标移上去会转一圈。旁边跟着一个托盘小岛。
- **全息边框**：屏幕四周一圈内圆角的窄边框，边缘泛着光盘背面那样的彩虹光。
- **小组件**：iRiS 设计，磨砂玻璃底板，细体数字，圆角 24 px。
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
| 漏光对壁纸的曝光 | `iris.appearance.leak.wallpaper` | 0–100（0 为不处理壁纸） |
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
