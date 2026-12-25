// 总体（左）与随机样本（右）的 PAX6 基因表达分布：上方散点（抖动图）、下方频数直方图。原图 1248×960。
#set page(width: 14cm, height: 10.769cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 1248
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

// 面板：左侧 population（大量蓝点 + 蓝直方图），右侧 sample（少量红点 + 红直方图）
#let panel(x0, x1, title, is_pop) = {
  draw.content(P((x0 + x1) / 2, 44), text(size: 7.6pt, weight: "bold")[#title], anchor: "center")
  let y0 = 100
  let y1 = 520
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.6pt + black)
  let px(v) = x0 + (x1 - x0) * (v - 2) / 8
  // 抖动散点
  let n = if is_pop { 2600 } else { 22 }
  for i in range(n) {
    let x = if is_pop { 5.85 + 0.62 * (rnd(i, 1) + rnd(i, 2) + rnd(i, 3) - 1.5) } else {
      // 样本点位置（与右图近似）
      let base = (6.2, 6.0, 6.45, 5.95, 6.48, 6.1, 6.35, 5.8, 6.28, 6.5, 6.55, 6.3, 4.35, 6.75, 6.18, 6.05, 6.38, 6.58, 6.52, 5.38, 5.85, 6.12)
      base.at(i)
    }
    if not is_pop {
      let yvals = (0.1, 0.18, 0.22, 0.28, 0.33, 0.4, 0.47, 0.52, 0.58, 0.63, 0.68, 0.74, 0.82, 0.88, 0.92, 0.5, 0.55, 0.6, 0.66, 0.72, 0.78, 0.85)
      draw.circle(P(px(x), y1 - (y1 - y0) * yvals.at(i)), radius: 5 * u, fill: rgb("#f01010"), stroke: none)
    } else {
      let y = y0 + 12 + (y1 - y0 - 24) * rnd(i, 4)
      draw.circle(P(px(x), y), radius: 2.4 * u, fill: rgb("#1010e0"), stroke: none)
    }
  }
  // 下方直方图
  let hy0 = 560
  let hy1 = 860
  draw.rect(P(x0, hy0), P(x1, hy1), stroke: 1.6pt + black)
  let xh(v) = x0 + (x1 - x0) * (v - 2) / 8
  if is_pop {
    let py(v) = hy1 - (hy1 - hy0) * v / 3000
    // 5 个柱：4.5-5(40), 5-5.5(520), 5.5-6(1450), 6-6.5(2400), 6.5-7(2100), 7-7.5(1400), 7.5-8(300)
    for (a, b, h) in ((4.5, 5.0, 40), (5.0, 5.5, 520), (5.5, 6.0, 1450), (6.0, 6.5, 2400), (6.5, 7.0, 2100), (7.0, 7.5, 1400), (7.5, 8.0, 300)) {
      draw.rect(P(xh(a), py(h)), P(xh(b), py(0)), fill: rgb("#1010e0"), stroke: none)
    }
    for v in (2, 4, 6, 8, 10) {
      draw.line(P(xh(v), hy1), P(xh(v), hy1 + 12), stroke: 1.6pt + black)
      draw.content(P(xh(v), hy1 + 32), text(size: 5.7pt)[#v], anchor: "center")
    }
    draw.content(P(x0 - 18, hy1 - 80), text(size: 5.7pt, rot(90deg, reflow: true)[1500]), anchor: "center")
  } else {
    let py(v) = hy1 - (hy1 - hy0) * v / 6.5
    for (a, b, h) in ((4.0, 4.4, 1), (4.4, 4.8, 0), (4.8, 5.2, 0), (5.2, 5.6, 2), (5.6, 6.0, 5), (6.0, 6.4, 6), (6.4, 6.8, 4), (6.8, 7.2, 2)) {
      if h > 0 { draw.rect(P(xh(a), py(h)), P(xh(b), py(0)), fill: rgb("#f01010"), stroke: none) }
    }
    for v in (2, 4, 6, 8, 10) {
      draw.line(P(xh(v), hy1), P(xh(v), hy1 + 12), stroke: 1.6pt + black)
      draw.content(P(xh(v), hy1 + 32), text(size: 5.7pt)[#v], anchor: "center")
    }
    draw.content(P(x0 - 18, hy1 - 50), text(size: 5.7pt, rot(90deg, reflow: true)[3]), anchor: "center")
  }
  draw.content(P(x0 - 90, (hy0 + hy1) / 2), text(size: 6.4pt, rot(-90deg, reflow: true)[Frequency]), anchor: "center")
  draw.content(P((x0 + x1) / 2, 920), text(size: 6.4pt)[PAX6 表达值], anchor: "center")
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1248, 960), fill: white, stroke: none)
  panel(150, 620, "Population", true)
  panel(790, 1210, "Sample", false)
})
