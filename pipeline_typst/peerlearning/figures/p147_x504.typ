// 原图 p147_x504.jpeg：同伴受评者选择教学情境的树模型（分类树，SPSS 样式）
#set page(width: 15cm, height: 15 * 471 / 679 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 7.2pt, fill: black)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 679
#let H = 471
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let c-blue = rgb("#4a90d9")
#let c-teal = rgb("#1f6b6b")
#let row-bg = rgb("#edf2f8")

// 单个节点表：x0..x1，y0..y1；rows 为 (是否选中, %, n, 行背景)
#let node(x0, y0, x1, y1, name, rows, tot-pct, tot-n, minus: false) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.7pt + luma(120))
  draw.content(P((x0 + x1) / 2, y0 + 8), text(size: 7.6pt, fill: luma(25), name), anchor: "center")
  // 表头
  draw.content(P(x0 + 9, y0 + 20), text(size: 6.2pt, fill: luma(20), "类别"), anchor: "west")
  draw.content(P(x0 + 130, y0 + 20), text(size: 6.2pt, fill: luma(20), "%"), anchor: "center")
  draw.content(P(x1 - 10, y0 + 20), text(size: 6.2pt, fill: luma(20), "n"), anchor: "east")
  draw.line(P(x0 + 8, y0 + 25), P(x1 - 8, y0 + 25), stroke: 0.5pt + luma(110))
  // 两行分类
  for (i, r) in rows.enumerate() {
    let y = y0 + 34 + i * 12
    if r.at(4) { draw.rect(P(x0 + 2, y - 6), P(x1 - 2, y + 6), fill: row-bg, stroke: none) }
    draw.rect(P(x0 + 8, y - 4), P(x0 + 14, y + 2), fill: if r.at(0) { c-blue } else { c-teal }, stroke: none)
    draw.content(P(x0 + 15, y), text(size: 5.6pt, fill: luma(20), r.at(1)), anchor: "west")
    draw.content(P(x0 + 130, y), text(size: 5.8pt, fill: luma(20), r.at(2)), anchor: "center")
    draw.content(P(x1 - 6, y), text(size: 5.8pt, fill: luma(20), r.at(3)), anchor: "east")
  }
  // 合计行
  let ty = y0 + 59
  draw.line(P(x0 + 8, ty - 7), P(x1 - 8, ty - 7), stroke: 0.5pt + luma(110))
  draw.content(P(x0 + 16, ty + 1), text(size: 6.2pt, fill: luma(20), "总计"), anchor: "west")
  draw.content(P(x0 + 130, ty + 1), text(size: 5.8pt, fill: luma(20), tot-pct), anchor: "center")
  draw.content(P(x1 - 6, ty + 1), text(size: 5.8pt, fill: luma(20), tot-n), anchor: "east")
  if minus {
    draw.rect(P(x1 - 16, y1), P(x1, y1 + 13), fill: white, stroke: 0.7pt + luma(120))
    draw.line(P(x1 - 11, y1 + 6.5), P(x1 - 5, y1 + 6.5), stroke: 0.8pt + luma(40))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标题
  draw.content(P(341, 8), text(size: 7.8pt, fill: luma(20), "情境选择"), anchor: "center")

  // 左上图例（虚线框）
  draw.rect(P(0, 65), P(154, 106), fill: white, stroke: (paint: luma(60), thickness: 0.9pt, dash: (4pt, 3pt)))
  draw.rect(P(7, 73), P(13, 79), fill: c-blue, stroke: none)
  draw.content(P(17, 76), text(size: 7.6pt, fill: luma(20), "未选择情境"), anchor: "west")
  draw.rect(P(7, 90), P(13, 96), fill: c-teal, stroke: none)
  draw.content(P(17, 93), text(size: 7.6pt, fill: luma(20), "已选择情境"), anchor: "west")

  // 根节点
  node(252, 31, 452, 107, "节点 0", (
    (true, "未选择情境", "72.0", "18", true),
    (false, "已选择情境", "28.0", "7", false),
  ), "100.0", "25", minus: true)

  // 第一层分裂
  draw.line(P(352, 107), P(352, 163), stroke: 0.6pt + luma(60))
  draw.rect(P(262, 121), P(442, 133), fill: white, stroke: none)
  draw.content(P(352, 127), text(size: 7.4pt, fill: luma(20), "徽章_情境"), anchor: "center")
  draw.rect(P(238, 137), P(466, 149), fill: white, stroke: none)
  draw.content(P(352, 143), text(size: 7.2pt, fill: luma(20), "校正 P 值=0.003，卡方=9.095，自由度=1"), anchor: "center")
  draw.line(P(234, 163), P(470, 163), stroke: 0.6pt + luma(60))
  draw.line(P(234, 163), P(234, 211), stroke: 0.6pt + luma(60))
  draw.line(P(470, 163), P(470, 211), stroke: 0.6pt + luma(60))
  draw.content(P(234, 190), text(size: 7.4pt, fill: luma(20), "0.000"), anchor: "center")
  draw.content(P(470, 190), text(size: 7.4pt, fill: luma(20), "1.000"), anchor: "center")

  // 第二层节点
  node(134, 211, 334, 287, "节点 1", (
    (true, "未选择情境", "88.9", "16", true),
    (false, "已选择情境", "11.1", "2", false),
  ), "72.0", "18")
  node(370, 211, 570, 287, "节点 2", (
    (true, "未选择情境", "28.6", "2", true),
    (false, "已选择情境", "71.4", "5", false),
  ), "28.0", "7", minus: true)

  // 第二层分裂
  draw.line(P(470, 287), P(470, 355), stroke: 0.6pt + luma(60))
  draw.rect(P(382, 305), P(558, 317), fill: white, stroke: none)
  draw.content(P(470, 311), text(size: 7.4pt, fill: luma(20), "专家评分总分差"), anchor: "center")
  draw.rect(P(354, 321), P(586, 333), fill: white, stroke: none)
  draw.content(P(470, 327), text(size: 7.2pt, fill: luma(20), "校正 P 值=0.024，卡方=7.000，自由度=1"), anchor: "center")
  draw.line(P(360, 355), P(578, 355), stroke: 0.6pt + luma(60))
  draw.line(P(360, 355), P(360, 391), stroke: 0.6pt + luma(60))
  draw.line(P(578, 355), P(578, 391), stroke: 0.6pt + luma(60))
  draw.content(P(360, 372), text(size: 7.4pt, fill: luma(20), "<= 1.000"), anchor: "center")
  draw.content(P(578, 372), text(size: 7.4pt, fill: luma(20), "> 1.000"), anchor: "center")

  // 叶节点
  node(260, 391, 460, 467, "节点 3", (
    (true, "未选择情境", "100.0", "2", true),
    (false, "已选择情境", "0.0", "0", false),
  ), "8.0", "2")
  node(476, 391, 676, 467, "节点 4", (
    (true, "未选择情境", "0.0", "0", true),
    (false, "已选择情境", "100.0", "5", false),
  ), "20.0", "5")
})
