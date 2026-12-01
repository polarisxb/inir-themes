# Lantern（灯笼）

[English](README.md) · **简体中文** · [返回仓库首页](../../README.zh-CN.md)

一个 iRiS Design，只画一样东西：静止时的灵动岛，画成一盏横放的纸灯笼。烛光从纸后透出来，被壁纸的强调色染暖；竹篾横过纸面，越往两端越弯；时间用墨色写在纸上。鼠标移上去，火苗会亮起来、摇曳几下，移开后慢慢平稳。

<p align="center">
  <img src="preview-island.jpg" alt="灯笼样式的灵动岛：黄昏壁纸下是桃色的光，夏夜祭典壁纸下是淡紫的光" width="100%">
</p>

<sub>来自 <a href="../../iris-themes/hearth/prototype.html">Hearth 的原型</a>，颜色跟着壁纸走。真机上的灵动岛由 iRiS 和这个 Design 的 QML 绘制，细节会有差别。</sub>

## 改了什么，没改什么

- **改了**：静止时的灵动岛（显示时间的那张"脸"），Design 的小标志，以及它在 **iRiS Settings › Style › Design** 里的预览图。
- **没改**：其他一切。`design.json` 一个值都没设，所以颜色、材质、形状、动效和其他设置都保持你的主题原样。灵动岛的外轮廓，以及它在放音乐、来通知、展开页面时的样子，仍然归 iRiS 管。

它是为 [Hearth](../../iris-themes/hearth/README.zh-CN.md) 做的（Hearth 会自动穿上它），但也能搭配任何 iRiS 外观。

## 安装

在仓库根目录运行：

```bash
bash install.sh lantern    # 只装这个 Design
bash install.sh hearth     # 装 Hearth，会顺带装上 Lantern 并穿上
```

脚本会把 Design 复制到 `~/.local/share/inir/plugins/lantern/`，再链接到 `~/.config/quickshell/inir/modules/lantern`，跟 iNiR Hub 安装插件的方式一样。如果 iRiS 没有马上认出它，运行 `inir restart` 让它重新加载。

然后在 **iRiS Settings › Style › Design** 里穿上它（装 Hearth 时会自动穿上）。

> [!NOTE]
> 这是第一版，目前只在 HTML 原型里跑过。如果灵动岛变成空白或显示不对，先把 Design 换回 iRiS，再运行 `inir logs --issues`，把输出贴到 issue 里。

### iNiR 更新之后

如果某次更新重建了 shell 文件夹，**Style › Design** 里找不到 Lantern 了，重新运行一次 `bash install.sh lantern` 即可。

### 卸载

先在 **iRiS Settings › Style › Design** 里换回 iRiS，然后：

```bash
rm ~/.config/quickshell/inir/modules/lantern
rm -r ~/.local/share/inir/plugins/lantern
```

## 文件说明

| 文件 | 作用 |
|---|---|
| `plugin.json` | iNiR 读取的插件清单：一个给 iRiS 用的 Design，提供 `modules/lantern` |
| `design.json` | Design 的设置值；是空的，所以保留你自己的外观 |
| `island/Face.qml` | 静止时的灵动岛 |
| `parts/Insignia.qml` | 小标志：一盏挂在绳上的灯笼 |
| `parts/Preview.qml` | 设置页 Design 列表里的预览图 |
| `hub.json` | 按 iNiR Hub 格式写的插件介绍 |
