// =====================================================================
// p24_f2 —— (25, 63, 122, 97, 'Morocco') 国家旅游局推文关键主题网络（CeTZ 手工重绘）
// 原图：pipeline_typst/tourismict/figures/p24_f2.png（952×384 px）
// 根节点 (25, 63, 122, 97, 'Morocco') 下方 4 行主题框；每框含灰色立体左边、绿色菱形图标与英文主题；
// 红色点线为根节点与各主题之间的层级/共现连接。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 952×384，宽 14.5 cm
#let u = 14.5 / 952
#set page(width: 14.5cm, height: 384 * u * 1cm, margin: 0pt)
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
  draw.rect(P(0, 0), P(952, 384), fill: white, stroke: none)

  // 根节点
  rootbox(25, 63, 122, 97, "Morocco")

  // 红色点线主总线（左侧多股竖线 + 各行横线 + 向下分支）
  let rows = (
    (("paradise", 85, 137, 172, 171), ("mountain", 209, 137, 312, 171), ("beaches", 335, 137, 432, 171), ("Souk", 450, 137, 555, 171), ("suitcase", 557, 137, 653, 171), ("lovers", 670, 137, 767, 171), ("epic", 785, 137, 877, 171)),
    (("peaceful", 85, 203, 187, 238), ("Architecture", 209, 203, 327, 238), ("history", 335, 203, 437, 238), ("experience", 450, 203, 575, 238), ("breakfast", 595, 203, 695, 238), ("desert", 712, 203, 812, 238), ("Scenes", 821, 203, 922, 238)),
    (("leather", 85, 270, 183, 303), ("aesthetics", 200, 270, 312, 303), ("city", 327, 270, 420, 303), ("Tannery", 423, 270, 527, 303), ("dying", 539, 270, 639, 303), ("lover", 650, 270, 740, 303), ("breathless", 750, 270, 853, 303)),
    (("Mosque", 85, 335, 192, 370), ("designs", 200, 335, 307, 370), ("destination", 322, 335, 437, 370), ("dinner", 453, 335, 547, 370), ("recipe", 562, 335, 659, 370), ("fish", 670, 335, 740, 370), ("starving", 757, 335, 863, 370)),
  )

  // 左侧多股点线竖干
  for k in range(9) {
    let bx = 22 + k * 4.2
    draw.line(P(bx, 97), P(bx, 370 - 8),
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
    let rootx = (25 + 122) / 2
    draw.bezier(P(rootx, 97), P(row.at(0).at(1), ytop - 4),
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
