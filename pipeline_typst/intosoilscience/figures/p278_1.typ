// 图：絮凝土壤（左）与分散土壤（右）的入渗对比
// 原图：figures/p278_1.jpg（584×463 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 13
#let PW = 584
#let PH = 463
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#let pr(i, k) = {
  let v = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  v - calc.floor(v)
}
#let brown = rgb(150, 98, 55)
#let brown2 = rgb(120, 75, 40)
#let blue = rgb(70, 145, 205)
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左：絮凝土壤（团聚体大、入渗好） ----------
  // 雨滴
  for k in range(0, 12) {
    let x = 15 + k * 24
    draw.line(P(x, 8), P(x - 2, 28), stroke: 1.6pt + blue)
  }
  // 地表线
  draw.line(P(0, 46), P(285, 46), stroke: 2.2pt + black)
  // 土壤团聚体：按簇分布（左半）
  for k in range(0, 26) {
    let cx = 18 + pr(k, 1) * 250
    let cy = 85 + pr(k, 2) * 340
    let n = 3 + int(pr(k, 3) * 4)
    for j in range(0, n) {
      let a = j * 360deg / n + k * 23deg
      let dx = calc.cos(a) * (7 + 3 * pr(k, 4))
      let dy = calc.sin(a) * (6 + 2 * pr(k, 5))
      draw.circle(P(cx + dx, cy + dy), radius: (5.5 + 1.5 * pr(k, j + 6)) * u, fill: brown, stroke: 0.5pt + brown2)
    }
  }
  // 向下入渗的蓝色波浪箭头（3 列）
  for cx in (60, 140, 220) {
    let pts = range(0, 9).map(i => (cx + 7 * calc.sin(i * 0.9), 65 + i * 40))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 3pt + blue)
    let last = pts.last()
    draw.line(P(last.at(0) - 6, last.at(1) - 12), P(last.at(0), last.at(1)), P(last.at(0) + 6, last.at(1) - 12), stroke: 2.6pt + blue)
  }

  // ---------- 右：分散土壤（团聚体分散、入渗差、积水） ----------
  for k in range(0, 12) {
    let x = 305 + k * 24
    draw.line(P(x, 8), P(x - 2, 28), stroke: 1.6pt + blue)
  }
  // 地表线
  draw.line(P(292, 58), P(584, 58), stroke: 2.2pt + black)
  // 地表积水
  draw.circle(P(438, 48), radius: (135 * u, 16 * u), fill: rgb(92, 160, 215), stroke: 1pt + rgb(50, 115, 170))
  // 分散细颗粒（密集、小）
  for k in range(0, 240) {
    let cx = 296 + pr(k, 11) * 282
    let cy = 68 + pr(k, 12) * 370
    let r = 3.0 + 1.8 * pr(k, 13)
    draw.circle(P(cx, cy), radius: r * u, fill: brown, stroke: 0.4pt + brown2)
  }
  // 少量向下渗漏箭头（短、细）
  for cx in (390, 500) {
    draw.line(P(cx, 60), P(cx, 105), stroke: 2pt + blue)
    draw.line(P(cx - 5, 96), P(cx, 106), P(cx + 5, 96), stroke: 1.8pt + blue)
  }
})
