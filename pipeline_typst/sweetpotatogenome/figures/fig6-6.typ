// 图 6.6：薯肉颜色的 BSA-seq（ΔSNP-index 沿染色体分布）
// 原图：figures/fig6-6.png（1442×607 px）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_sweet_lib.typ": *
#let W = 15
#let PW = 1442
#let PH = 607
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh")
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // 两个面板：a 第 3 号染色体，b 第 12 号染色体
  for (pi, (px0, px1, lab, title)) in ((0, (70, 690, "(a)", "3 号染色体（bp）")), (1, (780, 1400, "(b)", "12 号染色体（bp）"))) {
    let y0 = 540
    let ytop = 55
    let yof(v) = y0 - (v + 1) / 2 * (y0 - ytop)
    panel(P, px0 - 50, 32, lab)
    draw.content(P((px0 + px1) / 2, 20), text(size: 8.5pt, weight: "bold")[#title], anchor: "center")
    draw.line(P(px0, y0), P(px1, y0), stroke: 0.9pt + ink)
    draw.line(P(px0, y0), P(px0, ytop), stroke: 0.9pt + ink)
    for v in (-1, -0.5, 0, 0.5, 1) {
      draw.line(P(px0, yof(v)), P(px1, yof(v)), stroke: 0.3pt + rgb(205, 205, 205))
      draw.content(P(px0 - 8, yof(v)), text(size: 6pt)[#(if v == 0 { "0" } else { str(v) })], anchor: "east")
    }
    draw.content(P(px0 - 48, (y0 + ytop) / 2), rotate(-90deg, reflow: true, text(size: 7.5pt)[|ΔSNP-index|]), anchor: "center")
    // 高密度 SNP 点：基线灰色 + 两个 QTL 区段红色（峰值接近 1）
    let n = 500
    for k in range(0, n) {
      let fx = pr(k, pi * 7 + 1)
      let x = px0 + 5 + fx * (px1 - px0 - 10)
      let peakpos = if pi == 0 { 0.55 } else { 0.72 }
      let bump = calc.exp(-((fx - peakpos) * 5) * ((fx - peakpos) * 5))
      let yv = 0.12 + 0.12 * pr(k, pi * 7 + 2) + bump * (0.62 + 0.22 * pr(k, pi * 7 + 3))
      if pr(k, pi * 7 + 4) > 0.45 { yv = -yv }
      draw.circle(P(x, yof(yv)), radius: 0.8 * u, fill: if bump > 0.35 { rgb(200, 30, 40) } else { rgb(120, 120, 120) }, stroke: none)
    }
    // 阈值线
    for v in (0.5, -0.5) {
      draw.line(P(px0, yof(v)), P(px1, yof(v)), stroke: (paint: rgb(40, 110, 180), thickness: 0.7pt, dash: (3pt, 2pt)))
    }
  }
})
