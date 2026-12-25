// 图 4.36  双纵轴：Bz 偏差与轨道半径随位置/半径的变化
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.17cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.8pt)
#let W = 256
#let H = 174
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#let gold = rgb("#c09a20")
#let orange = rgb("#d07020")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(30, 16), P(214, 138), stroke: 0.5pt, fill: none)
  // 横轴 260..360
  for k in range(11) {
    let x = 30 + k * 18.4
    draw.line(P(x, 138), P(x, 133), stroke: 0.35pt)
    if calc.rem(k, 2) == 0 { draw.content(P(x, 146), anchor: "center", text(4.2pt)[#(260 + k * 10)]) }
  }
  // 左轴 -0.006..0.006
  for k in range(7) {
    let y = 138 - k * 20
    draw.line(P(30, y), P(35, y), stroke: 0.35pt)
    draw.content(P(26, y), anchor: "east", text(4pt)[#(-0.006 + k * 0.002)])
  }
  // 右轴 0.006..0.017
  for k in range(6) {
    let y = 138 - k * 24
    draw.line(P(214, y), P(209, y), stroke: 0.35pt)
    draw.content(P(218, y), anchor: "west", text(4pt)[#(0.006 + k * 0.002)])
  }
  draw.content(P(122, 164), anchor: "center", text(5pt)[位置/other 半径, $R$ [cm]])
  draw.content(P(10, 78), anchor: "center", text(4.5pt, rotate(-90deg)[$B_z$ ...]))
  // 黑色方块水平点（y=0）
  for k in range(10) {
    let x = 34 + k * 18
    draw.rect(P(x - 1.1, 62 - 1.1), P(x + 1.1, 62 + 1.1), fill: rgb("#222"), stroke: none)
  }
  // 黄/橙/蓝三条曲线
  let mk(fn, col) = {
    let pts = ()
    for k in range(41) {
      let t = k / 40
      let x = 34 + t * 176
      let y = 138 - fn(t) * 100
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 0.6pt))
  }
  mk(t => 0.25 + 0.45 * calc.sin(t * calc.pi) * (0.3 + 0.7 * t), gold)
  mk(t => 0.2 + 0.3 * calc.sin(t * calc.pi * 0.8), orange)
  mk(t => 0.12 + 0.08 * t + 0.02 * calc.sin(t * 9), blue)
  // 图例
  draw.content(P(150, 34), anchor: "west", text(4pt)[4-Order])
  draw.content(P(150, 46), anchor: "west", text(4pt)[e=0])
  draw.content(P(150, 58), anchor: "west", text(4pt)[e=0 ...])
  draw.content(P(150, 70), anchor: "west", text(4pt)[e=0 ...])
})
