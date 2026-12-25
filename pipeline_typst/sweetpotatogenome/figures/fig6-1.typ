// 图 6.1：Beauregard × Tanzania 群体薯肉颜色的表型分离
// 原图：figures/fig6-1.png（1434×694 px）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_sweet_lib.typ": *
#let W = 15
#let PW = 1434
#let PH = 694
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // 面板 a：亲本与后代薯肉颜色照片对比（用色块矢量示意）
  panel(P, 16, 30, "(a)")
  let cols = (
    rgb(238, 180, 120), rgb(245, 205, 140), rgb(250, 235, 200),
    rgb(235, 130, 70), rgb(225, 90, 70), rgb(245, 220, 170),
  )
  for i in range(0, 6) {
    let x = 80 + i * 140
    // 上排：亲本
    draw.rect(P(x, 70), P(x + 110, 70 + 150), fill: rgb(52, 44, 38), stroke: 0.6pt + rgb(30, 30, 30))
    draw.circle(P(x + 55, 145), radius: (38 * u, 55 * u), fill: cols.at(i), stroke: 0.6pt + rgb(200, 170, 140))
    // 下排：后代
    draw.rect(P(x, 270), P(x + 110, 270 + 150), fill: rgb(52, 44, 38), stroke: 0.6pt + rgb(30, 30, 30))
    draw.circle(P(x + 55, 345), radius: (38 * u, 55 * u), fill: cols.at(calc.rem(i + 2, 6)), stroke: 0.6pt + rgb(200, 170, 140))
  }
  draw.content(P(60, 145), rotate(-90deg, reflow: true, text(size: 8pt)[亲本]), anchor: "center")
  draw.content(P(60, 345), rotate(-90deg, reflow: true, text(size: 8pt)[后代]), anchor: "center")
  draw.content(P(500, 470), text(size: 8pt)[_Beauregard_（左上）× _Tanzania_（右上）及代表性后代], anchor: "center")
  draw.content(P(505, 650), text(size: 12pt, weight: "bold")[肉色表型分离（N = 315）], anchor: "center")

  // 面板 b：校正均值分布直方图
  panel(P, 960, 30, "(b)")
  let x0 = 1000
  let x1 = 1400
  let y0 = 500
  let ytop = 90
  draw.line(P(x0, y0), P(x1, y0), stroke: 0.9pt + ink)
  draw.line(P(x0, y0), P(x0, ytop), stroke: 0.9pt + ink)
  draw.content(P((x0 + x1) / 2, y0 + 40), text(size: 8pt)[校正均值], anchor: "center")
  draw.content(P(975, 300), rotate(-90deg, reflow: true, text(size: 8pt)[频数]), anchor: "center")
  for k in range(0, 26) {
    let h = 20 + 280 * calc.exp(-((k - 12) * (k - 12)) / 70)
    let x = x0 + 8 + k * 15
    draw.rect(P(x, y0), P(x + 12, y0 - h), fill: rgb(90, 140, 190), stroke: 0.4pt + rgb(50, 90, 130))
  }
  // 亲本标记：B（蓝）与 T（橙）
  for (vx, lab, col) in ((x0 + 150, "B", rgb(40, 90, 170)), (x0 + 250, "T", rgb(220, 120, 40))) {
    draw.line(P(vx, y0), P(vx, ytop), stroke: (paint: col, thickness: 1.4pt, dash: (4pt, 2pt)))
    draw.content(P(vx, ytop - 16), text(size: 10pt, weight: "bold", fill: col)[#lab], anchor: "center")
  }
  draw.content(P(1220, 560), text(size: 7.5pt)[校正均值及亲本值 B 和 T], anchor: "center")
})
