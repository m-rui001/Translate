// =====================================================================
// 图 2.12 —— 圆筒壁（含外侧对流）的等效热阻网络与径向热流
// 原图：figures/fig02-12.png（1175×644 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 644
#let u = W / 1175
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1175, 644), fill: white, stroke: none)

  // 矩形回路
  let xL = 210
  let xR = 760
  let yT = 110
  let yB = 430
  draw.line(P(xL, yT), P(xR, yT), stroke: 2.2pt)
  draw.line(P(xR, yT), P(xR, 250), stroke: 2.2pt)
  draw.line(P(xR, 360), P(xR, yB), stroke: 2.2pt)
  draw.line(P(xL, yB), P(440, yB), stroke: 2.2pt)
  draw.line(P(550, yB), P(xR, yB), stroke: 2.2pt)
  draw.line(P(xL, yT), P(xL, 215), stroke: 2.2pt)
  draw.line(P(xL, 315), P(xL, yB), stroke: 2.2pt)

  // 电池（左侧）
  for i in range(4) {
    let y = 225 + i * 26
    let w = if calc.rem(i, 2) == 0 { 70 } else { 40 }
    draw.line(P(xL - w / 2, y), P(xL + w / 2, y), stroke: 3pt)
  }
  draw.content(P(xL - 45, 270), text(size: fs(24))[$Delta T$], anchor: "east")

  // 下方对流热阻（锯齿）
  let pts = ()
  let x0 = 445
  let x1 = 545
  for i in range(13) {
    let x = x0 + (x1 - x0) * i / 12
    let dy = if calc.rem(i, 2) == 1 { -16 } else { 0 }
    pts.push(P(x, yB + dy))
  }
  draw.line(..pts, stroke: 2pt)
  draw.content(P(495, 500), text(size: fs(24))[$R_("tconv") = 1 \/ 2 pi r_o overline(h)$], anchor: "center")

  // 右侧导热热阻（锯齿）
  let pts2 = ()
  let y0 = 255
  let y1 = 355
  for i in range(13) {
    let y = y0 + (y1 - y0) * i / 12
    let dx = if calc.rem(i, 2) == 1 { 18 } else { 0 }
    pts2.push(P(xR + dx, y))
  }
  draw.line(..pts2, stroke: 2pt)
  draw.content(P(830, 250), text(size: fs(24))[$R_("tcond") = ln(r_o \/ r_i) / (2 pi k)$], anchor: "west")

  // 步骤公式
  draw.content(P(95, 590), text(size: fs(26), style: "italic")[第 8 步], anchor: "west")
  draw.content(P(240, 590), text(size: fs(26))[$q_("radial") = -k (partial T) / (partial r) = k (T_i - T_infinity) / (1 \/ "Bi" + ln(r_o \/ r_i)) thin 1 / r$], anchor: "west")
})
