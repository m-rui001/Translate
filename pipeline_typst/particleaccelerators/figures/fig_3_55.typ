// 图 3.55  静电加速间隙与 RF 腔晶格示意：AF、AH、SH 三段（0.48–240 kV）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 5.65cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 4.5pt)
#let W = 213
#let H = 148
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  draw.rect(P(6, 10), P(208, 138), stroke: (paint: rgb("#333"), thickness: 0.4pt, dash: "dashed"), fill: none)
  // 顶部刻度文字
  draw.content(P(106, 18), anchor: "center", text(4pt)[$B rho$ ...])
  // 三个三角形/楔形段
  for (j, x) in ((0, 34), (1, 104), (2, 154)) {
    draw.line(P(x, 112), P(x + 20, 60), P(x + 40, 112), stroke: (paint: rgb("#333"), thickness: 0.5pt))
    draw.content(P(x + 20, 54), anchor: "center", text(4pt)[#(("AF", "AH", "SH").at(j))])
    draw.content(P(x + 20, 124), anchor: "center", text(3.8pt)[0.48–240 kV])
  }
  // 中心轨道曲线
  let pts = ()
  for k in range(41) {
    let t = k / 40
    let x = 14 + t * 190
    let y = 112 - 36 * calc.sin(t * calc.pi) + 6 * calc.sin(t * 5 * calc.pi)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: rgb("#c0392b"), thickness: 0.7pt))
  // 右侧竖线与 s 轴
  draw.line(P(196, 30), P(196, 128), stroke: 0.5pt)
  draw.content(P(202, 136), anchor: "center", text(4pt)[$s$])
  draw.content(P(36, 136), anchor: "center", text(4pt)[$s = 0$])
})
