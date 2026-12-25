// =====================================================================
// p24_f4 —— (25, 62, 102, 93, 'Kenya') 国家旅游局推文关键主题网络（CeTZ 手工重绘）
// 原图：pipeline_typst/tourismict/figures/p24_f4.png（920×436 px）
// 根节点 (25, 62, 102, 93, 'Kenya') 下方 4 行主题框；每框含灰色立体左边、绿色菱形图标与英文主题；
// 红色点线为根节点与各主题之间的层级/共现连接。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 920×436，宽 14.5 cm
#let u = 14.5 / 920
#set page(width: 14.5cm, height: 436 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.6pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#2b2b2b")
#let boxline = rgb("#6e6e6e")
#let green = rgb("#7ac142")
#let red = rgb("#e06666")

// 主题框：左缘双竖线（立体效果）+ 绿色菱形 + 标签
#let topic(x1, y1, x2, y2, label) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 0.9pt + boxline)
  draw.line(P(x1 + 3.5, y1), P(x1 + 3.5, y2), stroke: 0.8pt + boxline)
  // 绿色菱形
  let dx = x1 + 12
  let cy = (y1 + y2) / 2
  draw.line(P(dx, cy - 5), P(dx + 5, cy), P(dx, cy + 5), P(dx - 5, cy), close: true,
    fill: white, stroke: 1.1pt + green)
  draw.content(P(dx + 9, cy), anchor: "west", text(size: 6.6pt, fill: ink, label))
}

// 根节点框（双层顶边）
#let rootbox(x1, y1, x2, y2, label) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 1.0pt + boxline)
  draw.line(P(x1, y1 + 4), P(x2, y1 + 4), stroke: 0.7pt + boxline)
  let dx = x1 + 12
  let cy = (y1 + y2) / 2 + 2
  draw.line(P(dx, cy - 5), P(dx + 5, cy), P(dx, cy + 5), P(dx - 5, cy), close: true,
    fill: white, stroke: 1.1pt + green)
  draw.content(P(dx + 9, cy), anchor: "west", text(size: 6.8pt, fill: ink, label))
}

#context canvas({
  draw.rect(P(0, 0), P(920, 436), fill: white, stroke: none)

  // 根节点
  rootbox(25, 62, 102, 93, "Kenya")

  // 红色点线主总线（左侧多股竖线 + 各行横线 + 向下分支）
  let rows = (
    (("destination", 80, 135, 190, 167), ("economy", 210, 135, 327, 167), ("Maasai Mara", 333, 135, 462, 167), ("Amboseli National Park", 470, 135, 653, 167), ("Dances", 675, 135, 770, 167), ("handicrafts", 785, 135, 892, 167)),
    (("Turkana", 80, 199, 185, 231), ("Lamu", 195, 199, 287, 231), ("Wildebeest", 293, 199, 415, 231), ("games", 424, 199, 525, 231), ("culture", 532, 199, 632, 231), ("food", 638, 199, 727, 231)),
    (("hospitality", 80, 263, 200, 295), ("location", 203, 263, 323, 295), ("pleasure", 327, 263, 437, 295), ("market", 440, 263, 537, 295), ("Safari", 545, 263, 645, 295), ("wild", 651, 263, 737, 295)),
    (("wildlife", 80, 327, 185, 359), ("flight", 193, 327, 290, 359), ("events", 297, 327, 395, 359), ("Scenes", 402, 327, 503, 359), ("Savannah", 511, 327, 620, 359), ("enjoyment", 627, 327, 730, 359)),
    (("mountains", 80, 392, 203, 425), ("experience", 207, 392, 313, 425), ("nature", 327, 392, 440, 425), ("adventure", 447, 392, 553, 425), ("women", 560, 392, 657, 425), ("dance", 662, 392, 753, 425)),
  )

  // 左侧多股点线竖干
  for k in range(9) {
    let bx = 22 + k * 4.2
    draw.line(P(bx, 93), P(bx, 425 - 8),
      stroke: (paint: red, thickness: 0.9pt, dash: "dotted"))
  }
  // 每行：顶部横线 + 向下分支 + 主题框
  for (ri, row) in rows.enumerate() {
    let ytop = row.at(0).at(2)
    let ybot = row.at(0).at(4)
    let yy = ytop - 10
    // 行横线（两股平行点线，模拟共现成束）
    draw.line(P(20, yy), P(row.at(row.len() - 1).at(4), yy),
      stroke: (paint: red, thickness: 0.9pt, dash: "dotted"))
    draw.line(P(20, yy + 4), P(row.at(row.len() - 1).at(4), yy + 4),
      stroke: (paint: red, thickness: 0.7pt, dash: "dotted"))
    // 由根节点底部向各行的斜向点线
    let rootx = (25 + 102) / 2
    draw.bezier(P(rootx, 93), P(row.at(0).at(1), ytop - 4),
      P(rootx - 40, 120), P(row.at(0).at(1) - 20, ytop - 30),
      stroke: (paint: red, thickness: 0.7pt, dash: "dotted"))
    for (label, x1, yy1, x2, yy2) in row {
      // 向下分支点线
      let cx = (x1 + x2) / 2
      draw.line(P(cx, yy), P(cx, yy1), stroke: (paint: red, thickness: 0.8pt, dash: "dotted"))
      draw.bezier(P(100, yy), P(x1 + 4, yy1),
        P(110, yy + 12), P(x1 - 8, yy1 - 12),
        stroke: (paint: red, thickness: 0.6pt, dash: "dotted"))
      topic(x1, yy1, x2, yy2, label)
    }
  }
})
