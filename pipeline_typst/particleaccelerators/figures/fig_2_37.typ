// 图 2.37  两幅分布直方图/曲线（K1、K2 两成分）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.05cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 326
#let H = 110
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let panel(ox, title) = {
  draw.rect(P(ox, 20), P(ox + 150, 90), stroke: (paint: black, thickness: 0.4pt), fill: none)
  draw.content(P(ox + 75, 8), anchor: "center", text(4.5pt)[#title])
  // 两个重叠峰（虚线/点线）
  let curve(cx, w, h, dash) = {
    let pts = ()
    for k in range(31) {
      let x = cx - 3 * w + k * 6 * w / 30
      let y = 88 - h * calc.exp(-((x - cx) / w) * ((x - cx) / w))
      pts.push(P(ox + x, y))
    }
    pts
  }
  draw.line(..curve(52, 16, 60, "solid"), stroke: (paint: black, thickness: 0.6pt))
  draw.line(..curve(84, 18, 52, "dashed"), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
  draw.content(P(ox + 54, 40), anchor: "center", text(4.5pt)[K1])
  draw.content(P(ox + 96, 34), anchor: "center", text(4.5pt)[K2])
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(8, [有耦合])
  panel(168, [无耦合])
})
