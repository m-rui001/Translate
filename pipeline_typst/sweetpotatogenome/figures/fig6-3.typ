// 图 6.3：薯肉颜色的固定效应区间作图（LOD 分布 + 置换检验）
// 原图：figures/fig6-3.png（1442×496 px）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_sweet_lib.typ": *
#let W = 15
#let PW = 1442
#let PH = 496
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh")
#let x0 = 62
#let x1 = 1010
#let y0 = 452
#let ytop = 40
#let yof(v) = y0 - v / 8 * (y0 - ytop)
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  panel(P, 10, 30, "(a)")
  // 坐标轴
  draw.line(P(x0, y0), P(x1, y0), stroke: 0.9pt + ink)
  draw.line(P(x0, y0), P(x0, ytop), stroke: 0.9pt + ink)
  for v in (0, 2, 4, 6, 8) {
    draw.line(P(x0, yof(v)), P(x1, yof(v)), stroke: 0.35pt + rgb(200, 200, 200))
    draw.content(P(x0 - 8, yof(v)), text(size: 6pt)[#v], anchor: "east")
  }
  draw.content(P(25, 240), rotate(-90deg, reflow: true, text(size: 7.5pt)[LOD 值]), anchor: "center")
  draw.content(P(530, 476), text(size: 7.5pt)[位置（cM）], anchor: "center")
  // 15 条染色体的信号簇（第 3、12 条有 QTL 峰）
  let cw = (x1 - x0) / 15
  for c in range(0, 15) {
    let a = x0 + c * cw
    let b = a + cw
    let peak = if c == 2 or c == 11 { 6.6 } else { 3.2 + 0.4 * pr(c, 6) }
    let n = 95
    for k in range(0, n) {
      let fx = pr(k, c * 3 + 1)
      let x = a + 3 + fx * (cw - 6)
      let bump = if c == 2 or c == 11 { calc.exp(-((fx - 0.55) * 5) * ((fx - 0.55) * 5)) } else { 0 }
      let y = (if c == 2 or c == 11 { 2.0 } else { 2.3 + 0.6 * pr(k, c * 3 + 3) }) + bump * 4.3 + 0.8 * pr(k, c * 3 + 2)
      draw.circle(P(x, yof(y)), radius: 1.1 * u, fill: if c == 2 or c == 11 { rgb(180, 30, 40) } else { rgb(90, 90, 90) }, stroke: none)
    }
    draw.content(P((a + b) / 2, y0 + 14), text(size: 5.8pt)[#(c + 1)], anchor: "center")
  }
  // QTL 三角标记
  for cx in (x0 + 2.55 * cw, x0 + 11.55 * cw) {
    draw.line(P(cx, yof(8.2)), P(cx - 7, yof(8.9) + 2), P(cx + 7, yof(8.9) + 2), close: true, fill: rgb(30, 30, 30), stroke: none)
  }
  // 显著性阈值虚线
  draw.line(P(x0, yof(4.6)), P(x1, yof(4.6)), stroke: (paint: rgb(60, 60, 60), thickness: 0.8pt, dash: (3pt, 2pt)))
  draw.content(P(x1 - 10, yof(4.9)), text(size: 6pt)[阈值], anchor: "east")

  // 面板 b：置换检验的最大 LOD 分布
  let bx0 = 1070
  let bx1 = 1400
  panel(P, 1040, 30, "(b)")
  draw.line(P(bx0, y0), P(bx1, y0), stroke: 0.9pt + ink)
  draw.line(P(bx0, y0), P(bx0, ytop), stroke: 0.9pt + ink)
  draw.content(P(1235, 476), text(size: 7.5pt)[最大 LOD 值], anchor: "center")
  draw.content(P(1055, 240), rotate(-90deg, reflow: true, text(size: 7.5pt)[频数]), anchor: "center")
  for k in range(0, 34) {
    let h = 30 + 230 * calc.exp(-((k - 12) * (k - 12)) / 110)
    let x = bx0 + 5 + k * 9.2
    draw.rect(P(x, y0), P(x + 7.4, y0 - h), fill: rgb(80, 130, 190), stroke: 0.4pt + rgb(40, 80, 140))
  }
  draw.line(P(bx0 + 5 + 28 * 9.2, y0), P(bx0 + 5 + 28 * 9.2, ytop), stroke: (paint: rgb(200, 20, 30), thickness: 1.1pt, dash: (3pt, 2pt)))
  draw.content(P(bx0 + 5 + 28 * 9.2 + 6, ytop + 12), text(size: 6.2pt, fill: rgb(180, 20, 30))[α = 0.05], anchor: "west")
})
