// =====================================================================
//  图 ch13_fig01 —— 棋盘/路径决策示意：从 Start 到 end 的多条分叉路径
//  黑色六边形格点构成蛇形上升路径，途中分叉出黄色、红色、蓝色棋子，
//  橙色大弯箭头指向下方另一起点路径
//  原图：figures/ch13_fig01.png（685×742）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 742, wcm: 13.0)
#let (P, rect, circle, txt, ln, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.u)
#set page(width: 13.0cm, height: 742 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

// 倾斜六边形格点（黑色）
#let hex(cx, cy, r, fill: rgb("#151515")) = {
  let pts = ()
  for a in range(6) {
    let ang = a * 60deg + 30deg
    pts.push((cx + r * calc.cos(ang), cy + r * calc.sin(ang) * 0.62))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: st(rgb("#404040"), 0.7pt))
}

// 棋子（圆头 + 锥形身）
#let token(x, y, col) = {
  draw.line(P(x - 8, y + 16), P(x, y - 2), P(x + 8, y + 16), close: true, fill: col, stroke: st(rgb("#333333"), 0.8pt))
  circle(x, y - 8, 8, fill: col, stroke: st(rgb("#333333"), 0.8pt))
}

#context canvas({
  draw.rect(P(0, 0), P(685, 742), fill: white, stroke: none)

  // 主路径 1：自右上向左下再折向右下
  // 形成一个闭环蛇形，黑色格点沿路径排列
  let path1 = ((536, 28), (500, 58), (454, 88), (500, 118), (454, 150), (500, 180), (454, 212),
    (500, 244), (456, 276), (500, 306), (454, 340), (416, 376), (380, 420), (342, 452), (300, 450),
    (260, 430), (225, 472), (186, 510), (164, 548), (130, 580), (92, 600), (50, 630), (20, 652))
  for (x, y) in path1 { hex(x, y, 23) }

  // 下端延伸路径（左下角）
  for (x, y) in ((40, 698), (82, 682), (124, 666), (160, 648)) { hex(x, y, 23) }

  // 起点与终点绿色标签
  rect(45, 660, 238, 738, fill: rgb("#188a48"), stroke: st(rgb("#0c5a2c"), 1.4pt))
  txt(140, 698, [开始], size: 30pt, fill: rgb("#0a2a14"), weight: "bold")
  rect(480, 4, 600, 54, fill: rgb("#188a48"), stroke: st(rgb("#0c5a2c"), 1.4pt))
  txt(540, 27, [结束], size: 24pt, fill: rgb("#0a2a14"), weight: "bold")

  // 棋子（黄、红、蓝）
  token(320, 336, rgb("#f0e020"))
  token(516, 176, rgb("#e02040"))
  token(466, 306, rgb("#2050c8"))

  // 橙色粗弯箭头（从右上绕到下方）
  let arrow-pts = ((470, 220), (530, 260), (560, 340), (540, 450), (500, 540), (470, 600))
  draw.line(..arrow-pts.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#f0a020"), 26pt), smooth: true, mark: (end: "stealth", scale: 1.8, fill: rgb("#f0a020")))
})