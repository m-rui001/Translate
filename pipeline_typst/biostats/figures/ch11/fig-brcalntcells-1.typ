#import "../_vec_common.typ": *
// 乳腺癌组织空间点图：T cells（红）与 Tumor（青）两个分面
#fig(1280, 640, 12 / 1280, P => {
  gpanel(P, 110, 35, 600, 570, xg: (150, 250, 350, 450, 550), yg: (70, 160, 250, 340, 430, 520))
  gpanel(P, 650, 35, 1180, 570, xg: (700, 810, 920, 1030, 1140), yg: (70, 160, 250, 340, 430, 520))
  t(P, 355, 25, [T cells], size: 9pt, anchor: "center")
  t(P, 915, 25, [Tumor], size: 9pt, anchor: "center")
  let red = rgb("#f47a70")
  let teal = rgb("#2ab8b8")
  // T cells：大片云团（红）
  for k in range(900) {
    let x = 340 + 95 * calc.sin(k * 0.71) * calc.sin(k * 0.13) + 55 * calc.cos(k * 0.37)
    let y = 290 + 105 * calc.cos(k * 0.53) * calc.sin(k * 0.17) + 40 * calc.sin(k * 0.31)
    draw.circle(P(x, y), radius: 2.0pt, fill: red, stroke: none)
  }
  // Tumor：多个离散团块（青）
  let clusters = ((720, 360, 55, 45), (840, 240, 45, 40), (850, 340, 50, 42), (790, 460, 45, 40),
    (900, 470, 42, 35), (1100, 220, 35, 32), (1090, 400, 30, 28), (660, 420, 38, 32))
  for (cx, cy, rx, ry) in clusters {
    for k in range(140) {
      let a = k * 2.39996
      let r = calc.sqrt((k + 0.5) / 140)
      let x = cx + rx * r * calc.cos(a) + 6 * calc.sin(k * 1.3)
      let y = cy + ry * r * calc.sin(a) + 6 * calc.cos(k * 1.7)
      draw.circle(P(x, y), radius: 2.0pt, fill: teal, stroke: none)
    }
  }
  t(P, 355, 605, [x], size: 9pt, anchor: "center")
  t(P, 40, 300, [y], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((180, [6000]), (300, [9000]), (420, [12000]), (540, [15000])) { t(P, x, 590, s, size: 7pt, anchor: "center") }
  for (y, s) in ((520, [8000]), (430, [12000]), (340, [16000]), (250, [20000])) { t(P, 100, y, s, size: 7pt, anchor: "end") }
  for (x, s) in ((700, [6000]), (860, [9000]), (1020, [12000]), (1140, [15000])) { t(P, x, 590, s, size: 7pt, anchor: "center") }
})
