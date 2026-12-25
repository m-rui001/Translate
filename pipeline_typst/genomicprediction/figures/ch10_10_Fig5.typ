// 图 10.5：不同前馈拓扑（a–f）
#import "../fig_common.typ": *
#let W = 1382
#let H = 1380
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 六个面板：2 列 × 3 行
  let panels = (
    (30, 20, 660, 430, "a) 单层，单变量输出", (2, 1), 0.1),
    (700, 20, 1360, 430, "b) 单层，多变量输出", (2, 3), 0.1),
    (30, 480, 660, 900, "c) 三层，单变量输出", (4, 5, 4, 1), 0.1),
    (700, 480, 1360, 900, "d) 三层，多变量输出", (4, 5, 4, 3), 0.1),
    (30, 950, 660, 1370, "e) 四层，单变量输出", (4, 5, 5, 4, 1), 0.1),
    (700, 950, 1360, 1370, "f) 四层，多变量输出", (4, 5, 5, 4, 3), 0.1),
  )
  for (x1, y1, x2, y2, lab, cols, _) in panels {
    rect(P, x1, y1, x2, y2, fill: white, stroke: black, w: 1.2pt)
    draw.content(P((x1 + x2) / 2, y2 - 34), text(font: sans-font, size: 13pt, lab), anchor: "center", padding: 0pt)
    let n = cols.len()
    let dx = (x2 - x1 - 110) / (n - 1)
    draw-net(P, u, x1 + 55, (y1 + y2 - 40) / 2, cols, dx: dx, dy: 52, r: 15, w: 0.6pt)
  }
})
