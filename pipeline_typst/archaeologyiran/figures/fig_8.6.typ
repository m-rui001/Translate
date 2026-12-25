// =====================================================================
// 图 8.6 —— S101–S103 房址石墙平面与大型墙体残段
// 原图：figures/fig_8.6.jpg（365×382）
// 灰色砾石铺面与石墙；S101 内有红烧土堆，S102/S103 为相邻探方；
// 右侧标注“Remnants of a Large Wall (Phase VI)”。
// 石块用大小不一的灰色多边形/椭圆近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 365
#let H = 382
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 9.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.0pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let g1 = rgb("#9a9a9a")
#let g2 = rgb("#b8b8b8")
#let g3 = rgb("#d0d0d0")
#let red = rgb("#8f4a3c")
#let thin = (paint: ink, thickness: 0.45pt)
#let lw = (paint: ink, thickness: 1.1pt)

// 确定性伪随机石块
#let stones(x1, y1, x2, y2, n: 120, seed: 1, rmax: 8, col: g2) = {
  let st = seed
  for i in range(n) {
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let fx = calc.rem(st, 1000) / 1000
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let fy = calc.rem(st, 1000) / 1000
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let rr = 3 + (rmax - 3) * calc.rem(st, 100) / 100
    let px = x1 + (x2 - x1) * fx
    let py = y1 + (y2 - y1) * fy
    let k = calc.rem(st, 4)
    if k == 0 { draw.circle(P(px, py), radius: (rr * u, rr * 0.7 * u), fill: col, stroke: thin) }
    else if k == 1 { draw.line(P(px - rr, py), P(px, py - rr * 0.7), P(px + rr, py), P(px, py + rr * 0.6), close: true, fill: col, stroke: thin) }
    else { draw.rect(P(px - rr, py - rr * 0.7), P(px + rr, py + rr * 0.7), fill: col, stroke: thin) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 浅灰斜向铺石带（从左下到右上）
  draw.line(P(30, 380), P(110, 280), P(180, 210), P(250, 150), P(330, 80), P(365, 60), P(365, 160), P(300, 210), P(230, 250), P(160, 310), P(100, 380), close: true, fill: g3, stroke: thin)
  stones(45, 250, 360, 375, n: 220, seed: 7, rmax: 9, col: g2)
  stones(120, 170, 360, 280, n: 170, seed: 11, rmax: 8, col: g2)
  stones(250, 70, 360, 170, n: 80, seed: 15, rmax: 7, col: g2)

  // S101 房址：石墙围合
  draw.line(P(75, 70), P(85, 185), P(150, 200), P(230, 150), P(210, 90), P(140, 60), close: true, stroke: lw, fill: rgb("#fafafa"))
  // 石墙用密集椭圆点缀
  stones(72, 68, 92, 190, n: 55, seed: 21, rmax: 6, col: g1)
  stones(80, 185, 160, 205, n: 45, seed: 23, rmax: 6, col: g1)
  stones(220, 140, 235, 165, n: 10, seed: 31, rmax: 6, col: g1)
  stones(205, 85, 235, 150, n: 25, seed: 9, rmax: 6, col: g1)
  // 顶部红烧土/砖块
  for (x, y, w, h) in ((100, 72, 9, 4), (112, 70, 8, 4), (124, 72, 10, 4), (136, 74, 8, 4), (146, 78, 9, 4), (107, 79, 8, 4), (121, 80, 9, 4), (133, 82, 8, 4), (142, 86, 8, 4), (96, 82, 8, 4), (110, 88, 9, 4)) {
    draw.rect(P(x, y), P(x + w, y + h), fill: red, stroke: thin)
  }
  // S102/S103 字样与圈
  draw.content(P(34, 92), text(size: 7.2pt)[S102], anchor: "center")
  draw.content(P(120, 34), text(size: 7.2pt)[S103], anchor: "center")
  draw.content(P(122, 112), text(size: 7.2pt)[S101], anchor: "center")
  draw.circle(P(104, 95), radius: 4 * u, stroke: thin)
  draw.circle(P(118, 132), radius: 4 * u, stroke: thin)

  // 右侧/下方散布石块
  stones(300, 170, 360, 380, n: 80, seed: 41, rmax: 9, col: g1)
  stones(170, 330, 300, 380, n: 55, seed: 43, rmax: 8, col: g1)
  // 大型墙体残段（粗斜向石列）
  stones(190, 260, 340, 320, n: 60, seed: 51, rmax: 10, col: g1)
  draw.line(P(180, 250), P(342, 290), stroke: (paint: ink, thickness: 3.0pt))
  draw.line(P(180, 258), P(342, 298), stroke: (paint: rgb("#666666"), thickness: 1.0pt))
  // 引线标注
  draw.line(P(260, 250), P(300, 200), P(330, 200), stroke: thin)
  draw.content(P(320, 190), text(size: 5.8pt)[大型墙体残迹], anchor: "center")
  draw.content(P(320, 202), text(size: 5.8pt)[(第 VI 期)], anchor: "center")
})