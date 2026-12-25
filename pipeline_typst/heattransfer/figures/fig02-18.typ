// =====================================================================
// 图 2.18 —— 多层复合壁的串联总热阻网络
// 原图：figures/fig02-18.png（848×358 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 358
#let u = W / 848
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#let hres(x0, x1, y, amp: 13) = {
  let pts = ()
  for i in range(13) {
    let x = x0 + (x1 - x0) * i / 12
    let dy = if calc.rem(i, 2) == 1 { -amp } else { 0 }
    pts.push(P(x, y + dy))
  }
  draw.line(..pts, stroke: 2pt)
}

#context canvas({
  draw.rect(P(0, 0), P(848, 358), fill: white, stroke: none)

  let x0 = 110
  let x1 = 760
  let yT = 100
  let yB = 255

  // 回路：顶边含三组电阻与省略虚线
  draw.line(P(x0, yT), P(140, yT), stroke: 2pt)
  hres(140, 230, yT)
  draw.line(P(230, yT), P(280, yT), stroke: 2pt)
  hres(280, 370, yT)
  draw.line(P(370, yT), P(430, yT), stroke: 2pt)
  // 省略虚线
  for i in range(7) {
    draw.line(P(440 + i * 24, yT), P(455 + i * 24, yT), stroke: 2.2pt)
  }
  draw.line(P(600, yT), P(630, yT), stroke: 2pt)
  hres(630, 720, yT)
  draw.line(P(720, yT), P(x1, yT), stroke: 2pt)
  // 两侧竖线与底边
  draw.line(P(x0, yT), P(x0, yB), stroke: 2pt)
  draw.line(P(x1, yT), P(x1, yB), stroke: 2pt)
  draw.line(P(x0, yB), P(370, yB), stroke: 2pt)
  draw.line(P(495, yB), P(x1, yB), stroke: 2pt)
  // 电池
  for i in range(4) {
    let x = 380 + i * 20
    let h = if calc.rem(i, 2) == 0 { 50 } else { 28 }
    draw.line(P(x, yB - h / 2), P(x, yB + h / 2), stroke: 2.8pt)
  }
  draw.content(P(430, 325), text(size: fs(26))[$Delta T$], anchor: "center")

  // 电阻标签
  draw.content(P(185, 50), text(size: fs(26))[$R_1$], anchor: "center")
  draw.content(P(325, 50), text(size: fs(26))[$R_2$], anchor: "center")
  draw.content(P(675, 50), text(size: fs(26))[$R_n$], anchor: "center")
})
