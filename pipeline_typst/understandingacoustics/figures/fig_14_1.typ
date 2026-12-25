// 图 14.1：二维区域的延拓分解示意（原区域 = 平行四边形分量 + 矩形分量 + 中心镜像域）
#set page(width: 14cm, height: 11.62cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 24pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 909
#let H = 754
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let red = rgb("#c03030")

#let redarrow(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 2.4pt + red)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - ux * 18 + uy * 8, y1 - uy * 18 - ux * 8), stroke: 2.4pt + red)
  draw.line(P(x1, y1), P(x1 - ux * 18 - uy * 8, y1 - uy * 18 + ux * 8), stroke: 2.4pt + red)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左上原矩形（含两条竖直虚线）
  draw.rect(P(5, 85), P(230, 272), stroke: 2pt + ink)
  draw.line(P(60, 89), P(60, 266), stroke: (paint: ink, thickness: 1.8pt, dash: (8pt, 6pt)))
  draw.line(P(180, 89), P(180, 266), stroke: (paint: ink, thickness: 1.8pt, dash: (8pt, 6pt)))
  // 等号
  draw.content(P(288, 182), anchor: "center", text(size: 30pt, fill: ink)[=])

  // 中部平行四边形
  draw.line(P(320, 270), P(395, 95), P(552, 45), P(500, 238), close: true, stroke: 2pt + ink)
  redarrow(392, 95, 445, 45)
  redarrow(512, 72, 540, 15)
  redarrow(322, 268, 285, 315)
  // 加号
  draw.content(P(570, 180), anchor: "center", text(size: 26pt, fill: ink)[+])

  // 右上矩形
  draw.rect(P(675, 48), P(852, 292), stroke: 2pt + ink)
  redarrow(610, 8, 652, 42)
  redarrow(852, 292, 902, 338)

  // 下方：外矩形 + 内虚线矩形 + 四个向内的红箭头
  draw.rect(P(385, 340), P(635, 618), stroke: 2pt + ink)
  draw.rect(P(448, 382), P(580, 560), stroke: (paint: ink, thickness: 1.8pt, dash: (8pt, 6pt)))
  redarrow(515, 310, 515, 370)
  redarrow(390, 468, 442, 468)
  redarrow(628, 468, 590, 468)
  redarrow(515, 640, 515, 578)
  // 左侧加号
  draw.content(P(262, 470), anchor: "center", text(size: 26pt, fill: ink)[+])
})
