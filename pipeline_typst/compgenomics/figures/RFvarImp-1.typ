// 随机森林变量重要性棒棒糖图（Importance 由高到低）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 185
  let x1 = 900
  let y0 = 92
  let y1 = 830
  // 数据：基因与重要性
  let genes = ("AQP5", "NSUN7", "TIMP1", "RARRES2", "FERMT1", "EMP3", "SH2D4A", "EVC2", "PDPN", "VAV3")
  let vals = (99.3, 81.2, 72.1, 62.6, 56.5, 52.2, 50.2, 45.6, 42.6, 41.2)
  let px(v) = x0 + (x1 - x0) * (v - 36) / 69
  let n = genes.len()
  let ry(i) = y0 + (y1 - y0) * (i + 0.55) / n
  // 坐标框
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.0pt + black)
  // 水平棒与蓝点
  for (i, g) in genes.enumerate() {
    let yy = ry(i)
    draw.line(P(x0, yy), P(px(vals.at(i)), yy), stroke: 0.9pt + black)
    draw.circle(P(px(vals.at(i)), yy), radius: 5.5 * u, fill: rgb("#2a6fe0"), stroke: none)
    draw.content(P(x0 - 12, yy), text(size: 12pt)[#g], anchor: "east")
  }
  // x 轴（底部与顶部刻度）
  for v in (40, 50, 60, 70, 80, 90, 100) {
    draw.line(P(px(v), y1), P(px(v), y1 + 8), stroke: 1.0pt + black)
    draw.line(P(px(v), y0), P(px(v), y0 - 8), stroke: 1.0pt + black)
    draw.content(P(px(v), y1 + 26), text(size: 12pt)[#v], anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 922), text(size: 14pt)[Importance], anchor: "center")
})
