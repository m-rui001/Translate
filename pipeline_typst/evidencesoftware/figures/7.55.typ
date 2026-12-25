// =====================================================================
// 图 7.55 —— 不同软件包的函数数量随参数数量的变化
// 原图：figures/7.55.png（773×755 px）
// 横轴：参数（0–7）；纵轴：函数（0–1000）。
// 实线/虚线：apache（红）、bash2.01（黄绿）、cherokee（青）、sylpheed（紫）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 773
#set page(width: W*1cm, height: 755 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let cols = (rgb("#D02020"), rgb("#60D020"), rgb("#20C0C0"), rgb("#8020C0"))
#let names = ("apache", "bash2.01", "cherokee", "sylpheed")
// 各曲线在各参数点的近似函数数量
#let curves = (
  (30, 840, 1000, 620, 180, 80, 20, 5),
  (40, 350, 220, 90, 40, 15, 5, 2),
  (120, 560, 530, 480, 120, 40, 10, 4),
  (90, 590, 540, 480, 140, 50, 12, 3),
)
#let dash_curves = (
  (120, 460, 380, 250, 150, 80, 20, 5),
  (300, 290, 180, 80, 30, 10, 5, 2),
  (50, 50, 45, 40, 25, 10, 5, 2),
  (320, 220, 180, 120, 90, 40, 15, 3),
)

#context canvas({
  draw.rect(P(0, 0), P(773, 755), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (90, 40, 700, 590)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("0", "1", "2", "3", "4", "5", "6", "7").enumerate() {
    let x = x0 + i * (x1 - x0) / 7
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), [#t], anchor: "center")
  }
  for (i, t) in ("0", "200", "400", "600", "800", "1000").enumerate() {
    let y = y1 - i * (y1 - y0) / 5
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), [#t], anchor: "east")
  }
  draw.content(P(395, 660), [参数], anchor: "center")
  draw.content(P(36, 315), text(rotate(-90deg, reflow: true)[函数]), anchor: "center")
  for k in range(4) {
    let col = cols.at(k)
    let pts = ()
    for i in range(8) {
      pts.push(P(x0 + i * (x1 - x0) / 7, y1 - curves.at(k).at(i) / 1000 * (y1 - y0)))
    }
    for i in range(7) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.5pt + col) }
    let pts2 = ()
    for i in range(8) {
      pts2.push(P(x0 + i * (x1 - x0) / 7, y1 - dash_curves.at(k).at(i) / 1000 * (y1 - y0)))
    }
    for i in range(7) { draw.line(pts2.at(i), pts2.at(i + 1), stroke: (paint: col, thickness: 1.2pt, dash: "dashed")) }
  }
  for k in range(4) {
    let ly = 25 + k * 32
    draw.rect(P(470, ly - 12), P(494, ly + 4), fill: cols.at(k), stroke: 0.6pt + K)
    draw.content(P(500, ly - 4), text(size: 8.5pt)[#(names.at(k))], anchor: "west")
  }
})
