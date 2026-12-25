// =====================================================================
// 图 4.4 —— 阶跃压力波在 x 方向的剖面（P_b → P_m → P_a 与速度 u_b、u_a）
// 原图：figures/fig_4.4.png（1032×542 px）
//   纵轴 P，横轴 x；高压平台 P_b（含锯齿小段）、中间台阶 P_m、低压平台 P_a
//   两个压力跃变分别对应速度 u_b 向右、u_a 向右
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1032
#let H = 542
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let harrow(x1, x2, y) = {
  draw.line(P(x1, y), P(x2, y), stroke: 1.2pt)
  draw.line(P(x2, y), P(x2 - 12, y - 5), stroke: 1.2pt)
  draw.line(P(x2, y), P(x2 - 12, y + 5), stroke: 1.2pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(20, 500), P(1000, 500), stroke: 1.2pt)
  draw.line(P(1000, 500), P(984, 493), stroke: 1.2pt)
  draw.line(P(1000, 500), P(984, 507), stroke: 1.2pt)
  draw.content(P(1018, 500), text(size: 12pt, style: "italic")[x], anchor: "center")
  draw.line(P(20, 500), P(20, 40), stroke: 1.2pt)
  draw.line(P(20, 40), P(14, 56), stroke: 1.2pt)
  draw.line(P(20, 40), P(26, 56), stroke: 1.2pt)
  draw.content(P(14, 26), text(size: 12pt, style: "italic")[P], anchor: "center")

  // 压力剖面折线：P_b 平台（y=110）→ 跃变至 P_m（y=190）→ 跃变至 P_a（y=315）
  // 高压平台左端带锯齿小段
  let zig = ()
  for i in range(0, 15) {
    zig.push((70 + i * 5, 110 + (if calc.rem(i, 2) == 0 { -6 } else { 6 })))
  }
  draw.line(P(20, 110), P(70, 110), stroke: 1.6pt)
  draw.line(..zig.map(p => P(p.at(0), p.at(1))), stroke: 1.6pt)
  draw.line(P(140, 110), P(470, 110), stroke: 1.6pt)
  // 跃变 1（竖直）
  draw.line(P(470, 110), P(470, 190), stroke: 1.6pt)
  // 中间平台
  draw.line(P(470, 190), P(560, 190), stroke: 1.6pt)
  // 跃变 2
  draw.line(P(560, 190), P(560, 315), stroke: 1.6pt)
  // 低压平台
  draw.line(P(560, 315), P(995, 315), stroke: 1.6pt)

  // 跃变位置的竖直虚线（向下延伸到横轴附近）
  draw.line(P(470, 350), P(470, 470), stroke: (paint: black, thickness: 1pt, dash: (8pt, 6pt)))
  draw.line(P(560, 350), P(560, 470), stroke: (paint: black, thickness: 1pt, dash: (8pt, 6pt)))

  // 平台高度标注（竖线 + 箭头 + 文字）
  // P_b
  draw.line(P(365, 105), P(365, 497), stroke: 1pt)
  draw.line(P(365, 105), P(359, 121), stroke: 1pt)
  draw.line(P(365, 105), P(371, 121), stroke: 1pt)
  draw.content(P(342, 225), text(size: 11pt)[P#sub[b]], anchor: "center")
  // P_m
  draw.line(P(510, 185), P(510, 497), stroke: 1pt)
  draw.line(P(510, 185), P(504, 201), stroke: 1pt)
  draw.line(P(510, 185), P(516, 201), stroke: 1pt)
  draw.content(P(492, 275), text(size: 11pt)[P#sub[m]], anchor: "center")
  // P_a
  draw.line(P(715, 310), P(715, 497), stroke: 1pt)
  draw.line(P(715, 310), P(709, 326), stroke: 1pt)
  draw.line(P(715, 310), P(721, 326), stroke: 1pt)
  draw.content(P(702, 395), text(size: 11pt)[P#sub[a]], anchor: "center")

  // 速度箭头与标注
  draw.content(P(435, 160), text(size: 11pt)[u#sub[b]], anchor: "center")
  harrow(408, 450, 190)
  harrow(480, 520, 140)
  harrow(580, 620, 245)
  draw.content(P(642, 355), text(size: 11pt)[u#sub[a]], anchor: "center")
  harrow(615, 657, 385)
})
