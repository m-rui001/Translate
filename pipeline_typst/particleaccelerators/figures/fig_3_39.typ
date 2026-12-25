// 图 3.39  静电存储环晶格与元件排布（含 s=0、虚线透镜与偏转器）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 7.33cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5pt)
#let W = 213
#let H = 142
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  draw.rect(P(6, 8), P(208, 124), stroke: (paint: rgb("#333"), thickness: 0.4pt, dash: "dashed"), fill: none)
  // 主轨道折线（沿晶格周期性弯曲）
  let pts = ()
  for k in range(41) {
    let t = k / 40
    let x = 12 + t * 190
    let y = 66 + 18 * calc.sin(t * 8 * calc.pi) * calc.exp(-2 * t) + 10 * t
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: rgb("#222"), thickness: 0.8pt))
  // 虚线透镜/偏转器块
  for k in range(6) {
    let x = 24 + k * 30
    draw.rect(P(x, 34), P(x + 10, 50), stroke: (paint: rgb("#333"), thickness: 0.4pt, dash: "dashed"), fill: none)
    draw.line(P(x + 5, 50), P(x + 5, 38), stroke: 0.4pt)
  }
  // 起点 s = 0 与箭头
  draw.line(P(12, 96), P(12, 30), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.4))
  draw.content(P(12, 106), anchor: "center", text(5pt)[s = 0])
  // 底部标签
  draw.content(P(40, 136), anchor: "center", text(4.5pt)[S_0  E_0])
  draw.content(P(120, 136), anchor: "center", text(4.5pt)[$L$ [m]])
  // 顶部小标签
  draw.content(P(40, 16), anchor: "center", text(4.5pt)[LP DTV ...])
  draw.content(P(160, 16), anchor: "center", text(4.5pt)[腔 ...])
})
