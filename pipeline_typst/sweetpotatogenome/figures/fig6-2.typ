// 图 6.2：薯肉颜色全同胞群体的单标记分析（曼哈顿图、剂量类别表型、局部回归）
// 原图：figures/fig6-2.png（1442×875 px）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_sweet_lib.typ": *
#let W = 15
#let PW = 1442
#let PH = 875
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh")
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // ============ 面板 a：曼哈顿图 ============
  panel(P, 14, 28, "(a)")
  let x0 = 70
  let x1 = 1400
  let y0 = 350
  let ytop = 45
  let yof(v) = y0 - v / 8 * (y0 - ytop)
  draw.line(P(x0, y0), P(x1, y0), stroke: 0.9pt + ink)
  draw.line(P(x0, y0), P(x0, ytop), stroke: 0.9pt + ink)
  for v in (0, 2, 4, 6, 8) {
    draw.line(P(x0, yof(v)), P(x1, yof(v)), stroke: 0.3pt + rgb(210, 210, 210))
    draw.content(P(x0 - 8, yof(v)), text(size: 6pt)[#v], anchor: "east")
  }
  draw.content(P(28, 200), rotate(-90deg, reflow: true, text(size: 7.5pt)[−log₁₀ P]), anchor: "center")
  draw.content(P(735, 378), text(size: 7.5pt)[染色体（1–15）], anchor: "center")
  let cw = (x1 - x0) / 15
  for c in range(0, 15) {
    let a = x0 + c * cw
    let b = a + cw
    for k in range(0, 40) {
      let fx = pr(k, c * 5 + 1)
      let x = a + 2 + fx * (cw - 4)
      let bump = if c == 2 or c == 11 { calc.exp(-((fx - 0.55) * 6) * ((fx - 0.55) * 6)) } else { 0 }
      let yv = 0.5 + 1.0 * pr(k, c * 5 + 2) + bump * (if c == 2 { 6.0 } else { 4.8 })
      draw.circle(P(x, yof(yv)), radius: 1.1 * u, fill: if c == 2 or c == 11 { rgb(190, 40, 40) } else { rgb(90, 90, 90) }, stroke: none)
    }
    draw.content(P((a + b) / 2, y0 + 14), text(size: 6pt)[#(c + 1)], anchor: "center")
  }
  draw.line(P(x0, yof(4.8)), P(x1, yof(4.8)), stroke: (paint: rgb(60, 60, 60), thickness: 0.8pt, dash: (3pt, 2pt)))
  draw.content(P(x0 + 2.5 * cw, yof(8.2) + 4), text(size: 6.5pt)[Chr03_2120245], anchor: "west")
  draw.content(P(x0 + 11.5 * cw, yof(7.0) + 4), text(size: 6.5pt)[Chr12_22117539], anchor: "east")

  // ============ 面板 b：亲本与 SNP 剂量类别的表型箱线图 ============
  panel(P, 14, 430, "(b)")
  let bx0 = 90
  let bx1 = 760
  let by0 = 780
  let by1 = 480
  draw.line(P(bx0, by0), P(bx1, by0), stroke: 0.9pt + ink)
  draw.line(P(bx0, by0), P(bx0, by1), stroke: 0.9pt + ink)
  draw.content(P((bx0 + bx1) / 2, by0 + 34), text(size: 7.5pt)[等位基因剂量类别], anchor: "center")
  draw.content(P(56, 630), rotate(-90deg, reflow: true, text(size: 7.5pt)[肉色评分]), anchor: "center")
  let groups = (("B", 2.6, 0.5, rgb(60, 110, 190)), ("T", 4.8, 0.4, rgb(230, 150, 50)), ("0", 2.8, 0.6, rgb(230, 90, 80)), ("1", 3.9, 0.7, rgb(240, 200, 80)), ("2", 5.1, 0.6, rgb(70, 140, 200)))
  for (k, (lab, mean, sd, col)) in groups.enumerate() {
    let cx = bx0 + 80 + k * 125
    let yv(v) = by0 - (v - 1.5) / 5.0 * (by0 - by1)
    // 箱体与须
    draw.line(P(cx, yv(mean - 2 * sd)), P(cx, yv(mean + 2 * sd)), stroke: 1pt + ink)
    draw.rect(P(cx - 26, yv(mean + sd)), P(cx + 26, yv(mean - sd)), fill: col.transparentize(30%), stroke: 1pt + ink)
    draw.line(P(cx - 26, yv(mean)), P(cx + 26, yv(mean)), stroke: 1.4pt + ink)
    draw.content(P(cx, by0 + 14), text(size: 7.5pt)[#lab], anchor: "center")
  }

  // ============ 面板 c：两个顶部关联标记的加性/显性回归 ============
  panel(P, 790, 430, "(c)")
  for (pi, (px0, px1, title)) in ((0, (880, 1140, "3 号：3,120,245 bp")), (1, (1180, 1410, "12 号：22,117,539 bp"))) {
    let py0 = 660
    let pytop = 500
    draw.line(P(px0, py0), P(px1, py0), stroke: 0.8pt + ink)
    draw.line(P(px0, py0), P(px0, pytop), stroke: 0.8pt + ink)
    draw.content(P((px0 + px1) / 2, pytop - 16), text(size: 6.8pt, weight: "bold")[#title], anchor: "center")
    for k in range(0, 40) {
      let x = px0 + 10 + pr(k, pi * 7 + 1) * (px1 - px0 - 20)
      let yv = 2.0 + 3.0 * (x - px0) / (px1 - px0) + (pr(k, pi * 7 + 2) - 0.5) * 1.8
      draw.circle(P(x, py0 - (yv - 1) / 6 * (py0 - pytop)), radius: 2 * u, fill: rgb(90, 90, 90).transparentize(30%), stroke: none)
    }
    // 加性（实线）与显性（虚线）拟合
    draw.line(P(px0 + 4, py0 - (2.2 - 1) / 6 * (py0 - pytop)), P(px1 - 4, py0 - (5.0 - 1) / 6 * (py0 - pytop)), stroke: 1.4pt + rgb(40, 40, 40))
    draw.line(P(px0 + 4, py0 - (2.4 - 1) / 6 * (py0 - pytop)), P(px1 - 4, py0 - (4.4 - 1) / 6 * (py0 - pytop)), stroke: (paint: rgb(200, 60, 60), thickness: 1.2pt, dash: (3pt, 2pt)))
    // 图例
    draw.content(P(px0 + 6, py0 + 22), text(size: 6pt)[加性], anchor: "west")
    draw.line(P(px0 + 50, py0 + 22), P(px0 + 78, py0 + 22), stroke: 1.2pt + rgb(40, 40, 40))
    draw.content(P(px0 + 86, py0 + 22), text(size: 6pt)[显性], anchor: "west")
    draw.line(P(px0 + 132, py0 + 22), P(px0 + 160, py0 + 22), stroke: (paint: rgb(200, 60, 60), thickness: 1.2pt, dash: (3pt, 2pt)))
  }
})
