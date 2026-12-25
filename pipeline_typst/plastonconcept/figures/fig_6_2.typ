// =====================================================================
// 图 6.2 —— 不同变形模式下的应力–应变曲线示意
// 原图：figures/fig_6_2.png（670×516 px）
// 坐标框内三条曲线：实线（Dislocation 位错滑移）、点线（Different Deformation Mode 1）、
// 点划线（Different Deformation Mode 2），各自带箭头引线标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 670
#let H = 516
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "en")

#let ink = rgb("#1a1a1a")

// 折线（可带虚线样式）
#let pline(pts, th: 1.9pt, dash: none) = {
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    let st = if dash == none { (paint: ink, thickness: th) } else { (paint: ink, thickness: th, dash: dash) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st)
  }
}
// 细线箭头（开口 V 形箭羽）
#let thin-arrow(a, b, th: 1.3pt, head: 14, hw: 4.5) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: ink + th)
  let lx = -uy * hw
  let ly = ux * hw
  draw.line(P(b.at(0) - ux * head + lx, b.at(1) - uy * head + ly), P(b.at(0), b.at(1)),
    P(b.at(0) - ux * head - lx, b.at(1) - uy * head - ly), stroke: ink + th)
}
// 文本
#let txt(x, y, body, size: 13pt, anchor: "center", weight: "regular", rot: 0deg) = {
  if rot == 0deg {
    draw.content(P(x, y), text(size: size, weight: weight)[#body], anchor: anchor)
  } else {
    draw.content(P(x, y), box(rotate(rot, reflow: true, text(size: size, weight: weight)[#body])), anchor: anchor)
  }
}

// —— 三条曲线（按原图像素逐点量取）——
// 1) 实线：位错滑移曲线（自左下角陡升，宽峰后下降）
#let curve-solid = (
  (47, 467), (56, 444), (60, 426), (70, 395), (80, 364), (90, 333), (100, 306.5),
  (110, 291), (120, 281), (130, 274), (140, 269.5), (150, 264.5), (160, 260.5),
  (170, 256.5), (180, 253.5), (190, 250), (200, 247.5), (210, 244.5), (220, 242.5),
  (230, 240.5), (240, 238.5), (250, 237), (260, 236), (270, 235.5), (280, 235),
  (290, 236), (300, 237.5), (310, 241), (320, 245.5), (330, 252.5), (340, 266.5),
  (344, 274), (347, 278),
)
// 2) 点线：变形模式 1（从实线分叉，肩峰后下弯）
#let curve-mode1 = (
  (233, 237), (240, 227), (248, 216), (256, 211), (260, 208.5), (268, 205),
  (276, 201.5), (284, 199), (292, 196), (300, 193), (310, 190), (320, 188),
  (328, 187), (334, 190), (340, 198), (344, 208), (350, 224), (356, 233),
  (362, 242), (368, 251),
)
// 3) 点划线：变形模式 2（从模式 1 上方分叉，更高更宽的峰）
#let curve-mode2 = (
  (336, 187), (350, 185), (366, 183), (378, 181), (390, 173), (405, 163),
  (420, 154), (435, 145), (450, 138), (465, 133), (480, 128), (495, 124),
  (510, 120), (525, 117), (540, 114), (552, 112.5), (565, 113), (578, 115),
  (585, 118), (592, 122), (600, 128.5), (608, 137), (611, 141),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // —— 坐标框 ——
  draw.rect(P(47, 12), P(658, 467), stroke: ink + 1.2pt)

  // —— 三条曲线 ——
  pline(curve-solid, th: 1.2pt)
  pline(curve-mode1, th: 1.1pt, dash: (1.9pt, 3.2pt))
  pline(curve-mode2, th: 1.1pt, dash: (8pt, 3.6pt, 1.8pt, 3.6pt))

  // —— 引线与文字标注 ——
  // Dislocation（指向实线）
  thin-arrow((234, 278), (211, 246))
  txt(236, 318, [位错])
  // Different Deformation Mode 1（指向点线）
  thin-arrow((366, 248), (329, 191))
  txt(378, 246, [不同], anchor: "west")
  txt(378, 271, [变形], anchor: "west")
  txt(378, 297, [模式 1], anchor: "west")
  // Different Deformation Mode 2（指向点划线）
  thin-arrow((502, 183), (459, 138))
  txt(514, 178, [不同], anchor: "west")
  txt(514, 203, [变形], anchor: "west")
  txt(514, 228, [模式 2], anchor: "west")

  // —— 纵轴标题 ——
  txt(24, 240, [应力], size: 14pt, rot: -90deg)
  txt(368, 500, [应变], size: 15pt)
})
