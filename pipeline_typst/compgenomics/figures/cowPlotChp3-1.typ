// cowplot 组合图：A 为 x/y 两组数值分布（堆叠柱状），B 为 col1 对 col2 散点。原图 1344×672。
#set page(width: 14cm, height: 7cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 1344
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1344, 672), fill: white, stroke: none)
  // ============ 面板 A ============
  draw.content(P(22, 34), text(size: 5.9pt, weight: "bold")[A], anchor: "center")
  let ax0 = 118
  let ax1 = 588
  let ay0 = 28
  let ay1 = 548
  draw.rect(P(ax0, ay0), P(ax1, ay1), fill: rgb("#ebebeb"), stroke: none)
  let apx(v) = ax0 + (ax1 - ax0) * (v + 2.75) / 5.5
  let apy(v) = ay1 - (ay1 - ay0) * v / 8.6
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(apx(v), ay0), P(apx(v), ay1), stroke: 1.0pt + white)
    draw.content(P(apx(v), ay1 + 24), text(size: 3.8pt)[#v], anchor: "center")
  }
  for v in (0, 2, 4, 6, 8) {
    draw.line(P(ax0, apy(v)), P(ax1, apy(v)), stroke: 1.0pt + white)
    draw.content(P(ax0 - 10, apy(v)), text(size: 3.8pt)[#v], anchor: "east")
  }
  // 堆叠柱：每个柱 x 表示组 y 高度，x 部分叠加
  let red = rgb("#f8766d")
  let teal = rgb("#18b6b6")
  let bars = ((-2.5, 0, 1), (-2.0, 0, 1), (-1.7, 1, 2), (-1.4, 1, 2), (-1.25, 1, 3), (-1.05, 1, 4),
    (-0.9, 1, 3), (-0.75, 2, 2), (-0.65, 1, 2), (-0.5, 2, 2), (-0.4, 2, 3), (-0.3, 2, 2),
    (-0.2, 3, 1), (-0.1, 3, 2), (0.0, 3, 0), (0.1, 3, 1), (0.2, 3, 0), (0.3, 2, 2),
    (0.45, 2, 2), (0.6, 2, 1), (0.75, 2, 2), (0.9, 1, 2), (1.05, 1, 2), (1.2, 2, 2),
    (1.35, 1, 4), (1.5, 2, 1), (1.7, 1, 2), (1.95, 1, 0))
  let bw = 0.16
  for (v, hx, hy) in bars {
    // x 组（红）在下，y 组（青）在底/叠加显示
    draw.rect(P(apx(v - bw), apy(hx + hy)), P(apx(v + bw), apy(0)), fill: teal, stroke: none)
    if hx > 0 {
      draw.rect(P(apx(v - bw), apy(hx + hy)), P(apx(v + bw), apy(hy)), fill: red, stroke: none)
    }
  }
  draw.content(P((ax0 + ax1) / 2, 624), text(size: 4.4pt)[数值], anchor: "center")
  draw.content(P(54, 290), text(size: 4.4pt, rot(-90deg, reflow: true)[计数]), anchor: "center")
  // 图例
  draw.content(P(632, 286), text(size: 4.4pt)[分组], anchor: "west")
  draw.rect(P(632, 316), P(668, 352), fill: red, stroke: none)
  draw.content(P(678, 334), text(size: 4.1pt)[x], anchor: "west")
  draw.rect(P(632, 366), P(668, 402), fill: teal, stroke: none)
  draw.content(P(678, 384), text(size: 4.1pt)[y], anchor: "west")
  // ============ 面板 B ============
  draw.content(P(692, 34), text(size: 5.9pt, weight: "bold")[B], anchor: "center")
  let bx0 = 800
  let bx1 = 1310
  let by0 = 28
  let by1 = 548
  draw.rect(P(bx0, by0), P(bx1, by1), fill: rgb("#ebebeb"), stroke: none)
  let bpx(v) = bx0 + (bx1 - bx0) * (v + 2.9) / 5.4
  let bpy(v) = by1 - (by1 - by0) * (v + 2.55) / 5.0
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(bpx(v), by0), P(bpx(v), by1), stroke: 1.0pt + white)
    draw.content(P(bpx(v), by1 + 24), text(size: 3.8pt)[#v], anchor: "center")
    draw.line(P(bx0, bpy(v)), P(bx1, bpy(v)), stroke: 1.0pt + white)
    draw.content(P(bx0 - 10, bpy(v)), text(size: 3.8pt)[#v], anchor: "east")
  }
  // 散点
  for i in range(46) {
    let x = -2.4 + 4.8 * rnd(i, 1)
    let y = -2.2 + 4.4 * rnd(i, 2)
    draw.circle(P(bpx(x), bpy(y)), radius: 4.8 * u, fill: black, stroke: none)
  }
  // 几个显著的高/低点（对应原图边缘点）
  draw.circle(P(bpx(1.65), bpy(-1.05)), radius: 4.8 * u, fill: black, stroke: none)
  draw.circle(P(bpx(-2.45), bpy(0.15)), radius: 4.8 * u, fill: black, stroke: none)
  draw.circle(P(bpx(-0.65), bpy(2.1)), radius: 4.8 * u, fill: black, stroke: none)
  draw.circle(P(bpx(0.35), bpy(1.72)), radius: 4.8 * u, fill: black, stroke: none)
  draw.content(P((bx0 + bx1) / 2, 624), text(size: 4.4pt)[列 1], anchor: "center")
  draw.content(P(748, 290), text(size: 4.4pt, rot(-90deg, reflow: true)[列 2]), anchor: "center")
})
