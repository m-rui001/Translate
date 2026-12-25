// 原图 p298_x1005.jpeg：Concept Mapper 工具界面（概念图编辑截图重绘）
#set page(width: 11cm, height: 11 * 538 / 443 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8pt, fill: luma(50))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 443
#let H = 538
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)

#let blue = rgb("#504c9c")
#let bar-blue = rgb("#4d4da0")
#let node(x0, y0, x1, y1, t) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 2 * u, fill: blue, stroke: none)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 8.4pt, weight: "bold", fill: white, t), anchor: "center")
}
// 工具栏图标（简化矢量）
#let tool(x, y, body) = {
  draw.content(P(x, y), body, anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶栏
  draw.rect(P(0, 0), P(W, 27), fill: bar-blue, stroke: none)
  draw.content(P(6, 13), text(size: 10.8pt, weight: "bold", fill: white, "概念图工具"), anchor: "west")

  // 左侧灰色工具栏
  draw.rect(P(0, 27), P(32, H), fill: rgb("#eeeeee"), stroke: none)
  // 橡皮（倾斜四边形）
  draw.line(P(6, 52), P(18, 43), P(25, 48), P(13, 57), close: true, fill: blue, stroke: none)
  draw.line(P(9, 56), P(22, 48), stroke: 1.2pt + white)
  // 撤销 / 重做（开口圆弧 + 箭头）
  let arc-pts(cx, cy, r, a0, a1, n: 24) = range(0, n + 1).map(i => {
    let t = (a0 + (a1 - a0) * i / n) * 1deg
    P(cx + r * calc.cos(t), cy + r * calc.sin(t))
  })
  draw.line(..arc-pts(16, 98, 9, 40, 320), stroke: 2.2pt + blue)
  draw.line(P(8, 88), P(8, 97), P(16, 94), stroke: 2.2pt + blue)
  draw.line(..arc-pts(16, 142, 9, 40, 320), stroke: 2.2pt + luma(150))
  draw.line(P(24, 132), P(24, 141), P(16, 138), stroke: 2.2pt + luma(150))
  // 箭头、靶心、魔棒、问号
  draw.line(P(8, 207), P(27, 207), stroke: 2.2pt + blue, mark: (end: "stealth", scale: 0.7, fill: blue))
  draw.circle(P(16, 251), radius: 10 * u, stroke: 1.8pt + blue)
  draw.circle(P(16, 251), radius: 5 * u, stroke: 1.6pt + blue)
  draw.circle(P(16, 251), radius: 1.5 * u, fill: blue, stroke: none)
  draw.line(P(10, 305), P(26, 289), stroke: 2.2pt + blue)
  for (dx, dy) in ((-5, -8), (0, -10), (6, -7), (-7, -2)) {
    draw.line(P(24 + dx, 286 + dy), P(25 + dx, 285 + dy), stroke: 1.4pt + blue)
  }
  draw.content(P(16, 348), text(size: 14pt, weight: "bold", fill: blue, "?"), anchor: "center")

  // 概念图：atom → proton → charge
  node(134, 144, 182, 170, "原子")
  node(318, 231, 374, 257, "质子")

  // 连线与关系标签（白色底衬）
  draw.line(P(182, 168), P(310, 228), stroke: 1pt + luma(30), mark: (end: "stealth", scale: 0.65, fill: luma(20)))
  draw.rect(P(210, 191), P(294, 213), fill: white, stroke: none)
  draw.content(P(252, 202), text(size: 9.6pt, fill: luma(45), "由…组成"), anchor: "center")
  // 正在编辑的节点：连线接向编辑框
  draw.bezier(P(331, 257), P(198, 330), P(300, 300), P(240, 322), stroke: 1pt + luma(30), mark: (end: "stealth", scale: 0.55, fill: luma(20)))
  draw.rect(P(240, 292), P(282, 310), fill: white, stroke: none)
  draw.content(P(261, 301), text(size: 9.6pt, fill: luma(45), "具有"), anchor: "center")

  // 节点编辑框（蓝框 + 铅笔/垃圾桶 + 文本光标）
  draw.rect(P(98, 325), P(256, 365), fill: white, stroke: 1.4pt + rgb("#7aa7e0"))
  node(148, 337, 205, 364, "电荷")
  // 铅笔图标
  draw.line(P(114, 352), P(121, 338), P(126, 341), P(118, 354), P(113, 355), close: true, fill: blue, stroke: none)
  // 垃圾桶图标
  draw.rect(P(239, 341), P(252, 352), fill: none, stroke: 1.2pt + blue)
  draw.line(P(237, 339), P(254, 339), stroke: 1.2pt + blue)
  draw.line(P(243, 336), P(248, 336), stroke: 1.2pt + blue)
  draw.line(P(204, 339), P(204, 352), stroke: 1pt + luma(30))

  // 下拉候选列表
  draw.rect(P(70, 367), P(288, 514), radius: 3 * u, fill: white, stroke: 0.8pt + luma(190))
  let opts = ("中子", "电子", "核", "质量", "原子序数")
  for (i, o) in opts.enumerate() {
    draw.content(P(179, 386 + i * 28), text(size: 9.4pt, fill: luma(120), o), anchor: "center")
  }
})
