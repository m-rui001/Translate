// =====================================================================
// 图 4.11 —— 变截面（锥形）肋的几何与微元能量平衡
// 原图：figures/fig04-11.png（1415×717 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 717
#let u = W / 1415
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1415, 717), fill: white, stroke: none)

  // 锥形肋外形：左端大圆、右端小圆，上下母线
  let cy = 360
  let xL = 150
  let xR = 800
  let yL = 130  // 左端半径
  let yR = 45   // 右端半径
  // 上下母线
  draw.line(P(xL, cy - yL), P(xR, cy - yR), stroke: 2.2pt)
  draw.line(P(xL, cy + yL), P(xR, cy + yR), stroke: 2.2pt)
  // 左端椭圆（用竖线+弧）
  draw.arc(P(xL, cy), radius: 65 * u * 1cm, start: 90deg, stop: 270deg, stroke: 2.2pt)
  // 左端截面虚线
  draw.line(P(xL, cy - yL), P(xL, cy + yL), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  // 右端半圆
  draw.arc(P(xR, cy), radius: yR * u * 1cm, start: -90deg, stop: 90deg, stroke: 2.2pt)
  // 中心线
  draw.line(P(80, cy), P(860, cy + 10), stroke: (paint: black, thickness: 1.2pt, dash: "dash-dotted"))
  // 左端中心十字
  draw.line(P(120, cy - 20), P(180, cy + 20), stroke: 1.6pt)
  draw.line(P(120, cy + 20), P(180, cy - 20), stroke: 1.6pt)

  // 微元 δx（截面带斜线填充）
  let mx = 480
  let mR = yL + (mx - xL) / (xR - xL) * (yR - yL)
  let th = 28
  draw.line(P(mx, cy - mR), P(mx, cy + mR - 10), stroke: 1.8pt)
  draw.line(P(mx + th, cy - mR - 6), P(mx + th, cy + mR), stroke: 1.8pt)
  // 斜线填充
  for i in range(7) {
    draw.line(P(mx + 3 + i * 4, cy - mR + 10 + i * 14), P(mx + th - 3 + i * 2, cy - mR + 24 + i * 14), stroke: 1pt)
  }
  // 表面点线（微元外表面）
  for i in range(40) {
    let x = xL + 20 + i * 16
    let rr = yL + (x - xL) / (xR - xL) * (yR - yL)
    draw.circle(P(x, cy + rr - 8), radius: 1.4 * u * 1cm, fill: black, stroke: none)
  }

  // 尺寸 δx
  draw.line(P(mx, 560), P(mx, 640), stroke: 1.2pt)
  draw.line(P(mx + th, 560), P(mx + th, 640), stroke: 1.2pt)
  draw.line(P(mx - 60, 610), P(mx + th + 10, 610), stroke: 1.4pt)
  draw.line(P(mx, 610), P(mx - 18, 602), stroke: 1.4pt)
  draw.line(P(mx, 610), P(mx - 18, 618), stroke: 1.4pt)
  draw.line(P(mx + th, 610), P(mx + th + 18, 602), stroke: 1.4pt)
  draw.line(P(mx + th, 610), P(mx + th + 18, 618), stroke: 1.4pt)
  draw.content(P(mx - 30, 585), text(size: fs(20))[$delta x$], anchor: "center")

  // 标注
  draw.line(P(460, 200), P(360, 120), stroke: 1.6pt)
  draw.line(P(360, 120), P(320, 120), stroke: 1.6pt)
  draw.content(P(310, 120), text(size: fs(22))[周长 P(x)], anchor: "east")
  draw.line(P(510, 300), P(620, 210), stroke: 1.6pt)
  draw.line(P(620, 210), P(660, 210), stroke: 1.6pt)
  draw.content(P(670, 210), text(size: fs(22))[$A(x + delta x)$], anchor: "west")
  // x=0, x=L
  draw.content(P(xL, 600), text(size: fs(22))[$x = 0$], anchor: "center")
  draw.content(P(xR, 560), text(size: fs(22))[$x = L$], anchor: "center")
  // (T∞) 与 h
  draw.content(P(870, 240), text(size: fs(22))[$(T_infinity)$], anchor: "west")
  draw.line(P(xR, 310), P(860, 250), stroke: 1.4pt)
  draw.content(P(700, 520), text(size: fs(22))[h], anchor: "center")
  // x 轴箭头
  draw.line(P(870, 370), P(980, 370), stroke: 2pt)
  draw.line(P(980, 370), P(958, 362), stroke: 2pt)
  draw.line(P(980, 370), P(958, 378), stroke: 2pt)
  draw.content(P(995, 370), text(size: fs(24))[$x$], anchor: "west")
})
