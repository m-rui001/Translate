// ============================================================
// 练习题图（p304 第 1 题）—— 空间分割/地图布局的四个状态 (a)–(d)
// 每幅：左侧和中部被不同颜色与大小的矩形块（字母标注）占据，右缘为一列小方块，
// 图中有带点的拖拽轨迹与箭头指针（(a) 为点状轨迹，(b)(c)(d) 为竖直点状轨迹与箭头）。
// 色块位置与字母按原图逐一近似还原。
// 原图：figures/fig_ex_p304_1.png（1427×1187 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1427
#let H = 1187
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let teal = rgb("#2bb8c4")
#let lblue = rgb("#8fd3ea")
#let pink = rgb("#f3bccd")
#let green = rgb("#8fd08a")
#let gray = rgb("#c8c8c8")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 18pt)

// 带字母的矩形块
#let block(x0, y0, x1, y1, fill: none, label: none, lx: none, ly: none, lsize: 18pt) = {
  if fill != none {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: none)
  }
  if label != none {
    draw.content(P(if lx == none { (x0 + x1) / 2 } else { lx }, if ly == none { (y0 + y1) / 2 } else { ly }),
      anchor: "center", text(size: lsize, fill: ink, label))
  }
}
// 细线矩形（右缘小方块）
#let tile(x0, y0, x1, y1, ch, fill: none, fsize: 17pt) = {
  if fill != none { draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: none) }
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: rgb("#555555"), thickness: 0.7pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: fsize, fill: ink, ch))
}
// 空心鼠标指针
#let cursor2(cx, cy, sc: 1) = {
  let pts = ((0, 0), (0, 30), (8, 23), (14, 36), (20, 33), (14, 21), (24, 20))
  draw.line(..pts.map(((x, y)) => P(cx + x * sc, cy + y * sc)),
    fill: white, stroke: (paint: ink, thickness: 1.0pt), close: true)
}
// 黑色实心指针
#let solid-cursor(cx, cy, ang: 0deg) = {
  let pts = ((0, 0), (0, 28), (7, 21), (13, 34), (19, 31), (13, 19), (22, 18))
  draw.line(..pts.map(((x, y)) => P(cx + x * calc.cos(ang) - y * calc.sin(ang),
    cy + x * calc.sin(ang) + y * calc.cos(ang))), fill: ink, stroke: none, close: true)
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== (a) 左上 =====================
  draw.rect(P(10, 10), P(708, 576), stroke: (paint: rgb("#666666"), thickness: 0.9pt))
  draw.line(P(196, 10), P(196, 576), stroke: (paint: rgb("#bbbbbb"), thickness: 0.8pt))
  draw.line(P(392, 10), P(392, 576), stroke: (paint: rgb("#333333"), thickness: 1.0pt))
  draw.content(P(42, 38), anchor: "center", text(size: 23pt, fill: ink)[(a)])
  // 十字准星
  draw.line(P(360, 268), P(390, 268), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(375, 255), P(375, 282), stroke: (paint: ink, thickness: 1.0pt))
  // 右缘小方块列（a..y）
  let ys = ((20, 47, "a", green), (48, 76, "b", lblue), (77, 104, "c", green), (105, 132, "d", lblue),
            (133, 160, "e", green), (161, 188, "f", lblue), (189, 216, "g", green), (217, 244, "h", lblue),
            (245, 272, "i", green), (273, 300, "j", lblue), (301, 328, "k", green), (329, 356, "l", lblue),
            (357, 384, "m", green), (385, 412, "n", lblue), (413, 440, "o", green), (441, 468, "p", lblue),
            (469, 496, "q", green), (497, 524, "r", lblue), (525, 548, "s", green))
  for t in ys {
    tile(662, t.at(0), 700, t.at(1), t.at(2), fill: t.at(3))
  }
  tile(662, 551, 700, 570, [–])
  // 拖拽轨迹（点列）与指针
  for i in range(0, 9) {
    draw.circle(P(432 + i * 18, 376 + i * 11), radius: 3.2 * u, fill: ink, stroke: none)
  }
  cursor2(398, 358)
  solid-cursor(598, 448, ang: -45deg)

  // ===================== (b) 右上 =====================
  draw.rect(P(738, 10), P(1417, 576), stroke: (paint: rgb("#666666"), thickness: 0.9pt))
  draw.line(P(900, 10), P(900, 576), stroke: (paint: rgb("#333333"), thickness: 1.0pt))
  draw.content(P(766, 44), anchor: "center", text(size: 23pt, fill: ink)[(b)])
  draw.line(P(886, 268), P(916, 268), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(901, 255), P(901, 282), stroke: (paint: ink, thickness: 1.0pt))
  // 色块
  block(1112, 20, 1360, 80, fill: green, label: [s], lx: 1128, ly: 50)
  block(1108, 82, 1360, 440, fill: teal, label: [t], lx: 1118, ly: 235)
  block(1118, 440, 1360, 576, fill: pink, label: [u], lx: 1140, ly: 470)
  // 右缘小方块列
  let rb = ((84, 112, "a", none), (128, 156, "e", lblue), (160, 192, "h", lblue), (194, 224, "i", lblue),
            (226, 254, "o", gray), (256, 286, "r", pink), (288, 318, "u", gray), (320, 350, "w", none),
            (352, 380, "y", green), (470, 500, "n", lblue), (508, 540, "p", gray), (548, 576, "s", green))
  for t in rb {
    tile(1362, t.at(0), 1408, t.at(1), t.at(2), fill: t.at(3))
  }
  tile(1362, 558, 1384, 576, [–])
  // 竖直点状轨迹与上下箭头/指针
  for i in range(0, 10) {
    draw.circle(P(1290, 350 + i * 10), radius: 2.3 * u, fill: ink, stroke: none)
  }
  solid-cursor(1278, 304, ang: 15deg)
  cursor2(1284, 452)
  block(1266, 436, 1310, 504, fill: none)

  // ===================== (c) 左下 =====================
  draw.rect(P(10, 592), P(708, 1177), stroke: (paint: rgb("#666666"), thickness: 0.9pt))
  draw.line(P(360, 592), P(360, 1177), stroke: (paint: rgb("#333333"), thickness: 1.0pt))
  draw.content(P(44, 622), anchor: "center", text(size: 23pt, fill: ink)[(c)])
  draw.line(P(347, 862), P(377, 862), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(362, 849), P(362, 876), stroke: (paint: ink, thickness: 1.0pt))
  // 色块
  block(14, 592, 360, 1177, fill: teal, label: [t], lx: 26, ly: 990)
  block(360, 592, 640, 1177, fill: rgb("#76c8dd"), label: none)
  block(400, 612, 660, 660, fill: lblue, label: [e], lx: 420, ly: 636)
  block(396, 676, 640, 1044, fill: lblue, label: [h], lx: 380, ly: 1010)
  block(412, 1080, 640, 1177, fill: gray, label: [i], lx: 430, ly: 1128)
  // 右缘小方块列
  let rc = ((18, 46, "s", green), (48, 76, "x", pink), (86, 114, "a", green), (116, 144, "n", lblue),
            (146, 174, "t", pink), (180, 220, "e", lblue), (228, 258, "i", pink), (260, 300, "n", none),
            (302, 332, "s", none), (336, 364, "p", pink), (366, 396, "o", pink), (398, 428, "r", pink),
            (430, 460, "u", pink), (466, 486, "–", lblue), (500, 530, "c", pink), (536, 566, "l", pink),
            (568, 596, "me", lblue))
  for t in rc {
    tile(654, t.at(0), 700, t.at(1), t.at(2), fill: t.at(3))
  }
  tile(602, 300, 630, 322, [s])
  // 指针
  cursor2(620, 822)
  solid-cursor(672, 800, ang: -40deg)

  // ===================== (d) 右下 =====================
  draw.rect(P(738, 592), P(1417, 1177), stroke: (paint: rgb("#666666"), thickness: 0.9pt))
  draw.line(P(1064, 592), P(1064, 1177), stroke: (paint: rgb("#333333"), thickness: 1.0pt))
  draw.content(P(772, 626), anchor: "center", text(size: 23pt, fill: ink)[(d)])
  draw.line(P(1051, 862), P(1081, 862), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(1066, 849), P(1066, 876), stroke: (paint: ink, thickness: 1.0pt))
  // 色块
  block(752, 592, 856, 1177, fill: lblue, label: [th], lx: 776, ly: 966)
  block(856, 592, 1236, 1104, fill: teal, label: none)
  block(856, 592, 1050, 640, fill: rgb("#3aaeb8"), label: none)
  block(856, 592, 1236, 640, fill: rgb("#3aaeb8"), label: none)
  block(1236, 640, 1310, 740, fill: rgb("#7cc6e0"), label: none)
  block(1206, 640, 1250, 940, fill: rgb("#7cc6e0"), label: [n], lx: 1220, ly: 1006)
  block(862, 1104, 1236, 1177, fill: pink, label: [i], lx: 880, ly: 1128)
  block(1206, 1020, 1310, 1104, fill: lblue, label: [e], lx: 1318, ly: 1062)
  // 右缘白色方块与文字（re_ / se_ / y_ / t / e / g / –）
  tile(1284, 660, 1404, 730, "re_", fill: rgb("#e4e8ec"), fsize: 20pt)
  tile(1292, 760, 1404, 830, "se_", fill: lblue, fsize: 20pt)
  tile(1304, 870, 1404, 940, "y_", fill: rgb("#f4f4f2"), fsize: 20pt)
  tile(1304, 960, 1404, 1040, [–], fill: rgb("#eeeeec"), fsize: 20pt)
  tile(1304, 1040, 1404, 1110, [t], fill: lblue, fsize: 20pt)
  tile(1280, 1110, 1404, 1170, [e], fill: lblue, fsize: 20pt)
  tile(1284, 700, 1300, 716, [–])
  tile(860, 1104, 880, 1177, [–])
  // 指针
  solid-cursor(1268, 820, ang: -35deg)
  cursor2(1220, 934)
}, length: 1cm)
