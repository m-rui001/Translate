// 图 12.17 高成就者与低成就者之差的过程图（红=负、蓝=正）
// 边先绘制、节点圆与标签后绘制，避免节点文字被边线遮压；画布加高以完整容纳 Practicals 节点。
#set page(width: 400pt, height: 316.36pt, margin: 0pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw
#let S = 400.0 / 923
#let P(x, y) = (x * S * 1pt, -y * S * 1pt)
#let F(n) = n * S * 1pt
#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(923, 730), fill: white, stroke: none)

  let edges = (
    (805, 241, 668, 602, "#d73027", "-0.12", 736.5, 413.5),
    (76, 354, 475, 350, "#d73027", "-0.08", 275.5, 344.0),
    (232, 104, 475, 350, "#4575b4", "0.08", 353.5, 219.0),
    (404, 487, 475, 350, "#4575b4", "0.06", 439.5, 410.5),
    (76, 354, 475, 350, "#d73027", "-0.06", 275.5, 356.0),
    (198, 552, 404, 487, "#4575b4", "0.1", 301.0, 511.5),
    (304, 274, 668, 602, "#4575b4", "0.07", 486.0, 430.0),
    (232, 104, 668, 602, "#d73027", "-0.07", 450.0, 345.0),
  )
  for (x1, y1, x2, y2, col, lab, lx, ly) in edges {
    draw.line(P(x1, y1), P(x2, y2), stroke: 1.1pt + rgb(col), mark: (end: "triangle", fill: black, scale: 0.55))
  }

  let nodes = (
    (232, 104, "#fae462", "理论"),
    (468, 89, "#d9d9d9", "学习分析类型"),
    (648, 130, "#fdb462", "常规"),
    (805, 241, "#8dd3c7", "应用"),
    (475, 350, "#bebada", "课程浏览"),
    (760, 433, "#80b1d3", "反馈"),
    (668, 602, "#ffffb3", "作业"),
    (404, 487, "#b3de69", "小组作业"),
    (198, 552, "#ccebc5", "社交"),
    (76, 354, "#fb8072", "伦理"),
    (304, 274, "#fccde5", "说明"),
    (455, 686, "#bc80bd", "实践"),
  )
  for (x1, y1, x2, y2, col, lab, lx, ly) in edges {
    draw.content(P(lx, ly), anchor: "center",
      box(fill: white, inset: 0.4pt, radius: 1pt, text(size: F(11.5), fill: rgb(col))[#lab]))
  }
  for (x, y, col, lab) in nodes {
    draw.circle(P(x, y), radius: F(42), fill: rgb(col), stroke: 0.8pt + black)
    draw.content(P(x, y), text(size: F(11.5), fill: black)[#lab], anchor: "center")
  }
})
