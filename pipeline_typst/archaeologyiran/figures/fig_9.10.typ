// =====================================================================
// 图 9.10 —— 铜器窖藏平面与器物线图
// 原图：figures/fig_9.10.jpg（1121×743）
// 左上为圆形坑平面（A 方向），内有 vessel 1/2/3、adze、axe 叠置；
// 左下为对应的两组器物叠置照片（以线描示意）；右侧为三件陶罐的
// 正视/侧视/俯视与石锛 adze 1、石斧 axe 1；中央下方为黑白比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1121
#let H = 743
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#d2d2d2")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 1.1pt)

// 罐（正视/侧视）：尖流口
#let vessel_shape(cx, y, w, h, spout: true) = {
  let hw = w / 2
  draw.line(P(cx - hw * 0.7, y), P(cx - hw, y + h * 0.15), P(cx - hw * 0.9, y + h * 0.6), P(cx - hw * 0.5, y + h * 0.95), P(cx + hw * 0.5, y + h * 0.95), P(cx + hw * 0.9, y + h * 0.6), P(cx + hw, y + h * 0.15), P(cx + hw * 0.7, y), stroke: lw)
  // 颈/流
  if spout {
    draw.line(P(cx - hw * 0.7, y), P(cx - hw * 0.9, y - h * 0.2), P(cx - hw * 0.55, y - h * 0.12), P(cx - hw * 0.2, y - h * 0.3), P(cx, y - h * 0.2), stroke: lw)
    draw.line(P(cx + hw * 0.2, y - h * 0.06), P(cx + hw * 0.55, y - h * 0.22), P(cx + hw * 0.7, y), stroke: lw)
  }
  draw.line(P(cx - hw * 0.7, y), P(cx + hw * 0.7, y), stroke: thin)
  draw.circle(P(cx, y + h * 0.3), radius: 3 * u, stroke: thin)
}
// 俯视圆（带流）
#let topview(cx, cy, r, spout: true) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f6f6f6"), stroke: lw)
  draw.circle(P(cx, cy), radius: (r - 4) * u, stroke: thin)
  if spout { draw.line(P(cx - r, cy - r * 0.2), P(cx - r * 1.5, cy - r * 0.35), P(cx - r * 1.4, cy + r * 0.15), P(cx - r * 0.9, cy + r * 0.4), stroke: lw) }
}
// 石锛/斧（正视 + 侧视）
#let adze(cx, cy, w, h) = {
  draw.line(P(cx - w * 0.4, cy - h * 0.4), P(cx + w * 0.4, cy - h * 0.3), P(cx + w * 0.5, cy + h * 0.3), P(cx, cy + h * 0.5), P(cx - w * 0.5, cy + h * 0.35), close: true, fill: gray, stroke: lw)
  draw.circle(P(cx - w * 0.25, cy - h * 0.12), radius: 5 * u, stroke: thin)
}
#let axe_side(cx, cy, w, h) = {
  draw.line(P(cx - w * 0.5, cy), P(cx - w * 0.1, cy - h * 0.5), P(cx + w * 0.35, cy - h * 0.35), P(cx + w * 0.45, cy + h * 0.2), P(cx - w * 0.4, cy + h * 0.3), close: true, fill: gray, stroke: lw)
  draw.line(P(cx + w * 0.45, cy - h * 0.2), P(cx + w * 0.55, cy + h * 0.3), stroke: lw)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：坑平面 =================
  // 指北针
  draw.line(P(70, 50), P(96, 28), stroke: lw); draw.line(P(96, 28), P(88, 42), P(96, 38), P(104, 44), close: true, fill: ink, stroke: thin)
  draw.content(P(80, 62), text(size: 8.0pt)[N], anchor: "center")
  // 虚线圆
  draw.circle(P(330, 126), radius: 104 * u, stroke: (paint: ink, thickness: 1.0pt, dash: (8pt, 4pt)))
  // 三件罐 + 锛/斧叠置（俯视轮廓）
  // vessel 1（中央大）
  draw.line(P(300, 110), P(330, 82), P(370, 86), P(394, 112), P(392, 150), P(362, 170), P(318, 166), P(298, 142), close: true, fill: rgb("#f6f6f6"), stroke: lw)
  // 流
  draw.line(P(300, 112), P(262, 104), P(252, 112), P(264, 120), P(300, 128), stroke: lw)
  draw.content(P(348, 128), text(size: 6.4pt)[器皿 1], anchor: "center")
  // vessel 2（左）
  draw.circle(P(282, 162), radius: 42 * u, fill: rgb("#f6f6f6"), stroke: lw); draw.circle(P(282, 162), radius: 28 * u, stroke: thin)
  draw.content(P(282, 162), text(size: 6.0pt)[器皿 2], anchor: "center")
  // vessel 3（下）
  draw.circle(P(342, 186), radius: 38 * u, fill: rgb("#f6f6f6"), stroke: lw); draw.circle(P(342, 186), radius: 24 * u, stroke: thin)
  draw.content(P(342, 186), text(size: 6.0pt)[器皿 3], anchor: "center")
  // 右上锛/斧（俯视）
  draw.line(P(388, 94), P(452, 72), P(462, 90), P(430, 110), P(400, 118), close: true, fill: gray, stroke: lw)
  draw.content(P(455, 84), text(size: 6.0pt)[锛], anchor: "center")
  draw.line(P(430, 112), P(466, 110), P(470, 130), P(436, 136), close: true, fill: gray, stroke: lw)
  draw.content(P(452, 142), text(size: 6.0pt)[斧], anchor: "center")
  // A / B 方向箭头
  draw.line(P(110, 130), P(186, 130), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(186, 130), P(172, 124), P(176, 130), P(172, 136), close: true, fill: ink, stroke: thin)
  draw.content(P(146, 120), text(size: 8.0pt)[A], anchor: "center")
  draw.line(P(330, 240), P(330, 206), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(330, 206), P(324, 220), P(330, 216), P(336, 220), close: true, fill: ink, stroke: thin)
  draw.content(P(330, 254), text(size: 8.0pt)[B], anchor: "center")

  // ================= 左下：叠置器物两组线描 =================
  // from A
  draw.content(P(94, 282), text(size: 6.6pt)[来自 A], anchor: "center")
  // 三件罐叠置（左）
  draw.line(P(84, 330), P(110, 300), P(150, 306), P(168, 340), P(160, 392), P(128, 410), P(94, 386), close: true, fill: rgb("#f4f4f4"), stroke: lw)
  draw.line(P(94, 330), P(70, 322), P(64, 336), P(86, 348), stroke: lw)
  draw.line(P(140, 336), P(186, 326), P(198, 350), P(176, 388), P(152, 396), stroke: lw)
  draw.line(P(120, 380), P(154, 366), P(168, 392), P(138, 408), close: true, fill: gray, stroke: lw)
  draw.line(P(80, 356), P(116, 350), P(120, 380), P(86, 388), close: true, fill: rgb("#f0f0f0"), stroke: lw)
  // from B
  draw.content(P(222, 282), text(size: 6.6pt)[来自 B], anchor: "center")
  draw.line(P(220, 320), P(250, 302), P(288, 310), P(302, 346), P(284, 386), P(248, 398), P(222, 374), close: true, fill: rgb("#f4f4f4"), stroke: lw)
  draw.line(P(230, 322), P(198, 310), P(186, 324), P(214, 338), stroke: lw)
  draw.line(P(288, 318), P(320, 330), P(326, 362), P(304, 386), stroke: lw)
  draw.line(P(244, 350), P(280, 338), P(294, 366), P(258, 382), close: true, fill: gray, stroke: lw)
  draw.line(P(300, 350), P(328, 344), P(338, 370), P(312, 382), close: true, fill: rgb("#e8e8e8"), stroke: lw)

  // ================= 右侧：adze 1 / axe 1 =================
  adze(690, 98, 92, 44); adze(690, 150, 80, 42); draw.line(P(650, 190), P(760, 204), stroke: lw)
  draw.content(P(706, 220), text(size: 7.0pt)[锛 1], anchor: "center")
  // axe 1（俯视圆孔斧 + 正视）
  draw.circle(P(680, 380), radius: 18 * u, fill: gray, stroke: lw); draw.circle(P(680, 380), radius: 7 * u, fill: white, stroke: thin)
  draw.line(P(698, 378), P(784, 370), P(788, 382), P(700, 392), close: true, fill: gray, stroke: lw)
  axe_side(720, 450, 90, 56)
  draw.content(P(720, 492), text(size: 7.0pt)[斧 1], anchor: "center")

  // ================= 右侧：vessel 1 / 2 / 3 三视图 =================
  // vessel 1
  vessel_shape(880, 52, 78, 86, spout: true); vessel_shape(1010, 48, 88, 80, spout: true)
  topview(1040, 150, 28)
  draw.content(P(880, 152), text(size: 7.2pt)[器皿 1], anchor: "center")
  // vessel 2
  vessel_shape(880, 270, 82, 84, spout: true); vessel_shape(1010, 264, 90, 78, spout: true)
  topview(1040, 354, 28)
  draw.content(P(880, 368), text(size: 7.2pt)[器皿 2], anchor: "center")
  // vessel 3
  vessel_shape(880, 440, 76, 80, spout: true); vessel_shape(1010, 436, 86, 76, spout: true)
  topview(1040, 530, 27)
  draw.content(P(880, 538), text(size: 7.2pt)[器皿 3], anchor: "center")
  // 黑白比例尺
  for i in range(4) { draw.rect(P(840 + i * 12, 560), P(852 + i * 12, 566), fill: if calc.even(i) { ink } else { white }, stroke: thin) }
})