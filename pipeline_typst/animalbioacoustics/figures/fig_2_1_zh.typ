// 图 2.1 数字录音机系统框图：传感器→前置放大器→滤波器→模数转换→存储→分析；回放支路数模转换→滤波器→发射器
#set page(width: 14cm, height: 4.05cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 851
#let H = 246
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)
#let grey = luma(120)

// 带中文字标签的方框
#let boxl(x0, y0, x1, y1, label, size: 8pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.9pt + ink)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: size, fill: ink)[#label])
}

// 实心三角形多边形
#let poly(pts, fill: none, stroke: 0.8pt + ink) = draw.line(..pts, close: true, fill: fill, stroke: stroke)

// 实心箭头
#let arrow(x0, y0, x1, y1, thick: 1.1pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: thick + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let h = 9
  let w = 5
  poly((P(x1, y1), P(x1 - ux * h - uy * w, y1 - uy * h + ux * w), P(x1 - ux * h + uy * w, y1 - uy * h - ux * w)), fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 录音机虚线框
  draw.line(..(P(125, 8), P(680, 8), P(680, 222), P(125, 222)), close: true, fill: none, stroke: (paint: ink, thickness: 0.9pt, dash: (4pt, 3pt)))
  // 顶部标题（白底遮住虚线）
  draw.rect(P(290, 0), P(430, 18), fill: white, stroke: none)
  draw.content(P(360, 9), anchor: "center", text(size: 9pt, fill: ink)[数字录音机])

  // 传感器图标（左上）
  draw.circle(P(44, 58), radius: 15 * u, fill: ink, stroke: none)
  draw.line(P(36, 70), P(14, 86), stroke: 1.3pt + ink)
  draw.content(P(40, 100), anchor: "center", text(size: 8.6pt, fill: ink)[传感器])
  // 传感器到前置放大器
  arrow(62, 68, 150, 70)

  // 主链路方框
  boxl(150, 45, 295, 95, [前置放大器])
  boxl(325, 45, 455, 95, [滤波器])
  boxl(475, 45, 590, 95, [模数转换器])
  arrow(295, 70, 325, 70)
  arrow(455, 70, 475, 70)

  // 存储（圆柱）
  draw.rect(P(520, 130), P(545, 185), fill: luma(50), stroke: 0.8pt + ink)
  draw.circle(P(532, 130), radius: 12 * u, fill: luma(70), stroke: 0.8pt + ink)
  draw.content(P(480, 165), anchor: "east", text(size: 8.6pt, fill: ink)[存储])
  arrow(532, 95, 532, 125)
  // 存储到分析
  arrow(545, 160, 700, 160)

  // 分析端：机箱 + 显示器
  draw.rect(P(600, 95), P(680, 215), fill: luma(95), stroke: 0.8pt + ink)
  draw.content(P(660, 42), anchor: "center", text(size: 9pt, fill: ink)[分析])
  draw.rect(P(700, 88), P(790, 175), fill: luma(235), stroke: 0.9pt + ink)
  draw.rect(P(710, 98), P(752, 142), fill: rgb("#3a4a8c"), stroke: none)
  draw.rect(P(758, 98), P(782, 142), fill: rgb("#8c3a3a"), stroke: none)
  draw.line(P(735, 175), P(735, 192), stroke: 1.0pt + ink)
  draw.line(P(710, 192), P(760, 192), stroke: 1.2pt + ink)

  // 回放链路（下行）
  arrow(532, 190, 532, 205)
  draw.rect(P(475, 205), P(590, 242), fill: white, stroke: 0.9pt + ink)
  draw.content(P(532, 223), anchor: "center", text(size: 8pt, fill: ink)[数模转换器])
  draw.rect(P(325, 205), P(455, 242), fill: white, stroke: 0.9pt + ink)
  draw.content(P(390, 223), anchor: "center", text(size: 8pt, fill: ink)[滤波器])
  arrow(475, 223, 455, 223)
  // 发射器（左下喇叭）
  poly((P(20, 180), P(55, 170), P(55, 202), P(20, 192)), fill: ink, stroke: ink)
  draw.line(P(55, 186), P(70, 186), stroke: 1.2pt + ink)
  arrow(120, 188, 70, 188)
  draw.content(P(40, 220), anchor: "center", text(size: 8.6pt, fill: ink)[发射器])
})
