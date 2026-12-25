// =====================================================================
// 图 10.15 —— 缺口试样尺寸示意、ΔKth 与 sqrt(area) 关系及 ECCI 位错形貌
// 原图：figures/fig_10_15.png（1003×633）
// (a)(b) Type-A / Type-B 缺口试样；(c) 三种高氮奥氏体不锈钢的阈值数据；(d)(e) ECCI 显微像示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1003
#let H = 633
#let wcm = 15.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "en")

#let yellow = rgb("#e8d21a")

// 斜线阴影（示意材料截面）
#let hatch(x0, y0, x1, y1, step: 7, col: rgb("#666666")) = {
  let n = int((x1 - x0 + y1 - y0) / step) + 1
  for i in range(0, n) {
    let c = x0 + y0 + i * step
    let xa = calc.max(x0, c - y1)
    let xb = calc.min(x1, c - y0)
    if xb > xa {
      draw.line(P(xa, c - xa), P(xb, c - xb), stroke: col + 0.4pt)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) Type-A 缺口试样 =================
  rect(100, 8, 372, 185, fill: white, stroke: black + 0.6pt)
  txt(133, 15, [单位：µm], size: 7pt, anchor: "west")
  txt(245, 15, [A 型], size: 8pt)
  txt(350, 162, [(a)], size: 10pt)
  rect(125, 45, 345, 170, fill: rgb("#f0f0f0"), stroke: black + 0.5pt)
  hatch(125, 45, 345, 170, step: 6)
  // 缺口（宽 100、深 30 + 底部 120° V 形）
  let notchA = ((185, 45), (285, 45), (285, 77), (262, 95), (252, 112), (242, 112), (232, 95), (185, 77))
  ln(notchA, fill: white, stroke: black + 0.6pt)
  // 尺寸标注
  draw.line(P(125, 38), P(185, 38), stroke: black + 0.4pt)
  draw.line(P(185, 38), P(285, 38), stroke: black + 0.4pt)
  draw.line(P(285, 38), P(345, 38), stroke: black + 0.4pt)
  txt(155, 33, [50], size: 6.5pt)
  txt(235, 33, [100], size: 6.5pt)
  txt(315, 33, [50], size: 6.5pt)
  draw.line(P(125, 38), P(125, 45), stroke: black + 0.4pt)
  draw.line(P(345, 38), P(345, 45), stroke: black + 0.4pt)
  // 深 30 / 100 竖向尺寸
  draw.line(P(133, 45), P(133, 77), stroke: black + 0.4pt)
  txt(127, 62, [30], size: 6.5pt, rot: 90deg)
  draw.line(P(140, 45), P(140, 170), stroke: black + 0.4pt)
  txt(118, 108, [100], size: 6.5pt)
  txt(240, 88, [120°], size: 6pt)
  txt(238, 180, [$sqrt("area") = 114 µ"m"$], size: 8.5pt, style: "italic")

  // ================= (b) Type-B 缺口试样 =================
  rect(388, 8, 700, 185, fill: white, stroke: black + 0.6pt)
  txt(400, 15, [单位：µm], size: 7pt, anchor: "west")
  txt(512, 15, [B 型], size: 8pt)
  txt(672, 164, [(b)], size: 10pt)
  rect(468, 45, 628, 170, fill: rgb("#f0f0f0"), stroke: black + 0.5pt)
  hatch(468, 45, 628, 170, step: 6)
  // 矩形缺口：宽 150、深 30
  ln(((490, 45), (590, 45), (590, 75), (490, 75)), fill: white, stroke: black + 0.6pt)
  // 尺寸标注
  draw.line(P(490, 36), P(590, 36), stroke: black + 0.4pt)
  draw.line(P(490, 36), P(490, 45), stroke: black + 0.4pt)
  draw.line(P(590, 36), P(590, 45), stroke: black + 0.4pt)
  txt(540, 31, [150], size: 6.5pt)
  draw.line(P(598, 45), P(598, 75), stroke: black + 0.4pt)
  txt(608, 60, [30], size: 6.5pt)
  txt(538, 180, [$sqrt("area") = 87 µ"m"$], size: 8.5pt, style: "italic")

  // ================= (c) ΔKth 与 sqrt(area) =================
  let cx0 = 105
  let cx1 = 686
  let cy0 = 199
  let cy1 = 535
  rect(cx0, cy0, cx1, cy1, fill: none, stroke: black + 0.7pt)
  let px(v) = cx0 + (v - 10) / 140 * (cx1 - cx0)
  let py(v) = cy1 - v / 0.025 * (cy1 - cy0)
  for i in range(0, 5) {
    let v = i * 0.005
    draw.line(P(cx0, py(v)), P(cx0 + 8, py(v)), stroke: black + 0.5pt)
    txt(cx0 - 6, py(v), if v == 0 { "0" } else { str(v) }, size: 6.5pt, anchor: "east")
  }
  for i in range(1, 5) {
    let v = i * 0.001
    if calc.rem(v, 0.005) != 0 {
      draw.line(P(cx0, py(v)), P(cx0 + 4, py(v)), stroke: black + 0.4pt)
    }
  }
  for i in range(0, 8) {
    let v = 10 + i * 20
    draw.line(P(px(v), cy1), P(px(v), cy1 + 6), stroke: black + 0.5pt)
    txt(px(v), cy1 + 17, str(v), size: 7.5pt)
  }
  txt(25, (cy0 + cy1) / 2, [$Delta K_t h (120 + H V)^(-0.5)$ [MPa $sqrt(m)$]], size: 8.5pt, rot: 90deg)
  txt((cx0 + cx1) / 2, cy1 + 42, [$sqrt("area") (µ"m")$], size: 10pt, weight: "bold")
  txt(665, 214, [(c)], size: 10pt)

  // 三条预测线
  draw.line(P(cx0, 390), P(cx1, 265), stroke: rgb("#555555") + 0.7pt)
  draw.line(P(cx0, 404), P(cx1, 282), stroke: rgb("#555555") + 0.7pt)
  draw.line(P(cx0, 418), P(cx1, 301), stroke: rgb("#555555") + 0.7pt)
  txt(660, 264, [+10 %], size: 8pt)
  txt(640, 322, [- 10 %], size: 8pt)

  // 图例（左上方）
  txt(110, 243, [Fe-18Cr-14Ni], size: 8.5pt, weight: "bold")
  txt(110, 279, [Fe-23Mn-0.5C], size: 8.5pt, weight: "bold")
  txt(110, 311, [Fe-25Cr-1N], size: 8.5pt, weight: "bold")
  txt(281, 219, [断裂], size: 6pt)
  txt(335, 219, [未断裂], size: 6pt)
  let tri(x, y, up: true, s: 6.5, filled: true) = {
    let pts = if up { ((x, y - s), (x + s, y + s * 0.8), (x - s, y + s * 0.8)) } else { ((x, y + s), (x + s, y - s * 0.8), (x - s, y - s * 0.8)) }
    if filled { ln(pts, fill: black, stroke: none) } else { ln(pts, fill: white, stroke: black + 0.8pt) }
  }
  let dia(x, y, s: 6.5, filled: true) = {
    let pts = ((x, y - s), (x + s, y), (x, y + s), (x - s, y))
    if filled { ln(pts, fill: black, stroke: none) } else { ln(pts, fill: white, stroke: black + 0.8pt) }
  }
  // 图例标记
  tri(293, 243, filled: true)
  tri(354, 243, filled: false)
  dia(293, 279, filled: true)
  dia(354, 279, filled: false)
  circ(293, 311, 6.5, fill: black, stroke: none)
  circ(354, 311, 6.5, fill: white, stroke: black + 0.8pt)

  // Type-B（x≈85.9）与 Type-A（x≈113.4）实测点
  for (xv, yf, yo) in ((86.0, 272.5, 282.5), (113.4, 229, 249)) {
    dia(px(xv), yf, filled: true)
    dia(px(xv), yo, filled: false)
  }
  for (xv, yf, yo) in ((86.0, 340, 351), (113.4, 315, 326)) {
    circ(px(xv), yf, 6.5, fill: black, stroke: none)
    circ(px(xv), yo, 6.5, fill: white, stroke: black + 0.8pt)
  }
  for (xv, yf, yo) in ((86.0, 379, 391.5), (113.4, 376, 389)) {
    tri(px(xv), yf, filled: true)
    tri(px(xv), yo, filled: false)
  }
  // Type-B / Type-A 文字与空心下箭头
  for (xv, lab) in ((86.0, "Type-B"), (113.4, "Type-A")) {
    txt(px(xv), 434, lab, size: 8.5pt, weight: "bold")
    let x = px(xv)
    draw.line(P(x - 3.5, 412), P(x + 3.5, 412), P(x + 3.5, 420), P(x - 3.5, 420), close: true, stroke: none)
    draw.line(P(x, 407), P(x, 422), stroke: black + 0.7pt)
    draw.line(P(x - 4, 417), P(x, 422), P(x + 4, 417), stroke: black + 0.7pt)
  }
  txt(465, 522, [Murakami 预测：], size: 6.5pt, weight: "bold")
  draw.line(P(545, 521), P(635, 521), stroke: black + 0.6pt)

  // ================= (d) ECCI 显微像示意 =================
  rect(702, 12, 992, 306, fill: rgb("#b8b8b8"), stroke: none)
  // 深色晶粒（左上与右侧）
  ln(((702, 12), (865, 12), (702, 150)), fill: rgb("#3a3a3a"), stroke: none)
  ln(((865, 12), (992, 12), (992, 115), (940, 60)), fill: rgb("#666666"), stroke: none)
  // 亮色斜带（通道衬度）
  ln(((702, 175), (760, 150), (992, 240), (992, 306), (760, 306), (702, 268)), fill: rgb("#e6e6e6"), stroke: none)
  // 右下暗区与位错线
  ln(((900, 306), (992, 250), (992, 306)), fill: rgb("#4a4a4a"), stroke: none)
  for i in range(12) {
    let x0 = 720 + i * 8
    let y0 = 200 + i * 5
    draw.line(P(x0, y0), P(x0 + 80, y0 + 22), stroke: rgb("#9a9a9a") + 0.4pt)
  }
  // 裂纹状黑线
  draw.line(P(930, 180), P(948, 205), P(972, 215), P(985, 240), P(990, 255), stroke: black + 3pt)
  txt(718, 32, [(d)], size: 11pt, fill: white)
  txt(950, 48, [ECCI], size: 11pt, fill: white)
  txt(862, 125, [(e)], size: 10pt)
  draw.line(P(850, 140), P(882, 140), P(882, 172), P(850, 172), close: true, stroke: (paint: yellow, thickness: 1.4pt, dash: "dashed"))
  // 黄色 (111) 与菊池线
  txt(755, 232, [(111)], size: 10pt, fill: yellow)
  for a in (0, 60, 120) {
    let rad = a * 3.14159 / 180
    draw.line(P(775 - 18 * calc.cos(rad), 260 - 18 * calc.sin(rad)), P(775 + 18 * calc.cos(rad), 260 + 18 * calc.sin(rad)), stroke: (paint: yellow, thickness: 0.8pt, dash: "dashed"))
  }
  rect(892, 270, 989, 302, fill: white, stroke: black + 0.5pt)
  txt(941, 282, [500 nm], size: 8.5pt, weight: "bold")
  draw.line(P(905, 297), P(978, 297), stroke: black + 1.4pt)

  // ================= (e) ECCI 显微像示意 =================
  rect(702, 312, 992, 618, fill: rgb("#4a4a4a"), stroke: none)
  // 亮的位错密集带（自左下到右上，全部位于面板内）
  for i in range(0, 16) {
    let t = i / 15
    let x0 = 708 + t * 78
    let y0 = 612 - t * 118
    let w = 10 + 14 * calc.sin(t * 3.14159)
    let dx = 118
    let dy = -178
    ln(((x0, y0), (x0 + w, y0 - 3), (x0 + dx + w, y0 + dy), (x0 + dx, y0 + dy + 4)), fill: rgb("#d0d0d0").lighten(calc.sin(t * 3.14159) * 10%), stroke: none)
  }
  // 位错线和细小斑点
  for i in range(40) {
    let x = 710 + calc.rem(i * 37, 275)
    let y = 325 + calc.rem(i * 53, 280)
    let len = 10 + calc.rem(i * 7, 28)
    draw.line(P(x, y), P(x + len, y - len * 0.55), stroke: rgb("#d8d8d8") + 0.45pt)
  }
  for i in range(60) {
    let x = 706 + calc.rem(i * 41, 282)
    let y = 318 + calc.rem(i * 59, 296)
    circ(x, y, 1.4, fill: rgb("#2a2a2a"), stroke: none)
  }
  txt(716, 328, [(e)], size: 11pt, fill: white)
  txt(770, 328, [ECCI], size: 11pt, fill: white)
  rect(900, 592, 988, 617, fill: white, stroke: black + 0.5pt)
  txt(944, 601, [200 nm], size: 9pt, weight: "bold")
  draw.line(P(908, 613), P(980, 613), stroke: black + 1.4pt)
})
