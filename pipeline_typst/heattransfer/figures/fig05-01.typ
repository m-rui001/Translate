// =====================================================================
// 图 5.1 —— 一阶 RC 电路：与集总热容系统类比
// 原图：figures/fig05-01.png（922×390 px）
// 标注：E_o，Switch，Capacitance C，Resistance R，电流 I
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 390
#let u = W / 922
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(922, 390), fill: white, stroke: none)

  // 外回路：左竖、上横、右竖、下横
  let xL = 120
  let xR = 720
  let yT = 90
  let yB = 330
  draw.line(P(xL, yT), P(220, yT), stroke: 2.2pt)
  draw.line(P(xL, yB), P(xL, 190), stroke: 2.2pt)
  draw.line(P(xL, 240), P(xL, yB), stroke: 2.2pt)
  draw.line(P(xL, yB), P(xR, yB), stroke: 2.2pt)
  draw.line(P(xR, yT), P(xR, yB), stroke: 2.2pt)
  draw.line(P(xR, yT), P(300, yT), stroke: 2.2pt)

  // 开关（断开状态，两小圆点 + 斜线）
  draw.line(P(220, yT), P(265, yT - 28), stroke: 2.2pt)
  draw.circle(P(220, yT), radius: 8 * u * 1cm, fill: white, stroke: 2pt)
  draw.circle(P(300, yT), radius: 8 * u * 1cm, fill: white, stroke: 2pt)
  // 开关标注
  draw.line(P(240, yT - 18), P(255, yT - 48), stroke: 1.4pt)
  draw.line(P(255, yT - 48), P(300, yT - 48), stroke: 1.4pt)
  draw.content(P(310, yT - 48), text(size: fs(24))[开关], anchor: "west")

  // 电池（左侧：长短横线）
  for i in range(4) {
    let y = 195 + i * 14
    let w = if calc.rem(i, 2) == 0 { 70 } else { 40 }
    draw.line(P(xL - w / 2, y), P(xL + w / 2, y), stroke: 2.6pt)
  }
  draw.content(P(xL - 50, 222), text(size: fs(24))[$E_o$], anchor: "east")

  // 电容（中间竖支路）
  let cx = 390
  draw.line(P(cx, yT), P(cx, 205), stroke: 2.2pt)
  draw.line(P(cx, 235), P(cx, yB), stroke: 2.2pt)
  draw.line(P(cx - 35, 205), P(cx + 35, 205), stroke: 2.6pt)
  draw.line(P(cx - 35, 235), P(cx + 35, 235), stroke: 2.6pt)
  draw.content(P(300, 190), text(size: fs(24))[电容 C], anchor: "east")

  // 电阻（右侧锯齿）
  let ry0 = 160
  let ry1 = 260
  let pts = ()
  for i in range(13) {
    let y = ry0 + (ry1 - ry0) * i / 12
    let dx = if calc.rem(i, 2) == 1 { 18 } else { 0 }
    pts.push(P(xR + dx, y))
  }
  draw.line(..pts, stroke: 2.2pt)
  draw.content(P(xR + 35, 230), text(size: fs(24))[电阻 R], anchor: "west")

  // 电流 I 圆环箭头（电容右侧）
  let ccx = 545
  let ccy = 230
  draw.arc(P(ccx + 85, ccy), radius: 85 * u * 1cm, start: 100deg, stop: 350deg, stroke: 2.2pt)
  // 箭头（左下角，指向左上）
  draw.line(P(ccx - 65, ccy + 65), P(ccx - 85, ccy + 35), stroke: 2.4pt)
  draw.line(P(ccx - 65, ccy + 65), P(ccx - 45, ccy + 45), stroke: 2.4pt)
  draw.content(P(ccx - 95, ccy + 85), text(size: fs(24))[$I$], anchor: "east")
})
