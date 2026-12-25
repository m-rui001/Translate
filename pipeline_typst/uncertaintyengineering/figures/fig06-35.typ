// =====================================================================
// 图 6.35 —— 生产计划 ↔ 模型（学习）↔ 使用计划，及实际数据/识别数据融合
// 原图：figures/fig06-35.png（871×214）
// 说明：模型以叠放纸页表示；左右侧为生产/使用计划的网络图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 871
#let H = 214
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let arrow2(a, b, t: 0.9pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (start: "stealth", end: "stealth", fill: black, scale: 0.45),
)
#let arr(a, b, t: 0.9pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.45),
)
// 纸页（叠放模型：三张）
#let sheet(x0, y0, x1, y1) = {
  // 后面两张（错位）
  draw.line(P(x0 + 12, y0 - 10), P(x1 + 12, y0 - 10), P(x1 + 12, y1 - 20), stroke: st(0.7pt, rgb("#999999")))
  draw.line(P(x0 + 6, y0 - 5), P(x1 + 6, y0 - 5), P(x1 + 6, y1 - 10), stroke: st(0.7pt, rgb("#777777")))
  // 前面一张（右上角折角）
  draw.line(P(x0, y0), P(x1 - 10, y0), P(x1, y0 + 10), P(x1, y1), P(x0, y1), close: true,
    fill: white, stroke: st(1pt, black))
  draw.line(P(x1 - 10, y0), P(x1 - 10, y0 + 10), P(x1, y0 + 10), stroke: st(0.8pt, black))
}
// 计划网络图（局部坐标中心）
#let network(ox, oy, mirror: 1) = {
  let p(x, y) = (ox + mirror * x, oy + y)
  let nodes = ((0, 0), (34, -22), (42, 8), (82, -14), (74, 22), (108, 4))
  // 边（实线 + 虚线）
  for (i, j) in ((0, 1), (0, 2), (1, 3), (2, 4), (3, 5), (4, 5), (1, 2), (3, 4), (2, 5)) {
    ln(p(nodes.at(i).at(0), nodes.at(i).at(1)), p(nodes.at(j).at(0), nodes.at(j).at(1)), t: 0.7pt)
  }
  for (i, j) in ((0, 4), (0, 5), (1, 4), (2, 3), (1, 5)) {
    let qa = p(nodes.at(i).at(0), nodes.at(i).at(1))
    let qb = p(nodes.at(j).at(0), nodes.at(j).at(1))
    draw.line(P(qa.at(0), qa.at(1)), P(qb.at(0), qb.at(1)), stroke: (paint: black, thickness: 0.6pt, dash: (3pt, 2.5pt)))
  }
  for (nx, ny) in nodes {
    let q = p(nx, ny)
    draw.circle(P(q.at(0), q.at(1)), radius: 7.5 * u, fill: white, stroke: st(0.9pt, black))
  }
  txt(ox + mirror * 4, oy + 12, [$f$], size: 10pt, style: "italic")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标签
  txt(60, 16, [生产计划], size: 15pt, style: "italic")
  txt(228, 16, [模型], size: 15pt, style: "italic")
  txt(644, 16, [模型], size: 15pt, style: "italic")
  txt(800, 16, [使用计划], size: 15pt, style: "italic")

  // 左侧网络
  network(48, 112, mirror: 1)
  txt(80, 176, [$S(f(n, ...))$], size: 14pt, style: "italic")
  // 右侧网络
  network(752, 112, mirror: 1)
  txt(776, 178, [$S(f(n, ...))$], size: 14pt, style: "italic")

  // 左侧模型纸页
  sheet(160, 56, 268, 100)
  draw.content(P(170, 96), text(size: 15pt)[$f(n, ...) = Delta$], anchor: "west", padding: 0pt)
  draw.content(P(176, 126), text(size: 14pt, style: "italic", lang: "zh", region: "cn")[实测], anchor: "west", padding: 0pt)
  draw.content(P(176, 152), text(size: 14pt, style: "italic")[数据], anchor: "west", padding: 0pt)
  // 右侧模型纸页
  sheet(580, 56, 700, 100)
  draw.content(P(588, 96), text(size: 15pt)[$f(n, ...) = Delta$], anchor: "west", padding: 0pt)
  draw.content(P(592, 124), text(size: 14pt, style: "italic")[软], anchor: "west", padding: 0pt)
  draw.content(P(592, 152), text(size: 14pt, style: "italic")[传感器], anchor: "west", padding: 0pt)

  // 中央 + 圆与数据线
  draw.circle(P(435, 126), radius: 14 * u, fill: white, stroke: st(1pt, black))
  draw.line(P(424, 126), P(446, 126), stroke: st(1pt, black))
  draw.line(P(435, 116), P(435, 136), stroke: st(1pt, black))
  // actual data 箭头
  arr((270, 126), (420, 126))
  txt(342, 112, [实际数据], size: 14.5pt, style: "italic")
  // identified data 箭头（左向）
  arr((580, 126), (450, 126))
  txt(514, 112, [辨识], size: 14pt, style: "italic")
  txt(512, 136, [数据], size: 14pt, style: "italic")
  // 竖线连到 + 圆
  ln((435, 82), (435, 112), t: 0.9pt)
  // 顶部 learning 双向箭头
  arrow2((280, 76), (608, 76))
  txt(444, 60, [学习], size: 16pt, style: "italic")
  // 底部大箭头
  arr((246, 190), (606, 190), t: 1.2pt)
  txt(426, 178, [预判生产不确定性], size: 15pt, style: "italic")
})
