// =====================================================================
// 图 5.47 —— 哈吉·菲鲁兹遗址 C 期建筑平面图（Hajji Firuz Tepe, Phase C）
// 原图：figures/fig_5.47.jpg（507×389）
// 说明：粗黑线为墙体，虚线与点线为探方/推测界线，圆形阴影为烧土灶（FEA）；
//       右侧附 0–5 m 比例尺与方位标。坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 507
#let H = 389
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let wall = (paint: ink, thickness: 2.6pt)
#let thin = (paint: rgb("#444444"), thickness: 0.5pt)
#let dash = (paint: rgb("#444444"), thickness: 0.5pt, dash: (3pt, 2pt))
#let dot = (paint: rgb("#444444"), thickness: 0.5pt, dash: (1pt, 2pt))

// 斜线填充圆形（烧土/灶）
#let hatch(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#d8d8d8"), stroke: (paint: ink, thickness: 0.7pt))
  for k in range(-3, 4) {
    let yy = cy + k * r * 0.35
    draw.line(P(cx - r * 0.9, yy), P(cx + r * 0.9, yy - r * 0.7), stroke: (paint: ink, thickness: 0.4pt))
  }
}

// 斜线填充矩形区域（灰堆 ash）
#let ashrect(x, y, w, h) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: rgb("#e6e6e6"), stroke: (paint: ink, thickness: 0.5pt))
  for k in range(0, 8) {
    draw.line(P(x + k * w / 8, y + h), P(x + k * w / 8 + w * 0.25, y + h - h * 0.4), stroke: (paint: rgb("#777777"), thickness: 0.35pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 探方虚线与点线网格 ----------------
  draw.line(P(120, 40), P(120, 372), stroke: dot)
  draw.line(P(120, 40), P(340, 40), stroke: dot)
  draw.line(P(340, 40), P(340, 100), stroke: dash)
  draw.line(P(340, 130), P(340, 120), stroke: thin)
  draw.line(P(505, 130), P(505, 290), stroke: dash)
  draw.line(P(340, 290), P(505, 290), stroke: dash)
  draw.line(P(238, 145), P(345, 160), stroke: dot)
  draw.line(P(238, 145), P(295, 180), stroke: dot)
  // 左侧与下侧边界线
  draw.line(P(18, 152), P(18, 345), stroke: dash)
  draw.line(P(18, 345), P(175, 345), stroke: dash)
  draw.line(P(175, 320), P(175, 372), stroke: dash)
  draw.line(P(175, 372), P(345, 372), stroke: dash)
  draw.line(P(345, 290), P(345, 372), stroke: dash)

  // ---------------- 建筑墙体（粗黑折线） ----------------
  // 左侧房屋 STR. II2（倾斜长方形）
  let s2 = ((10, 185), (88, 118), (180, 228), (100, 292))
  draw.line(..s2.map(p => P(p.at(0), p.at(1))), close: true, stroke: wall)
  draw.line(P(57, 160), P(88, 188), stroke: wall)
  draw.line(P(100, 292), P(120, 285), stroke: (paint: ink, thickness: 1.6pt))
  // 弧形短墙
  let arcpts = ()
  for k in range(0, 13) {
    let t = -0.4 + k * 0.18
    arcpts.push(P(148 + 20 * calc.cos(t), 286 + 20 * calc.sin(t)))
  }
  draw.line(..arcpts, stroke: wall)

  // 左下方 STR. I2（残墙）
  draw.line(P(10, 320), P(52, 287), stroke: wall)
  draw.line(P(52, 287), P(60, 345), stroke: wall)
  draw.line(P(24, 330), P(44, 347), stroke: wall)
  draw.line(P(10, 344), P(52, 371), stroke: wall)

  // 右上方 STR. V（倾斜长方形，带内隔墙）
  let sv = ((298, 150), (372, 78), (442, 143), (368, 232))
  draw.line(..sv.map(p => P(p.at(0), p.at(1))), close: true, stroke: wall)
  draw.line(P(332, 118), P(342, 145), stroke: wall)
  draw.line(P(388, 170), P(402, 190), stroke: wall)
  draw.line(P(390, 205), P(368, 232), stroke: wall)
  draw.line(P(335, 240), P(360, 265), stroke: (paint: ink, thickness: 1.8pt))

  // 中部小屋 STR. (VI1)
  let sm = ((195, 282), (228, 235), (292, 275), (250, 326))
  draw.line(..sm.map(p => P(p.at(0), p.at(1))), close: true, stroke: wall)
  draw.line(P(225, 282), P(258, 305), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(254, 270), P(270, 300), stroke: wall)
  draw.line(P(200, 285), P(210, 270), stroke: (paint: ink, thickness: 1.3pt))

  // 下方 STR. IV 残墙
  draw.line(P(172, 372), P(238, 325), stroke: wall)
  draw.line(P(238, 325), P(310, 352), stroke: wall)
  draw.line(P(300, 300), P(310, 352), stroke: (paint: ink, thickness: 1.4pt))

  // ---------------- 灶与灰坑（圆形阴影） ----------------
  hatch(157, 208, 9)
  hatch(250, 243, 12)
  hatch(386, 130, 7)
  hatch(412, 172, 7)
  hatch(442, 178, 8)
  // FEA.13 不规则石/灰堆
  draw.line(P(155, 285), P(163, 276), P(176, 274), P(187, 280), P(191, 292), P(183, 300), P(166, 301), P(157, 294), close: true, stroke: thin, fill: rgb("#dcdcdc"))

  // ---------------- 方位标（左上） ----------------
  draw.line(P(88, 172), P(99, 98), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(99, 98), P(93, 108), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(99, 98), P(103, 110), stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(104, 82), text(size: 8pt)[N], anchor: "center")

  // ---------------- 比例尺 ----------------
  let sx = 356
  let sy = 310
  draw.line(P(sx, sy), P(sx + 76, sy), stroke: (paint: ink, thickness: 0.7pt))
  for k in range(0, 6) {
    let x = sx + k * 76 / 5
    draw.line(P(x, sy - 4), P(x, sy + 3), stroke: (paint: ink, thickness: 0.6pt))
    draw.content(P(x, sy - 12), text(size: 7.4pt)[#k], anchor: "center")
  }
  draw.line(P(sx + 38, sy - 2), P(sx + 38, sy + 2), stroke: (paint: ink, thickness: 0.5pt))
  draw.content(P(sx + 106, sy - 12), text(size: 7.4pt)[M], anchor: "center")

  // ---------------- 文字标注 ----------------
  let labels = (
    (9, 19, "J.9", "w"), (9, 31, "S.TR.", "w"), (405, 30, "TCY 剖面", "w"),
    (10, 56, "火塘", "w"), (200, 63, "可能", "c"), (200, 75, "结构", "c"),
    (255, 83, "OP. V", "c"), (380, 84, "OP. IV", "c"),
    (200, 200, "STR. II2", "c"), (30, 284, "STR.", "w"), (30, 298, "I2", "w"),
    (18, 295, "F11", "w"), (60, 148, "F10", "w"), (36, 384, "F12", "c"),
    (265, 274, "STR.", "c"), (300, 267, "VI1", "w"),
    (347, 236, "STR. V", "c"), (466, 240, "?", "c"),
    (175, 236, "FEA.", "c"), (175, 249, "14", "c"),
    (388, 219, "FEA.15", "c"), (430, 232, "FEA.16", "c"), (458, 210, "FEA.17", "c"),
    (186, 325, "FEA.13", "c"), (225, 371, "STR. IV", "c"),
    (116, 214, "G11", "w"), (330, 296, "H11", "w"), (300, 310, "H12", "w"),
    (470, 190, "K10", "w"), (470, 290, "K11", "w"), (190, 355, "G12", "w"),
    (350, 292, "J11", "c"),
  )
  for l in labels {
    let anchor = if l.at(3) == "c" { "center" } else { "west" }
    draw.content(P(l.at(0), l.at(1)), text(size: 7pt)[#l.at(2)], anchor: anchor)
  }
  // 底部图名
  draw.content(P(357, 350), text(size: 9pt)[HAJJI FIRUZ TEPE], anchor: "west")
  draw.content(P(357, 370), text(size: 9pt)[期 C], anchor: "west")
})