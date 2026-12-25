// =====================================================================
// 图 22.7 —— 长期经济均衡与“Missing money（缺钱）”问题
// 原图：fig_22_22_7.png（880×474 px）
// 说明：下降曲线为 Energy rent，水平线为 Fixed costs；
//       左交点为能量市场均衡（Energy-only），当可靠性标准要求更高装机时，
//       能源租金低于固定成本，出现 Missing money 缺口。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 881
#let H0 = 466
#let u = W / W0
#let P(x, y) = (x * u, -y * u * 0.979)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

// 竖直双向箭头
#let varw(x, ya, yb) = {
  draw.line(P(x - 5, ya), P(x, ya - 1), P(x + 5, ya), close: true, fill: black, stroke: none)
  draw.line(P(x, ya), P(x, yb), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(x - 5, yb), P(x, yb + 1), P(x + 5, yb), close: true, fill: black, stroke: none)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(18, 368), P(18, 40), stroke: (paint: black, thickness: 1pt))
  draw.line(P(12, 48), P(18, 34), P(24, 48), close: true, fill: black, stroke: none)
  draw.line(P(18, 368), P(628, 368), stroke: (paint: black, thickness: 1pt))
  draw.line(P(620, 362), P(634, 368), P(620, 374), close: true, fill: black, stroke: none)

  // 纵轴标题
  txt(88, 22, "年度", size: 8.5pt)
  txt(88, 40, "能量租金", size: 8.5pt)
  txt(88, 58, "与固定", size: 8.5pt)
  txt(88, 76, "成本", size: 8.5pt)

  // Energy rent 曲线（灰色，指数衰减）
  let curve = (
    (20, 100), (55, 122), (95, 145), (140, 170), (185, 196), (225, 220),
    (250, 236), (290, 252), (335, 267), (385, 281), (435, 293), (490, 305),
    (540, 313), (580, 318),
  )
  draw.line(..curve.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#7F7F7F"), thickness: 1.1pt))

  // Fixed costs 水平线
  draw.line(P(18, 233), P(595, 233), stroke: (paint: black, thickness: 1pt))
  txt(602, 233, "固定成本", size: 8.5pt, anchor: "west")
  txt(612, 282, "能源", size: 8.5pt, anchor: "west")
  txt(612, 300, "租金", size: 8.5pt, anchor: "west")

  // 均衡点 1：长期经济均衡
  draw.circle(P(245, 233), radius: 5 * u * 1cm, fill: black, stroke: none)
  draw.line(P(245, 233), P(245, 368), stroke: (paint: rgb("#7F7F7F"), thickness: 0.9pt, dash: "dashed"))
  txt(270, 150, "长期", size: 8.5pt)
  txt(270, 168, "经济", size: 8.5pt)
  txt(270, 186, "均衡", size: 8.5pt)
  txt(245, 398, "“仅能量”市场", size: 8.5pt)
  txt(245, 418, "装机容量", size: 8.5pt)
  txt(245, 438, "与峰值需求", size: 8.5pt)

  // 均衡点 2：行政可靠性标准下的装机
  draw.circle(P(430, 275), radius: 5 * u * 1cm, fill: black, stroke: none)
  draw.line(P(430, 275), P(430, 368), stroke: (paint: rgb("#7F7F7F"), thickness: 0.9pt, dash: "dashed"))
  varw(430, 236, 270)
  txt(500, 250, "缺失收益", size: 8.5pt)
  txt(430, 398, "所需比率", size: 8.5pt)
  txt(430, 418, "行政设定", size: 8.5pt)
  txt(430, 438, "可靠性标准", size: 8.5pt)

  // 右下角：装机容量与峰值需求
  txt(748, 382, "装机容量", size: 8.5pt)
  draw.line(P(650, 393), P(875, 393), stroke: (paint: black, thickness: 0.8pt))
  txt(748, 410, "峰值需求", size: 8.5pt)
})
