// =====================================================================
// 图 22.3 —— 电力市场供给侧“优先顺序”曲线与不同时段需求曲线
// 原图：fig_22_22_3.png（754×395 px）
// 说明：灰色阶梯为 Supply 'merit-order' curve（Nuclear→Coal→Gas→Oil）；
//       三条斜线为一天中不同时段的需求曲线，交点给出三个均衡价格；
//       水平/垂直虚线标出均衡价格与装机容量（Installed capacity）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 754
#let H0 = 395
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

// 坐标轴箭头辅助
#let arrow-head(x, y, dx, dy) = {
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(
    P(x, y), P(x - ux * 11 - uy * 5, y - uy * 11 + ux * 5),
    P(x - ux * 11 + uy * 5, y - uy * 11 - ux * 5), close: true, fill: black, stroke: none)
}

// 供给阶梯曲线关键点（像素坐标）
#let step-pts = (
  (55, 282), (112, 282), (112, 262), (168, 262), (168, 242), (200, 242),
  (200, 235), (308, 235), (308, 212), (370, 212), (370, 185), (455, 185),
  (455, 150), (512, 150), (512, 120), (565, 120), (565, 100), (620, 100),
)
// 三条需求曲线（斜线）
#let d1 = ((140, 42), (228, 250))
#let d2 = ((250, 42), (342, 250))
#let d3 = ((400, 42), (492, 250))
// 三个均衡点
#let eq = ((224, 235), (340, 180), (500, 120))

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(55, 360), P(55, 16), stroke: (paint: black, thickness: 1pt))
  arrow-head(55, 12, 0, -1)
  draw.line(P(55, 360), P(640, 360), stroke: (paint: black, thickness: 1pt))
  arrow-head(646, 360, 1, 0)
  txt(105, 15, "价格", size: 8.5pt, anchor: "west")
  txt(645, 300, "数量", size: 8.5pt, anchor: "west")

  // 标题说明
  txt(300, 28, "不同时段的需求曲线", size: 8.5pt)
  txt(300, 50, "（年内）", size: 8pt)
  txt(395, 92, "供给“边际成本排序”曲线", size: 8.5pt, anchor: "west")

  // 供给阶梯曲线（灰色）
  draw.line(..step-pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#7F7F7F"), thickness: 1.1pt))

  // 三条需求曲线
  draw.line(P(d1.at(0).at(0), d1.at(0).at(1)), P(d1.at(1).at(0), d1.at(1).at(1)), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(d2.at(0).at(0), d2.at(0).at(1)), P(d2.at(1).at(0), d2.at(1).at(1)), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(d3.at(0).at(0), d3.at(0).at(1)), P(d3.at(1).at(0), d3.at(1).at(1)), stroke: (paint: black, thickness: 1.2pt))

  // 均衡点（黑圆点）
  for (x, y) in eq {
    draw.circle(P(x, y), radius: 4.5 * u * 1cm, fill: black, stroke: none)
  }

  // 均衡价格水平虚线
  for (x, y) in eq {
    draw.line(P(55, y), P(x, y), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  }
  // 最右侧均衡点向下到装机容量
  draw.line(P(500, 120), P(500, 360), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  txt(500, 392, "装机容量", size: 8.5pt)

  // 左侧三组 Equilibrium Price 标注
  for (y, y1, y2) in ((120, 100, 124), (180, 160, 184), (235, 215, 239)) {
    txt(45, y1, "均衡", size: 8.5pt, anchor: "east")
    txt(45, y2, "价格", size: 8.5pt, anchor: "east")
  }

  // 各电源标签
  txt(100, 302, "核能", size: 8.5pt)
  txt(218, 268, "煤炭", size: 8.5pt)
  txt(410, 132, "石油", size: 8.5pt)
  txt(345, 224, "天然气", size: 8.5pt)
})
