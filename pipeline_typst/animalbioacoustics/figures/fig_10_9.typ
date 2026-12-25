// 图 10.9 极限法（Method of Limits）测量阈值示例表：刺激级 40→15 dB，每次试验记录 Y/N，三次交点平均得阈值 24.5 dB
#set page(width: 11.5cm, height: 9.48cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 563
#let H = 464
#let u = 11.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(280, 16), anchor: "center", text(size: 11pt, fill: ink)[极限法])
  // 表格：行标签 6 级 + Block1..5；列 1..5
  let x0 = 72
  let y0 = 34
  let cw = 68
  let rh = 38
  let levels = ("40", "35", "30", "25", "20", "15")
  // 表头
  draw.rect(P(x0, y0), P(x0 + 100, y0 + 60), fill: white, stroke: 1.4pt + ink)
  draw.content(P(x0 + 50, y0 + 18), anchor: "center", text(size: 8.6pt, fill: ink)[刺激])
  draw.content(P(x0 + 50, y0 + 40), anchor: "center", text(size: 8.6pt, fill: ink)[声级])
  draw.rect(P(x0 + 100, y0), P(x0 + 100 + 5 * cw, y0 + 60), fill: white, stroke: 1.4pt + ink)
  for j in range(0, 5) {
    let x = x0 + 100 + j * cw
    draw.line(P(x, y0), P(x, y0 + 60), stroke: 0.7pt + ink)
    if j > 0 { draw.line(P(x, y0 + 24), P(x, y0 + 60), stroke: 0.7pt + ink) }
    draw.content(P(x + cw / 2, y0 + 42), anchor: "center", text(size: 9pt, fill: ink)[#(j + 1)])
  }
  for j in range(1, 5) {
    draw.content(P(x0 + 100 + j * cw + cw / 2, y0 + 13), anchor: "center", text(size: 8.6pt, fill: ink)[组 #(j + 1)])
  }
  // 行
  for (i, lv) in levels.enumerate() {
    let y = y0 + 60 + i * rh
    draw.rect(P(x0, y), P(x0 + 100, y + rh), fill: white, stroke: 0.8pt + ink)
    draw.content(P(x0 + 50, y + rh / 2), anchor: "center", text(size: 9pt, fill: ink)[#lv])
    for j in range(0, 5) {
      draw.rect(P(x0 + 100 + j * cw, y), P(x0 + 100 + (j + 1) * cw, y + rh), fill: white, stroke: 0.8pt + ink)
    }
  }
  // 填入 Y/N：各行 (行索引, 列索引, 文本)
  let cells = (
    (0, 0, "Y"), (0, 2, "Y"), (0, 4, "Y"),
    (1, 0, "Y"), (1, 1, "Y"), (1, 3, "Y"), (1, 4, "Y"),
    (2, 0, "Y"), (2, 1, "Y"), (2, 2, "Y"), (2, 3, "Y"), (2, 4, "Y"),
    (3, 0, "N"), (3, 1, "N"), (3, 2, "N"), (3, 3, "N"), (3, 4, "N"),
    (4, 0, "N"), (4, 1, "N"), (4, 2, "N"), (4, 3, "N"), (4, 4, "N"),
    (5, 0, "N"), (5, 1, "N"), (5, 2, "N"), (5, 3, "N"), (5, 4, "N"),
  )
  for (r, c, t) in cells {
    let cx = x0 + 100 + c * cw + cw / 2
    let cy = y0 + 60 + r * rh + rh / 2
    draw.content(P(cx, cy), anchor: "center", text(size: 9.4pt, fill: ink)[#t])
  }
  // 红色水平/垂直块边界线（阈值区域）
  draw.line(P(x0 + 100, y0 + 60 + 3 * rh + rh / 2), P(x0 + 100 + 2 * cw, y0 + 60 + 3 * rh + rh / 2), stroke: 1.2pt + rgb("#c02020"))
  draw.line(P(x0 + 100 + 2 * cw, y0 + 60 + 2 * rh), P(x0 + 100 + 2 * cw, y0 + 60 + 4 * rh), stroke: 1.2pt + rgb("#c02020"))
  // 底部阈值行
  let by = y0 + 60 + 6 * rh + 10
  draw.content(P(x0 + 100 + cw * 0.5, by), anchor: "center", text(size: 9pt, fill: ink)[22.5])
  draw.content(P(x0 + 100 + cw * 1.5, by), anchor: "center", text(size: 9pt, fill: ink)[27.5])
  draw.content(P(x0 + 100 + cw * 2.5, by), anchor: "center", text(size: 9pt, fill: ink)[22.5])
  draw.content(P(x0 + 100 + cw * 3.5, by), anchor: "center", text(size: 9pt, fill: ink)[27.5])
  draw.content(P(x0 + 100 + cw * 4.5, by), anchor: "center", text(size: 9pt, fill: ink)[22.5])
  // 图例说明
  draw.rect(P(14, 428), P(120, 452), fill: white, stroke: 0.9pt + ink)
  draw.content(P(67, 440), anchor: "center", text(size: 8.4pt, fill: ink)[Y = “是”反应])
  draw.rect(P(126, 428), P(250, 452), fill: white, stroke: 0.9pt + ink)
  draw.content(P(188, 440), anchor: "center", text(size: 8.4pt, fill: ink)[N = “否”反应])
})
