// =====================================================================
// 图 26.20 —— 建筑能耗强度（toe/capita）与人均 GDP 的关系
// 原图：fig_26_26_20.png（882×355 px）
// 左：7 个地区 × 7 个年份（1971–2018）的分组柱状图；
// 右：2000–2018 年建筑能耗与人均 GDP 的散点/箭头图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 882
#let H0 = 355
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let cols = (
  rgb("#4472C4"), rgb("#ED7D31"), rgb("#BFBFBF"), rgb("#FFC000"),
  rgb("#5B9BD5"), rgb("#70AD47"), rgb("#264478"),
)
#let years = ("1971", "1980", "1990", "2000", "2010", "2017", "2018")

// 左图数据（近似原图柱高，toe/capita）
#let regions = (
  ("欧洲", (0.78, 0.82, 0.95, 0.86, 0.88, 0.84, 0.84)),
  ("独联体", (1.55, 1.68, 1.95, 1.90, 1.62, 1.78, 1.78)),
  ("北美", (0.85, 0.95, 0.98, 0.78, 0.68, 0.72, 0.72)),
  ("中国", (0.18, 0.18, 0.18, 0.20, 0.22, 0.30, 0.32)),
  ("亚洲其余地区", (0.18, 0.18, 0.17, 0.19, 0.21, 0.24, 0.25)),
  ("非洲", (0.12, 0.12, 0.12, 0.13, 0.13, 0.13, 0.14)),
  ("中东", (0.14, 0.22, 0.32, 0.38, 0.43, 0.44, 0.45)),
)

// 左图绘图区：x=58..425，y=42（2.0）..270（0）
#let lx0 = 58
#let lx1 = 425
#let lyt = 42
#let lyb = 270
#let lyy(v) = lyb - v * (lyb - lyt) / 2.0

// 右图散点坐标映射：x=500..868 对应 0..70 k$；y=270(0)..40(2.5)
#let Rx(v) = 500 + v * (868 - 500) / 70
#let Ry(v) = 270 - v * (270 - 40) / 2.5

#let dot(x, y) = draw.circle(P(x, y), radius: 4.2 * u * 1cm, fill: rgb("#4472C4"), stroke: none)
#let darrow(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#4472C4"), thickness: 1pt))
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(b.at(0), b.at(1)),
    P(b.at(0) - ux * 9 - uy * 4.5, b.at(1) - uy * 9 + ux * 4.5),
    P(b.at(0) - ux * 9 + uy * 4.5, b.at(1) - uy * 9 - ux * 4.5), close: true, fill: rgb("#4472C4"), stroke: none)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 左图 ============
  txt(240, 14, "建筑能耗，吨油当量/人", size: 9pt)
  for k in range(6) {
    let v = k * 0.4
    draw.line(P(lx0, lyy(v)), P(lx1, lyy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(46, lyy(v), if k == 0 { "0" } else { str(calc.round(v * 10) / 10) }, size: 8pt, anchor: "east")
  }
  draw.rect(P(lx0, lyt), P(lx1, lyb), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))

  let slot = (lx1 - lx0) / 7
  let bw = 4.4
  for (ri, (name, vals)) in regions.enumerate() {
    let gx = lx0 + (ri + 0.5) * slot
    for (j, v) in vals.enumerate() {
      let cx = gx + (j - 3) * (bw + 0.8)
      draw.rect(P(cx - bw / 2, lyy(v)), P(cx + bw / 2, lyb), fill: cols.at(j), stroke: none)
    }
    let flat = name.replace("\n", " ")
    draw.content(P(gx + 3, 280), rotate(-32deg, reflow: true, text(size: 6.2pt)[#flat]), anchor: "north-east")
  }
  // 左图图例
  for (j, yr) in years.enumerate() {
    let lx = 28 + j * 55
    draw.rect(P(lx, 341), P(lx + 10, 351), fill: cols.at(j), stroke: none)
    txt(lx + 14, 346, yr, size: 7pt, anchor: "west")
  }

  // ============ 右图 ============
  txt(680, 12, "建筑能耗与人均GDP，2000—2018年", size: 8.2pt)
  for k in range(6) {
    let v = k * 0.5
    draw.line(P(500, Ry(v)), P(868, Ry(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(490, Ry(v), if k == 0 { "0" } else { str(v) }, size: 8pt, anchor: "east")
  }
  for k in range(4) {
    let v = k * 20
    draw.line(P(Rx(v), 40), P(Rx(v), 270), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(Rx(v), 288, str(v), size: 8pt)
  }
  draw.rect(P(500, 40), P(868, 270), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))
  txt(512, 30, "吨油当量/人", size: 8pt, anchor: "west")
  txt(866, 256, "千美元（2015）/人", size: 8.5pt, anchor: "east")

  // CIS 点群与箭头
  dot(Rx(3.2), Ry(1.85)); dot(Rx(4.3), Ry(1.90)); dot(Rx(4.7), Ry(1.97))
  darrow((Rx(4.5), Ry(1.93)), (Rx(5.0), Ry(1.96)))
  txt(Rx(5.0), Ry(1.62), "独联体", size: 8.5pt)
  // China
  dot(Rx(2.0), Ry(0.25)); dot(Rx(4.4), Ry(0.38))
  darrow((Rx(2.2), Ry(0.26)), (Rx(4.3), Ry(0.37)))
  txt(Rx(5.0), Ry(0.50), "中国", size: 8.5pt)
  // Europe
  dot(Rx(24.5), Ry(0.79)); dot(Rx(27.0), Ry(0.81)); dot(Rx(31.0), Ry(0.80))
  darrow((Rx(25.0), Ry(0.80)), (Rx(30.5), Ry(0.80)))
  txt(Rx(29.0), Ry(1.02), "欧洲", size: 8.5pt)
  // North America
  dot(Rx(47.0), Ry(0.76)); dot(Rx(56.5), Ry(0.69)); dot(Rx(57.5), Ry(0.70))
  darrow((Rx(47.5), Ry(0.76)), (Rx(56.0), Ry(0.70)))
  txt(Rx(55.0), Ry(1.10), "北美洲", size: 8.5pt)
})
