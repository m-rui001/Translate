// 单个箱线图及四分位数标注（base R graphics 风格，灰色箱体）。原图 960×979。
#set page(width: 12cm, height: 12.237cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 979), fill: white, stroke: none)
  let x0 = 158
  let x1 = 878
  let y0 = 155
  let y1 = 780
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.6pt + black)
  // 数据坐标 x 5.4..6.6
  let px(v) = x0 + (x1 - x0) * (v - 5.35) / 1.3
  // 箱线位置（y 方向居中）
  let cy = (y0 + y1) / 2
  let bh = 200
  // 须：5.425 到 6.58，虚线
  draw.line(P(px(5.425), cy), P(px(5.73), cy), stroke: (paint: black, thickness: 1.8pt, dash: "dashed"))
  draw.line(P(px(6.27), cy), P(px(6.58), cy), stroke: (paint: black, thickness: 1.8pt, dash: "dashed"))
  draw.line(P(px(5.425), cy - 95), P(px(5.425), cy + 95), stroke: 1.8pt + black)
  draw.line(P(px(6.58), cy - 95), P(px(6.58), cy + 95), stroke: 1.8pt + black)
  // 灰色箱体
  draw.rect(P(px(5.73), cy - bh / 2), P(px(6.27), cy + bh / 2), fill: rgb("#cccccc"), stroke: 1.8pt + black)
  // 中位线（粗黑）
  draw.line(P(px(5.87), cy - bh / 2), P(px(5.87), cy + bh / 2), stroke: 5.4pt + black)
  // 四分位数标注
  draw.content(P(px(5.62), y0 + 220), text(size: 7.4pt)[第 25 百分位数], anchor: "center")
  draw.content(P(px(6.16), y0 + 220), text(size: 7.4pt)[第 75 百分位数], anchor: "center")
  // x 轴刻度
  for v in (5.4, 5.6, 5.8, 6.0, 6.2, 6.4, 6.6) {
    draw.line(P(px(v), y1), P(px(v), y1 + 22), stroke: 1.8pt + black)
    draw.content(P(px(v), y1 + 58), text(size: 7.8pt)[#v], anchor: "center")
  }
})
