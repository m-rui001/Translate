// =====================================================================
// 图 29.3 —— 电力与液体燃料中可再生能源份额（RES）示意条形图
// 原图：fig_29_29_3.png（882×245 px）
// 上：Electricity，RES: 38%（绿色实心 + 斜线延伸段）；
// 下：Liquid fuels，RES: 3%（红色实心 + 斜线延伸段）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 882
#let H0 = 245
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-green = rgb("#1E8E5A")
#let c-red = rgb("#D6455A")

// 斜线填充矩形（白色底 + 彩色斜线，右边界为斜切）
#let hatch-rect(x0, y0, x1, y1, col, step: 11) = {
  let h = y1 - y0
  let i = x0 - h
  while i < x1 {
    // 线 i 从 (i, y1) 到 (i+h, y0)
    let xa = calc.max(x0, i)
    let ya = y1 - (xa - i)
    let xb = calc.min(x1, i + h)
    let yb = y1 - (xb - i)
    if xa < xb {
      draw.line(P(xa, ya), P(xb, yb), stroke: (paint: col, thickness: 2.6pt))
    }
    i += step
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 左侧竖轴
  draw.line(P(112, 20), P(112, 228), stroke: (paint: rgb("#D9D9D9"), thickness: 0.8pt))

  // ---------- 上：Electricity ----------
  txt(104, 58, "电力", size: 10pt, anchor: "east")
  draw.rect(P(112, 40), P(378, 80), fill: c-green, stroke: none)
  draw.rect(P(378, 40), P(538, 80), fill: white, stroke: none)
  hatch-rect(378, 40, 538, 80, c-green)
  // 斜切右端（白色三角盖住右上角形成尖角效果）
  draw.line(P(538, 40), P(560, 60), P(538, 80), close: true, fill: white, stroke: none)
  draw.line(P(378, 40), P(538, 40), stroke: (paint: c-green, thickness: 1pt))
  draw.line(P(378, 80), P(538, 80), stroke: (paint: c-green, thickness: 1pt))
  txt(320, 20, "可再生能源：38%", size: 10pt, weight: "bold")

  // ---------- 下：Liquid fuels ----------
  txt(104, 185, "液体燃料", size: 10pt, anchor: "east")
  draw.rect(P(112, 162), P(846, 206), fill: c-red, stroke: none)
  draw.rect(P(846, 162), P(878, 206), fill: white, stroke: none)
  hatch-rect(846, 162, 878, 206, c-red)
  draw.line(P(878, 162), P(885, 184), P(878, 206), close: true, fill: c-red, stroke: none)
  txt(806, 142, "可再生能源：3%", size: 10pt, weight: "bold")
})
