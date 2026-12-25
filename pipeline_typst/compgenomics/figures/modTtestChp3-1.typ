// 普通 t 检验与稳健 t 检验的 p 值分布对比（两个分面直方图，柱顶标注显著检验数）。原图 1536×960。
#set page(width: 15cm, height: 9.375cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 15.0 / 1536
#let P(x, y) = (x * u, -y * u)

#let panel(x0, x1, y0, y1, title, xlab, heights) = {
  draw.content(P((x0 + x1) / 2, y0 - 68), text(size: 17pt)[#title], anchor: "center")
  // 坐标轴
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.6pt + black)
  draw.line(P(x0, y1), P(x0, y0), stroke: 1.6pt + black)
  // y 轴 0..50
  let py(v) = y1 - (y1 - y0) * v / 58
  for v in (0, 10, 20, 30, 40, 50) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.6pt + black)
    draw.content(P(x0 - 32, py(v)), text(size: 16pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  // 柱：10 个 bin
  let bw = (x1 - x0) / 10
  for (i, h) in heights.enumerate() {
    draw.rect(P(x0 + i * bw + 1, py(h)), P(x0 + (i + 1) * bw - 1, py(0)), fill: rgb("#4a72d8"), stroke: 1.2pt + black)
  }
  // x 轴 0..1
  let px(v) = x0 + (x1 - x0) * v
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.6pt + black)
    draw.content(P(px(v), y1 + 44), text(size: 16pt)[#v], anchor: "center")
  }
  draw.content(P(x0 - 70, (y0 + y1) / 2), text(size: 17pt, rot(-90deg, reflow: true)[Frequency]), anchor: "center")
  draw.content(P((x0 + x1) / 2, y1 + 128), text(size: 17pt)[#xlab], anchor: "center")
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1536, 960), fill: white, stroke: none)
  panel(170, 650, 252, 742, "显著检验：28", "P 值 t 检验", (53, 44, 55, 46, 49, 56, 45, 42, 53, 57))
  panel(880, 1350, 252, 742, "显著检验：8", "P 值修正 t 检验", (31, 55, 54, 57, 51, 51, 52, 45, 50, 54))
})
