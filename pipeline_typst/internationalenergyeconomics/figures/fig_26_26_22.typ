// =====================================================================
// 图 26.22 —— 世界与各区域建筑业用电份额/电气化率（1971–2018）
// 原图：fig_26_26_22.png（882×283 px）
// 左：World 折线（0–20%）；右：7 地区 × 6 年份分组柱（0–25%）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 882
#let H0 = 283
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let cols = (
  rgb("#ED7D31"), rgb("#BFBFBF"), rgb("#FFC000"), rgb("#5B9BD5"), rgb("#70AD47"), rgb("#264478"),
)
#let years = ("1971", "1980", "1990", "2000", "2010", "2018")

// 斜线纹理
#let hatch(x0, y0, x1, y1, step: 10) = {
  let n = int((x1 - x0 + y1 - y0) / step)
  for i in range(n) {
    let c = y0 + i * step
    let xa = calc.max(x0, c - y1 + x0)
    let ya = c - (xa - x0)
    let xb = calc.min(x1, c - y0 + x0)
    let yb = c - (xb - x0)
    if xa < xb {
      draw.line(P(xa, ya), P(xb, yb), stroke: (paint: rgb("#E8E8E8"), thickness: 0.5pt))
    }
  }
}

// 右图数据（%）
#let regions = (
  ("欧洲", (12, 15, 18, 20, 21, 22)),
  ("独联体", (11, 13.2, 14.4, 14.0, 15.0, 14.5)),
  ("北美", (11, 12.5, 15.5, 18.0, 20.5, 21.5)),
  ("中国", (2.8, 5.0, 5.8, 8.5, 17.0, 22.5)),
  ("亚洲其余\n地区", (8.0, 10.0, 12.5, 15.0, 18.0, 19.5)),
  ("非洲", (5.0, 7.0, 8.5, 9.0, 9.8, 10.2)),
)

// 左图绘图区：x=46..420，y=42（20%）..248（0%）
#let lx0 = 46
#let lx1 = 420
#let lyt = 42
#let lyb = 232
#let lyy(v) = lyb - v * (lyb - lyt) / 20

// 右图绘图区：x=492..876，y=42（25%）..248（0%）
#let rx0 = 492
#let rx1 = 876
#let ryt = 42
#let ryb = 225
#let ryy(v) = ryb - v * (ryb - ryt) / 25

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 左图：World 折线 ============
  txt(232, 16, "全球", size: 10pt)
  hatch(lx0, lyt, lx1, lyb)
  for k in range(5) {
    let v = k * 5
    draw.line(P(lx0, lyy(v)), P(lx1, lyy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(34, lyy(v), str(v) + "%", size: 8pt, anchor: "east")
  }
  draw.rect(P(lx0, lyt), P(lx1, lyb), fill: none, stroke: (paint: rgb("#B0B0B0"), thickness: 0.6pt))

  let pts = ((1971, 8.6), (1980, 10.2), (1990, 12.4), (2000, 14.4), (2010, 16.5), (2018, 18.5))
  let xof(yr) = lx0 + (yr - 1971) * (lx1 - lx0) / (2018 - 1971)
  draw.line(..pts.map(p => P(xof(p.at(0)), lyy(p.at(1)))), stroke: (paint: rgb("#2E5A9A"), thickness: 1.8pt))
  for (yr, v) in pts {
    txt(xof(yr), 248, str(yr), size: 8pt)
  }

  // ============ 右图：分地区柱状 ============
  hatch(rx0, ryt, rx1, ryb)
  for k in range(6) {
    let v = k * 5
    draw.line(P(rx0, ryy(v)), P(rx1, ryy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(rx0 - 8, ryy(v), str(v) + "%", size: 8pt, anchor: "east")
  }
  draw.rect(P(rx0, ryt), P(rx1, ryb), fill: none, stroke: (paint: rgb("#B0B0B0"), thickness: 0.6pt))

  let slot = (rx1 - rx0) / 6
  let bw = 13
  for (ri, (name, vals)) in regions.enumerate() {
    let gx = rx0 + (ri + 0.5) * slot
    for (j, v) in vals.enumerate() {
      let cx = gx + (j - 2.5) * (bw + 1.5)
      draw.rect(P(cx - bw / 2, ryy(v)), P(cx + bw / 2, ryb), fill: cols.at(j), stroke: none)
    }
    let lines = name.split("\n")
    for (li, line) in lines.enumerate() {
      txt(gx, 243 + li * 11, line, size: 6.6pt)
    }
  }
  // 图例
  for (j, yr) in years.enumerate() {
    let lx = 470 + j * 65
    draw.rect(P(lx, 269), P(lx + 10, 278), fill: cols.at(j), stroke: none)
    txt(lx + 14, 273.5, yr, size: 7pt, anchor: "west")
  }
})
