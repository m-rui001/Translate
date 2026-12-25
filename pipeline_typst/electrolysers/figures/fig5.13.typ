// 图 5.13：PEM 燃料电池碳载催化剂颗粒团聚体示意（体积 V、外表面积 A_s）。
// 黑色小点为催化剂，浅蓝圆为碳/离聚物/黏结剂混合相；虚线为平均溶解氧浓度 ⟨C⟩。
// 氧还原反应使溶解氧浓度从颗粒表面值 C_R 向团聚体内部降低。原图 628 × 460 px
#set page(width: 9cm, height: 9 * 460 / 628 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 22pt, lang: "zh", region: "cn")
#set math.equation(numbering: none)
#show math.equation: set text(font: "Times New Roman")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 628
#let H = 460
#let CW = 9
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-lblue = rgb("#bcd6ed")
#let c-dblue = rgb("#1b5d8e")

// 团聚体轮廓：一组重叠圆先描边再以内缩同色圆覆盖内部交线，得到单一外轮廓
#let _blob(circles) = {
  for (cx, cy, r) in circles {
    draw.circle(P(cx, cy), radius: r * u, fill: c-lblue, stroke: 2.4pt + c-dblue)
  }
  for (cx, cy, r) in circles {
    draw.circle(P(cx, cy), radius: (r - 3.6) * u, fill: c-lblue, stroke: none)
  }
}

// 碳载催化剂球：浅蓝圆 + 深蓝粗描边
#let _sphere(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: c-lblue, stroke: 2.2pt + c-dblue)
}

// 实心箭头
#let _arrow(a, b, thickness: 2.2pt, scale: 1.25) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 团聚体外形（浅蓝 + 深蓝粗轮廓） ====================
  _blob(((168, 158, 108), (345, 153, 110), (118, 315, 103), (270, 305, 98),
         (438, 335, 102), (250, 225, 115), (385, 250, 108), (200, 300, 100)))

  // ==================== 五个碳载催化剂球 ====================
  _sphere(168, 158, 86)
  _sphere(345, 153, 88)
  _sphere(118, 315, 84)
  _sphere(270, 305, 78)
  _sphere(445, 335, 86)

  // 催化剂小颗粒（黑色，位置按原图逐个测量）
  for (x, y) in ((194, 110), (363, 123), (159, 126), (328, 139), (211, 140), (380, 153),
                 (120, 159), (164, 162), (289, 172), (241, 174), (203, 175), (334, 175),
                 (410, 187), (373, 188), (386, 227), (175, 230), (345, 243), (447, 274),
                 (262, 280), (112, 285), (413, 290), (302, 292), (164, 300), (465, 304),
                 (231, 306), (266, 309), (73, 318), (325, 318), (296, 318), (117, 322),
                 (373, 323), (418, 326), (194, 333), (156, 334), (494, 338), (457, 339),
                 (246, 338), (307, 349), (91, 360), (274, 361), (392, 364), (170, 374),
                 (471, 378), (128, 389), (429, 393)) {
    draw.circle(P(x, y), radius: 8 * u, fill: c-ink, stroke: none)
  }

  // ==================== 平均浓度 ⟨C⟩ 水平虚线 ====================
  draw.line(P(46, 207), P(520, 207), stroke: (paint: c-ink, thickness: 2.2pt, dash: (6pt, 7pt)))

  // ==================== 浓度标注与箭头 ====================
  // C：团聚体中心
  _arrow(P(282, 262), P(282, 52), thickness: 2.6pt, scale: 1.3)
  draw.content(P(275, 32), text(size: 22pt)[$upright("C")$], anchor: "center")
  // C_R：颗粒表面
  _arrow(P(432, 170), P(490, 78), thickness: 2.4pt, scale: 1.25)
  draw.content(P(520, 65), text(size: 22pt)[$upright("C")_R$], anchor: "center")
  // ⟨C⟩ 标签
  draw.content(P(556, 212), text(size: 22pt)[$⟨upright("C")⟩$], anchor: "center")

  // 两条左上方/水平箭头：由团聚体外表面指向内部（平均浓度/有效因子几何量示意）
  _arrow(P(68, 68), P(152, 246), thickness: 2.4pt, scale: 1.25)
  _arrow(P(158, 262), P(495, 262), thickness: 2.6pt, scale: 1.3)

  // 体积 V 与外表面积 A_s
  draw.content(P(345, 378), text(size: 22pt)[$V$], anchor: "center")
  draw.content(P(530, 390), text(size: 22pt)[$A_s$], anchor: "center")
})
