# iNiR Themes

[English](README.md) · **简体中文**

给 [iNiR](https://github.com/snowarch/iNiR) 做的主题合集。iNiR 是 [niri](https://github.com/YaLTeR/niri) 合成器的桌面外壳。每个主题都是一个设置文件加一个小安装脚本：克隆仓库，运行一条命令，主题就装好并应用了。

<p align="center">
  <img src="iris-themes/hearth/screenshots/desktop-dusk.jpg" alt="Hearth 在 iRiS 桌面上的样子：二次元黄昏壁纸，两侧玻璃小组件，顶部灵动岛，底部 Dock" width="100%">
</p>

## 主题列表

| 主题 | 适用 | 样子 |
|---|---|---|
| [**Hearth（炉火）**](iris-themes/hearth/README.zh-CN.md) | iRiS | 深色，颜色全部取自壁纸。面板上的柔和胶片漏光、纸灯笼样式的灵动岛（Lantern Design）、全息屏幕边框、轻磨砂玻璃小组件、慢而柔和的动效。为二次元壁纸设计，静态图和视频都适用。 |

## Design 列表

Design 比主题更深一层：它带着自己的 QML 代码，能画出主题碰不到的部分，比如灵动岛本身。

| Design | 画什么 |
|---|---|
| [**Lantern（灯笼）**](designs/lantern/README.zh-CN.md) | 把静止时的灵动岛画成一盏横放的纸灯笼：壁纸颜色的烛光、竹篾、墨色的时间。Hearth 会自动穿上它。 |

后面还会加更多。主题放在 `iris-themes/` 下（以后给 Material 和 Waffle 的颜色主题放在 `themes/` 下），Design 放在 `designs/` 下。

## 安装

需要先装好 niri 和 iNiR，并切换到主题对应的桌面形态（Hearth 用 iRiS，按 <kbd>Super</kbd>+<kbd>Shift</kbd>+<kbd>W</kbd> 切换）。

```bash
git clone https://github.com/polarisxb/inir-themes.git
cd inir-themes
bash install.sh          # 列出仓库里所有可装的东西
bash install.sh hearth   # 安装并应用 Hearth（会顺带装上并穿上 Lantern）
bash install.sh lantern  # 只装 Lantern 这个 Design
```

脚本会把主题复制到 `~/.config/inir/iris/themes/`，再用 `inir` 命令应用。如果 `PATH` 里没有 `inir`，文件照样会复制过去，到 **iRiS Settings › Style › Themes** 里手动选择即可。

> [!TIP]
> 应用 iRiS 主题时，主题里写到的外观设置会被替换，没写到的会回到 iRiS 默认值。想保留现在的样子，先存一份：`inir iris theme save:my-look`，它会出现在 Themes 列表里。

### 更新

```bash
cd inir-themes
git pull
bash install.sh hearth
```

### 卸载

先在 **iRiS Settings › Style › Themes** 里换成别的主题，再删掉文件：

```bash
rm ~/.config/inir/iris/themes/hearth.json
```

## 不安装也能预览

每个主题都带一个 `prototype.html`，是套上主题后桌面的交互原型。用任意浏览器打开（双击就行）：可以点灵动岛、Dock、小组件和锁屏，拖入自己的壁纸，用滑块调参数，再复制它生成的 `theme.json`。

原型是用 HTML 近似画出来的。真机上颜色由 iNiR 计算、特效由它自己的着色器绘制，细节会有差别。仓库里的截图都来自原型。

## 仓库结构

```
inir-themes/
├── install.sh              # bash install.sh <名字>
├── designs/
│   └── lantern/            # iRiS Design：plugin.json、design.json、island/Face.qml、parts/
├── iris-themes/
│   └── hearth/
│       ├── theme.json      # iNiR 读取的主题文件
│       ├── install.sh      # 安装这个主题时实际运行的脚本
│       ├── prototype.html  # 交互预览
│       ├── screenshots/
│       └── README.md
├── LICENSE
└── README.md
```

## 兼容性

Hearth 是对照 iNiR 3.1.1 和 iNiR Hub 里 2026 年 11 月 30 日的 iRiS 做的，`theme.json` 里每个键都按 iRiS 自己的"主题可写设置"清单校验过。iNiR 更新很快：如果以后某个设置改了名，iRiS 会忽略这个键、保留默认值，主题其余部分照常生效。欢迎提 issue 和 PR。

## 致谢

- [iNiR](https://github.com/snowarch/iNiR)（作者 snowarch）：这些主题所服务的桌面外壳。本仓库不包含 iNiR 的代码，只有使用 iNiR 设置名的设置文件。
- [niri](https://github.com/YaLTeR/niri)（作者 YaLTeR）：合成器。
- 原型用到了 [Geist](https://vercel.com/font)、[Archivo](https://fonts.google.com/specimen/Archivo) 和 [Material Symbols](https://fonts.google.com/icons) 字体，从 Google Fonts 加载。原型里的壁纸由页面自己绘制，歌名、歌词和示例文字都是为演示编的。

本项目与 iNiR、niri 官方无关。

## 许可证

[MIT](LICENSE) © 2026 polarisxb
