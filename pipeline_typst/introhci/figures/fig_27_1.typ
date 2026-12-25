// ============================================================
// 图 27.1 —— macOS Pages 窗口：展开 Insert 菜单并选中 Chart 子菜单
// 左侧白色文档画布，右侧 Format(Text) 检查器面板
// 原图：figures/fig_27_1.png（1526×1217 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1526
#let H = 1217
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")
#let lbl = rgb("#555555")
#let linec = rgb("#b8b8b8")
#let blue = rgb("#5b87c6")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Segoe UI Symbol", "Noto Sans SC"), lang: "en", size: 7.4pt)

// 下拉框/输入框
#let field(x0, y0, x1, y1, text-s, size: 7.3pt, spinner: false, spin-x: 0, fill: white) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 3 * u, fill: fill,
    stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.content(P(x0 + 10, (y0 + y1) / 2), anchor: "west", text(size: size, fill: ink)[#text-s])
  if spinner {
    let sx = spin-x
    draw.rect(P(sx, y0 + 2), P(x1 - 2, y1 - 2), radius: 2 * u, fill: rgb("#3b7fd4"), stroke: none)
    draw.line(P(sx + 8, y0 + 12), P(sx + 15, (y0 + y1) / 2), P(sx + 8, y1 - 11), stroke: (paint: white, thickness: 1.4pt))
    draw.line(P(sx + 15, y0 + 12), P(sx + 22, (y0 + y1) / 2), P(sx + 15, y1 - 11), stroke: (paint: white, thickness: 1.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 菜单栏 ============
  draw.rect(P(4, 6), P(1522, 48), fill: rgb("#dbe7f5"), stroke: none)
  // 苹果标志
  draw.circle(P(40, 26), radius: 9 * u, fill: rgb("#222222"))
  draw.line(P(40, 16), P(44, 12), stroke: (paint: rgb("#222222"), thickness: 2pt))
  draw.content(P(82, 29), anchor: "west", text(size: 7.5pt, weight: "bold")[Pages])
  let menus = (("File", 182), ("Edit", 245), ("Insert", 318), ("Format", 420),
    ("Arrange", 503), ("View", 600), ("Share", 680), ("Window", 770), ("Help", 860))
  for (name, xx) in menus {
    if name == "Insert" {
      draw.rect(P(288, 8), P(396, 46), fill: blue, stroke: none)
      draw.content(P(342, 28), anchor: "center", text(size: 7.5pt, fill: white)[#name])
    } else {
      draw.content(P(xx, 29), anchor: "west", text(size: 7.5pt)[#name])
    }
  }

  // ============ 窗口标题栏与工具栏 ============
  draw.rect(P(8, 48), P(1518, 116), fill: rgb("#dcdcdc"), stroke: none)
  draw.rect(P(8, 116), P(1518, 190), fill: rgb("#ededed"), stroke: none)
  draw.line(P(8, 190), P(1518, 190), stroke: (paint: linec, thickness: 1pt))
  draw.circle(P(30, 72), radius: 10 * u, fill: rgb("#e85a4a"))
  draw.circle(P(62, 72), radius: 10 * u, fill: rgb("#f0b23a"))
  draw.circle(P(94, 72), radius: 10 * u, fill: rgb("#4ac04a"))
  draw.content(P(760, 76), anchor: "center", text(size: 7.1pt)[Untitled ▾])

  // 工具栏按钮：View / Zoom / Add Page
  draw.rect(P(38, 120), P(120, 156), radius: 4 * u, fill: white, stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.rect(P(50, 128), P(78, 148), fill: none, stroke: (paint: rgb("#666666"), thickness: 1.2pt))
  draw.line(P(58, 138), P(70, 138), stroke: (paint: rgb("#666666"), thickness: 1.2pt))
  draw.line(P(86, 132), P(96, 138), P(106, 132), stroke: (paint: rgb("#666666"), thickness: 1.4pt))
  draw.content(P(70, 174), anchor: "center", text(size: 6.8pt)[View])
  draw.rect(P(132, 120), P(230, 156), radius: 4 * u, fill: white, stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.content(P(170, 138), anchor: "center", text(size: 7.4pt)[125% ▾])
  draw.content(P(178, 174), anchor: "center", text(size: 6.8pt)[Zoom])
  draw.rect(P(240, 120), P(308, 156), radius: 4 * u, fill: white, stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.line(P(268, 132), P(268, 146), stroke: (paint: rgb("#555555"), thickness: 1.8pt))
  draw.line(P(260, 139), P(276, 139), stroke: (paint: rgb("#555555"), thickness: 1.8pt))
  draw.content(P(274, 174), anchor: "center", text(size: 6.8pt)[Add Page])

  // 右侧工具按钮（部分被下拉菜单遮挡）
  draw.content(P(340, 174), anchor: "center", text(size: 6.8pt)[rt])
  draw.rect(P(640, 120), P(700, 156), radius: 4 * u, fill: white, stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.content(P(670, 138), anchor: "center", text(size: 10pt, weight: "bold")[T])
  draw.content(P(670, 174), anchor: "center", text(size: 6.8pt)[Text])
  draw.rect(P(712, 120), P(768, 156), radius: 4 * u, fill: white, stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.rect(P(728, 128), P(752, 148), fill: rgb("#5fb85f"), stroke: none)
  draw.content(P(740, 174), anchor: "center", text(size: 6.8pt)[Shape])
  draw.rect(P(780, 120), P(836, 156), radius: 4 * u, fill: white, stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.rect(P(796, 128), P(820, 148), fill: rgb("#7fb0e0"), stroke: none)
  draw.content(P(808, 174), anchor: "center", text(size: 6.8pt)[Media])
  draw.rect(P(850, 120), P(930, 156), radius: 4 * u, fill: white, stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.rect(P(878, 128), P(902, 148), fill: rgb("#e8e0a0"), stroke: none)
  draw.content(P(890, 174), anchor: "center", text(size: 6.8pt)[Comment])
  draw.rect(P(1090, 120), P(1180, 156), radius: 4 * u, fill: white, stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.circle(P(1115, 138), radius: 8 * u, fill: rgb("#888888"))
  draw.circle(P(1130, 144), radius: 8 * u, fill: rgb("#888888"))
  draw.content(P(1135, 174), anchor: "center", text(size: 6.8pt)[Collaborate])
  draw.rect(P(1320, 120), P(1400, 156), radius: 4 * u, fill: rgb("#666666"), stroke: none)
  draw.content(P(1360, 174), anchor: "center", text(size: 6.8pt)[Format])
  draw.rect(P(1410, 120), P(1500, 156), radius: 4 * u, fill: white, stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.content(P(1455, 174), anchor: "center", text(size: 6.8pt)[Document])

  // ============ 文档画布（左） ============
  draw.rect(P(8, 190), P(1112, 1210), fill: white, stroke: none)
  draw.rect(P(8, 190), P(1112, 1210), fill: none, stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.rect(P(115, 238), P(120, 270), fill: ink, stroke: none) // 文本光标

  // ============ 右侧 Format 面板 ============
  draw.rect(P(1112, 190), P(1518, 1210), fill: rgb("#ececec"), stroke: (paint: rgb("#b8b8b8"), thickness: 1pt))
  draw.content(P(1330, 166), anchor: "center", text(size: 6.8pt, fill: lbl)[Text])
  draw.line(P(1112, 244), P(1518, 244), stroke: (paint: linec, thickness: 0.8pt))
  draw.content(P(1150, 232), anchor: "west", text(size: 7.3pt)[Body])
  draw.content(P(1486, 228), anchor: "center", text(size: 6.8pt)[▾])
  draw.line(P(1112, 272), P(1518, 272), stroke: (paint: linec, thickness: 0.8pt))

  // 分段选项卡 Style / Layout / More
  draw.rect(P(1150, 300), P(1465, 344), radius: 4 * u, fill: white, stroke: (paint: rgb("#b0b0b0"), thickness: 1pt))
  draw.rect(P(1152, 302), P(1256, 342), radius: 3 * u, fill: rgb("#666666"), stroke: none)
  draw.content(P(1204, 322), anchor: "center", text(size: 7.4pt, fill: white)[Style])
  draw.content(P(1318, 322), anchor: "center", text(size: 7.4pt)[Layout])
  draw.content(P(1410, 322), anchor: "center", text(size: 7.4pt)[More])

  // Font 区
  draw.content(P(1140, 385), anchor: "west", text(size: 7.4pt, weight: "bold")[Font])
  field(1140, 400, 1466, 440, [Helvetica Neue], spinner: true, spin-x: 1466)
  field(1140, 452, 1370, 490, [Regular], spinner: true, spin-x: 1370)
  field(1420, 452, 1490, 490, [11 pt], spinner: true, spin-x: 1470)
  // B I U S 按钮
  for (i, ch) in ([B], [I], [U], [S]).enumerate() {
    draw.rect(P(1140 + i * 62, 500), P(1198 + i * 62, 538), radius: 3 * u, fill: white,
      stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
    draw.content(P(1169 + i * 62, 519), anchor: "center",
      text(size: 7.5pt, weight: if i == 0 or i == 3 { "bold" } else { "regular" },
        style: if i == 1 { "italic" } else { "normal" })[#ch])
  }
  draw.rect(P(1400, 500), P(1480, 538), radius: 3 * u, fill: white, stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.content(P(1440, 519), anchor: "center", text(size: 6.8pt)[⚙ ▾])

  draw.content(P(1140, 566), anchor: "west", text(size: 7.0pt)[Character Styles])
  field(1320, 548, 1500, 584, [None], size: 7.1pt)
  draw.line(P(1140, 598), P(1500, 598), stroke: (paint: linec, thickness: 0.8pt))

  // Text Colour 行
  draw.content(P(1140, 622), anchor: "west", text(size: 7.4pt)[Text Colour])
  draw.content(P(1250, 620), anchor: "center", text(size: 6pt)[▴̌])
  draw.rect(P(1390, 600), P(1446, 634), fill: ink, stroke: (paint: rgb("#888888"), thickness: 1pt))
  draw.circle(P(1462, 617), radius: 14 * u, fill: rgb("#e85aa0"), stroke: (paint: rgb("#888888"), thickness: 1.2pt))
  draw.circle(P(1462, 617), radius: 6 * u, fill: rgb("#f2d64a"), stroke: none)
  draw.line(P(1140, 650), P(1500, 650), stroke: (paint: linec, thickness: 0.8pt))

  // 对齐按钮
  draw.rect(P(1138, 664), P(1498, 704), radius: 3 * u, fill: white, stroke: (paint: rgb("#b0b0b0"), thickness: 1pt))
  draw.rect(P(1140, 666), P(1226, 702), radius: 2 * u, fill: rgb("#4a86d8"), stroke: none)
  for i in range(4) {
    let cx0 = 1140 + i * 89
    for k in range(3) {
      let lw = if i == 0 { 34 - k * 8 } else { 34 - k * 6 }
      let lx = cx0 + (if i == 0 { 14 } else if i == 1 { 18 } else if i == 2 { 18 } else { 14 })
      draw.line(P(lx, 676 + k * 8), P(lx + lw, 676 + k * 8),
        stroke: (paint: if i == 0 { white } else { rgb("#555555") }, thickness: 1.4pt))
    }
  }
  // 缩进按钮
  draw.rect(P(1138, 712), P(1498, 744), radius: 3 * u, fill: white, stroke: (paint: rgb("#b0b0b0"), thickness: 1pt))
  draw.line(P(1140, 728), P(1228, 728), stroke: (paint: rgb("#b0b0b0"), thickness: 1pt))
  draw.line(P(1408, 728), P(1496, 728), stroke: (paint: rgb("#b0b0b0"), thickness: 1pt))
  // 左缩进图标：三条横线 + 左箭头
  for k in range(3) {
    draw.line(P(1222, 719 + k * 8), P(1250, 719 + k * 8), stroke: (paint: rgb("#777777"), thickness: 1.4pt))
  }
  draw.line(P(1230, 728), P(1214, 728), stroke: (paint: rgb("#777777"), thickness: 1.4pt))
  // 右缩进图标
  for k in range(3) {
    draw.line(P(1394, 719 + k * 8), P(1422, 719 + k * 8), stroke: (paint: rgb("#777777"), thickness: 1.4pt))
  }
  draw.line(P(1400, 728), P(1416, 728), stroke: (paint: rgb("#777777"), thickness: 1.4pt))
  draw.line(P(1140, 758), P(1500, 758), stroke: (paint: linec, thickness: 0.8pt))

  // Spacing 行
  draw.content(P(1138, 780), anchor: "west", text(size: 6.8pt)[▸])
  draw.content(P(1156, 780), anchor: "west", text(size: 7.4pt)[Spacing])
  field(1300, 764, 1500, 800, [1.0 - Single], spinner: true, spin-x: 1466)
  draw.line(P(1140, 818), P(1500, 818), stroke: (paint: linec, thickness: 0.8pt))

  // Bullets & Lists 区
  draw.content(P(1138, 850), anchor: "west", text(size: 6.8pt)[▾])
  draw.content(P(1156, 850), anchor: "west", text(size: 7.0pt)[Bullets & Lists])
  field(1320, 834, 1500, 870, [None], size: 7.1pt)
  field(1136, 894, 1462, 930, [No Bullets], spinner: true, spin-x: 1446)
  draw.line(P(1140, 950), P(1500, 950), stroke: (paint: linec, thickness: 0.8pt))

  // Indent 行
  draw.content(P(1160, 972), anchor: "west", text(size: 7.3pt)[Indent:])
  field(1250, 942, 1362, 978, [0 cm], spinner: true, spin-x: 1340)
  field(1420, 942, 1495, 978, [0 cm], spinner: true, spin-x: 1476)
  draw.content(P(1305, 1000), anchor: "center", text(size: 6.6pt)[Bullet])
  draw.content(P(1456, 1000), anchor: "center", text(size: 6.6pt)[Text])
  draw.line(P(1140, 1018), P(1500, 1018), stroke: (paint: linec, thickness: 0.8pt))

  // Drop Cap 行
  draw.rect(P(1138, 1032), P(1162, 1056), radius: 3 * u, fill: white, stroke: (paint: rgb("#b0b0b0"), thickness: 1pt))
  draw.content(P(1172, 1044), anchor: "west", text(size: 7.4pt)[Drop Cap])
  draw.rect(P(1400, 1012), P(1480, 1072), radius: 3 * u, fill: white, stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.content(P(1430, 1038), anchor: "center", text(size: 11pt, weight: "bold")[A])
  for k in range(3) {
    draw.line(P(1426, 1048 + k * 5), P(1448, 1048 + k * 5), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
  }

  // ============ Insert 下拉菜单 ============
  draw.rect(P(298, 48), P(612, 862), fill: rgb("#8a8a8a"), stroke: none) // 阴影
  draw.rect(P(290, 48), P(602, 856), fill: rgb("#f8f8f8"), stroke: (paint: rgb("#b8b8b8"), thickness: 1pt))
  let rows = (
    ("Section", 76, "", false, false),
    ("Page Break", 112, "⌘↩", false, false),
    ("Line Break", 146, "", false, false),
    ("Section Break", 180, "", false, false),
    ("Column Break", 212, "", false, false),
    ("Page Number", 242, "", false, false),
    ("Page Count", 276, "", false, false),
    ("Date & Time", 302, "", false, false),
    ("Table of Contents", 336, "", false, true),
    ("Footnote", 366, "", false, false),
    ("Table", 404, "", false, true),
    ("Chart", 432, "", false, true),
    ("Text Box", 460, "", false, false),
    ("Shape", 490, "", false, true),
    ("Line", 518, "", false, true),
    ("Highlight", 546, "⇧⌘H", true, false),
    ("Comment", 575, "⇧⌘K", true, false),
    ("Bookmark", 603, "⌥⌘B", false, false),
    ("Image Gallery", 632, "", false, false),
    ("Web Video...", 660, "", false, false),
    ("Insert from iPhone", 690, "", false, true),
    ("Record Audio", 718, "", false, false),
    ("Formula", 752, "", false, true),
    ("Equation...", 780, "⌥⌘E", false, false),
    ("EndNote Citation", 808, "⌥⇧⌘E", true, false),
    ("Choose...", 840, "⇧⌘V", false, false),
  )
  for (name, yy, sc, dim, arrow) in rows {
    let col = if dim { rgb("#b4b4b4") } else { ink }
    if name == "Chart" {
      draw.rect(P(290, yy - 17), P(600, yy + 17), fill: blue, stroke: none)
      draw.content(P(322, yy), anchor: "west", text(size: 7.4pt, fill: white)[#name])
      draw.line(P(560, yy), P(578, yy), stroke: (paint: white, thickness: 1.4pt), mark: (end: "stealth", size: 2.6pt))
    } else {
      draw.content(P(322, yy), anchor: "west", text(size: 7.4pt, fill: col)[#name])
      if sc != "" {
        draw.content(P(576, yy), anchor: "east", text(size: 6.8pt, fill: col)[#sc])
      }
      if arrow {
        draw.line(P(560, yy), P(578, yy), stroke: (paint: col, thickness: 1.4pt), mark: (end: "stealth", size: 2.6pt))
      }
    }
  }
  // 分隔线
  for yy in (94, 228, 320, 386, 732, 824) {
    draw.line(P(300, yy), P(592, yy), stroke: (paint: rgb("#d0d0d0"), thickness: 1pt))
  }

  // ============ Chart 子菜单 ============
  draw.rect(P(620, 400), P(1000, 1204), fill: rgb("#8a8a8a"), stroke: none) // 阴影
  draw.rect(P(612, 396), P(992, 1196), fill: rgb("#f8f8f8"), stroke: (paint: rgb("#b8b8b8"), thickness: 1pt))
  let chart-items = (
    ("2D Column", 432), ("2D Stacked Column", 464), ("2D Bar", 496), ("2D Stacked Bar", 528),
    ("2D Line", 560), ("2D Area", 592), ("2D Stacked Area", 624), ("2D Pie", 656),
    ("2D Doughnut", 688), ("2D Scatter", 720), ("2D Bubble", 752), ("2D Mixed", 784),
    ("2D 2-Axis", 816),
    ("3D Column", 848), ("3D Stacked Column", 878), ("3D Bar", 908), ("3D Stacked Bar", 938),
    ("3D Line", 968), ("3D Area", 998), ("3D Stacked Area", 1028), ("3D Pie", 1058),
    ("Interactive Column", 1100), ("Interactive Bar", 1130),
    ("Interactive Scatter", 1160), ("Interactive Bubble", 1190),
  )
  // 子菜单高度略高，最后一项 y 1208 在页面内
  for (name, yy) in chart-items {
    draw.content(P(646, yy), anchor: "west", text(size: 7.4pt, fill: ink)[#name])
  }
  for yy in (822, 1082) {
    draw.line(P(622, yy), P(982, yy), stroke: (paint: rgb("#d0d0d0"), thickness: 1pt))
  }
}, length: 1cm)
