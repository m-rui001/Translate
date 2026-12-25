// =====================================================================
// 图 2.8 —— 导热与导电的类比（热路 vs 电路）
// 原图：figures/fig02-08.png（1296×845 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 845
#let u = W / 1296
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 右侧锯齿形电阻：竖直线 x，y0..y1
#let resistor(x, y0, y1) = {
  let ym = (y0 + y1) / 2
  let pts = ()
  pts.push(P(x, y0))
  let n = 6
  let amp = 22
  for i in range(n * 2 + 1) {
    let y = y0 + (y1 - y0) * i / (n * 2)
    let dx = if calc.rem(i, 2) == 1 { amp } else { 0 }
    pts.push(P(x + dx, y))
  }
  pts.push(P(x, y1))
  draw.line(..pts, stroke: 2pt)
}

#context canvas({
  draw.rect(P(0, 0), P(1296, 845), fill: white, stroke: none)

  // 矩形回路
  let xL = 280
  let xR = 1080
  let yT = 105
  let yB = 650
  draw.line(P(xL, yT), P(xR, yT), stroke: 2.2pt)
  draw.line(P(xR, yT), P(xR, yB), stroke: 2.2pt)
  draw.line(P(xL, yB), P(xR, yB), stroke: 2.2pt)
  draw.line(P(xL, yT), P(xL, 430), stroke: 2.2pt)
  draw.line(P(xL, 560), P(xL, yB), stroke: 2.2pt)

  // 电池（左侧，长/短横线）
  for i in range(4) {
    let y = 440 + i * 34
    let w = if calc.rem(i, 2) == 0 { 80 } else { 45 }
    draw.line(P(xL - w / 2, y), P(xL + w / 2, y), stroke: 3pt)
  }
  draw.content(P(xL - 55, 505), text(size: fs(24))[$Delta V = Delta T$], anchor: "east")
  draw.line(P(xL - 45, 505), P(xL - 15, 505), stroke: 1.2pt)

  // 电阻（右侧）
  resistor(xR, 380, 560)
  draw.content(P(xR + 60, 420), text(size: fs(24))[$R_t = L / (k A)$], anchor: "west")
  draw.line(P(xR + 50, 445), P(xR + 20, 460), stroke: 1.2pt)

  // 回路电流圆与箭头
  let cx = 690
  let cy = 370
  let R = 225
  draw.arc(P(cx + R, cy), radius: R * u * 1cm, start: 90deg, stop: 350deg, stroke: 2pt)
  // 箭头（在右下约 340°）
  draw.line(P(cx + R * calc.cos(345deg), cy - R * calc.sin(345deg)), P(cx + R * 0.82, cy + R * 0.55), stroke: 2.4pt)
  draw.line(P(cx + R * calc.cos(345deg), cy - R * calc.sin(345deg)), P(cx + R * 0.93, cy + R * 0.32), stroke: 2.4pt)
  draw.content(P(cx + 30, 225), text(size: fs(24))[$I = Q$], anchor: "center")
})
