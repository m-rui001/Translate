// ============================================================
// 图 6-3：三角形参数化（P0、P1、P2）与 u/v 等值线
// 浅绿到深绿渐变填充的三角形；虚线为 u = 0, 0.5, 1 与 v = 0, 1；
// n_t 为法线（⊙），m_t 为沿边方向的单位向量箭头。
// 坐标沿用原图 849×404 像素。
// ============================================================
#set page(width: 849pt, height: 404pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green-ink = rgb(0, 71, 49)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 404), fill: white, stroke: none)

  // 三角形顶点
  let p0 = (318, 275)
  let p1 = (610, 215)
  let p2 = (340, 95)

  // 渐变填充三角形
  draw.line(
    ..(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1))),
    close: true,
    fill: gradient.linear(rgb(232, 242, 205), rgb(150, 190, 92), angle: 15deg),
    stroke: 1.8pt + black,
  )

  // 竖直虚线：u = 0, u = 0.5, u = 1
  draw.line(P(322, 42), P(322, 355), stroke: (paint: rgb(80, 80, 80), thickness: 1.1pt, dash: "dashed"))
  draw.line(P(470, 85), P(470, 355), stroke: (paint: rgb(80, 80, 80), thickness: 1.1pt, dash: "dashed"))
  draw.line(P(610, 130), P(610, 360), stroke: (paint: rgb(80, 80, 80), thickness: 1.1pt, dash: "dashed"))
  // u 标签（旋转 90°）
  draw.content(P(347, 42), anchor: "center", text(size: 18pt, fill: rgb(70, 70, 70), rotate(-90deg, reflow: true)[u = 0]))
  draw.content(P(500, 92), anchor: "center", text(size: 18pt, fill: rgb(70, 70, 70), rotate(-90deg, reflow: true)[u = 0.5]))
  draw.content(P(636, 168), anchor: "center", text(size: 18pt, fill: rgb(70, 70, 70), rotate(-90deg, reflow: true)[u = 1]))

  // v 等值虚线（过 P2 与 P0，向右下微倾）
  draw.line(P(238, 138), P(442, 100), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: "dashed"))
  draw.line(P(246, 330), P(440, 274), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: "dashed"))
  draw.content(P(280, 122), anchor: "center", text(size: 18pt, fill: rgb(80, 80, 80))[v = 1])
  draw.content(P(280, 335), anchor: "center", text(size: 18pt, fill: rgb(80, 80, 80))[v = 0])

  // 三角形顶点与标签
  for (v, lab, dx, dy) in ((p0, $P_0$, -22, 6), (p1, $P_1$, 25, 12), (p2, $P_2$, -22, -16)) {
    draw.circle(P(v.at(0), v.at(1)), radius: 4, fill: black, stroke: none)
    draw.content(P(v.at(0) + dx, v.at(1) + dy), anchor: "center", text(size: 20pt)[#lab])
  }

  // 法线 n_t（⊙）
  draw.circle(P(315, 182), radius: 9, stroke: 1.6pt + black, fill: white)
  draw.circle(P(315, 182), radius: 2.6, fill: black, stroke: none)
  draw.content(P(282, 182), anchor: "center", text(size: 19pt, style: "italic")[$n_t$])

  // 边上的直角标记
  draw.line(..(P(332, 198), P(344, 200), P(342, 212)), stroke: 1.2pt + black)

  // m_t 箭头（沿底边方向）
  draw.line(P(335, 202), P(458, 224), stroke: 2pt + black, mark: (end: "stealth", scale: 0.7, fill: black))
  draw.content(P(398, 203), anchor: "center", text(size: 19pt, style: "italic")[$m_t$])

  // 底部绿色分隔线
  draw.line(P(14, 392), P(836, 392), stroke: 4pt + green-ink)
})
