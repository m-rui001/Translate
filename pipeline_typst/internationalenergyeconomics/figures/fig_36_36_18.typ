// =====================================================================
// 图 36.18 —— 全球温室气体排放的部门构成（%）
// 原图：fig_36_36_18.png（753×549 px）
// 扇区：Energy supply 28%、Industry 19%、Transport 27%、
// Residential & Commercial 12%、Agriculture 11%、Waste 3%。
// 饼图内标注百分比，底部两行图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 753
#let H0 = 549
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-energy = rgb("#4472C4")
#let c-ind = rgb("#ED7D31")
#let c-trans = rgb("#A5A5A5")
#let c-res = rgb("#FFC000")
#let c-agri = rgb("#5B9BD5")
#let c-waste = rgb("#70AD47")

// 扇区（顺时针自 12 点）：Energy supply 28%、Industry 19%、Transport 27%、
// Residential & Commercial 12%、Agriculture 11%、Waste 3%
#let slices = (
  ("能源供应", 28, c-energy, 510, 180),
  ("工业", 19, c-ind, 510, 355),
  ("交通", 27, c-trans, 280, 415),
  ("住宅与商业", 12, c-res, 230, 240),
  ("农业", 11, c-agri, 315, 140),
  ("废弃物", 3, c-waste, 390, 25),
)

#let cx = 378
#let cy = 240
#let r = 190

#let wedge(a0, a1, fill) = {
  let n = calc.max(2, calc.ceil((a1 - a0) / 2))
  let pts = ((cx, cy),)
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: white, thickness: 3pt))
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  let start = 90.0
  for (name, pct, col, tx, ty) in slices {
    let span = 360 * pct / 100
    wedge(start - span, start, col)
    start -= span
  }
  // 内部百分比标签
  txt(510, 180, "28%", size: 14pt)
  txt(510, 355, "19%", size: 14pt)
  txt(280, 415, "27%", size: 14pt)
  txt(230, 240, "12%", size: 14pt)
  txt(315, 140, "11%", size: 14pt)
  txt(390, 18, "3%", size: 14pt)

  // 底部图例（3 列 × 2 行）
  let leg = (
    ("能源供应", c-energy, 20, 505),
    ("工业", c-ind, 370, 505),
    ("交通", c-trans, 630, 505),
    ("住宅与商业", c-res, 20, 532),
    ("农业", c-agri, 370, 532),
    ("废弃物", c-waste, 630, 532),
  )
  for (name, col, lx, ly) in leg {
    draw.rect(P(lx, ly - 7), P(lx + 14, ly + 6), fill: col, stroke: none)
    txt(lx + 20, ly, name, size: 10pt, anchor: "west")
  }
})
