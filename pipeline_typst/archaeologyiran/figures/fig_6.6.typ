// =====================================================================
// 图 6.6 —— 德黑兰平原与加兹温平原各时期遗址数量（分组柱状图）
// 原图：figures/fig_6.6.jpg（792×389）
// 说明：三系列分别对应德黑兰平原、加兹温平原及加权值（每世纪遗址数）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 792
#let H = 389
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let cT = rgb("#4a7fb5")
#let cQ = rgb("#ed8a33")
#let cW = rgb("#8a8a8a")
#let ax = rgb("#666666")

#let data = (
  (("晚期", "新石器时代"), (7, 4, 1.5)),
  (("过渡期", "铜石并用时代"), (18, 11, 3)),
  (("早期", "铜石并用时代"), (12, 3, 2)),
  (("中部", "铜石并用时代"), (9, 3, 4)),
  (("晚期", "铜石并用时代"), (7, 5, 1.7)),
  (("早期 青铜", "年代"), (1, 2, 0.5)),
  (("中期青铜", "年代"), (1, 1, 0.5)),
)

#let x0 = 36
#let x1 = 784
#let ybase = 316
#let ytop = 28
#let yv(v) = ybase - v * (ybase - ytop) / 20

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  draw.content(P(390, 10), text(size: 9pt)[遗址编号 上  Tehran 与 Qazvin Plains], anchor: "center")

  // 坐标轴
  draw.line(P(x0, ytop), P(x0, ybase), P(x1, ybase), stroke: (paint: ax, thickness: 0.6pt))
  for k in range(0, 21, step: 2) {
    draw.line(P(x0 - 4, yv(k)), P(x0, yv(k)), stroke: (paint: ax, thickness: 0.5pt))
    draw.content(P(x0 - 7, yv(k)), text(size: 7.4pt)[#k], anchor: "east")
  }

  // 分组柱
  let centers = (74, 206, 324, 434, 534, 646, 744)
  let bw = 21
  let gap = 4
  for (gi, d) in data.enumerate() {
    let (lab, vals) = d
    let cx = centers.at(gi)
    let start = cx - (3 * bw + 2 * gap) / 2
    for (si, v) in vals.enumerate() {
      let bx = start + si * (bw + gap)
      let col = (cT, cQ, cW).at(si)
      draw.rect(P(bx, yv(v)), P(bx + bw, ybase), fill: col, stroke: none)
    }
    draw.line(P(cx, ybase), P(cx, ybase + 4), stroke: (paint: ax, thickness: 0.5pt))
    for (li, line) in lab.enumerate() {
      draw.content(P(cx, ybase + 16 + li * 14), text(size: 7.5pt)[#line], anchor: "center")
    }
  }

  // 图例
  let lx = 630
  for (i, nm) in ([Tehran 素面], [Qazvin 素面], [加权 (遗址 per century)]).enumerate() {
    let ly = 30 + i * 25
    draw.rect(P(lx, ly), P(lx + 11, ly + 11), fill: (cT, cQ, cW).at(i), stroke: none)
    if i < 2 {
      draw.content(P(lx + 16, ly + 5), text(size: 7.8pt)[#nm], anchor: "west")
    } else {
      draw.content(P(lx + 16, ly + 4), text(size: 7.8pt)[加权 (遗址 per], anchor: "west")
      draw.content(P(lx + 16, ly + 16), text(size: 7.8pt)[century)], anchor: "west")
    }
  }
})