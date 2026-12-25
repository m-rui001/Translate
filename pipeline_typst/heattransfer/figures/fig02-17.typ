// =====================================================================
// 图 2.17 —— 两固体层接触界面的温度分布与串联热阻网络
// 原图：figures/fig02-17.png（1311×884 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 884
#let u = W / 1311
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 水平锯齿电阻
#let hres(x0, x1, y, amp: 15) = {
  let pts = ()
  for i in range(17) {
    let x = x0 + (x1 - x0) * i / 16
    let dy = if calc.rem(i, 2) == 1 { -amp } else { 0 }
    pts.push(P(x, y + dy))
  }
  draw.line(..pts, stroke: 2pt)
}

#context canvas({
  draw.rect(P(0, 0), P(1311, 884), fill: white, stroke: none)

  // =============== 左：Configuration ===============
  // 坐标轴 T（竖）与 x（横）
  draw.line(P(120, 720), P(120, 130), stroke: 2pt)
  draw.line(P(120, 720), P(390, 720), stroke: 2pt)
  draw.line(P(120, 130), P(110, 155), stroke: 2pt)
  draw.line(P(120, 130), P(130, 155), stroke: 2pt)
  draw.line(P(390, 720), P(365, 712), stroke: 2pt)
  draw.line(P(390, 720), P(365, 728), stroke: 2pt)
  draw.content(P(95, 115), text(size: fs(23))[$T$], anchor: "center")
  draw.content(P(415, 720), text(size: fs(23))[$x$], anchor: "center")

  // 两层竖直边界线
  draw.line(P(185, 300), P(185, 720), stroke: 1.6pt)
  draw.line(P(235, 300), P(235, 720), stroke: 1.6pt)
  draw.line(P(310, 300), P(310, 720), stroke: 1.6pt)

  // 温度分布折线：第一层斜降，界面突变，第二层继续斜降
  draw.line(P(120, 270), P(205, 430), stroke: 2.4pt)
  draw.line(P(205, 430), P(205, 510), stroke: 2.4pt)
  draw.line(P(205, 510), P(320, 670), stroke: 2.4pt)

  // 底部 L 尺寸标注
  draw.line(P(120, 790), P(185, 790), stroke: 1.4pt)
  draw.line(P(185, 790), P(310, 790), stroke: 1.4pt)
  draw.line(P(120, 790), P(140, 782), stroke: 1.4pt)
  draw.line(P(120, 790), P(140, 798), stroke: 1.4pt)
  draw.line(P(185, 790), P(200, 782), stroke: 1.4pt)
  draw.line(P(185, 790), P(200, 798), stroke: 1.4pt)
  draw.content(P(150, 765), text(size: fs(22))[$L$], anchor: "center")
  draw.content(P(245, 765), text(size: fs(22))[$L$], anchor: "center")
  draw.content(P(340, 745), text(size: fs(22))[$x$], anchor: "center")

  // 子图题
  draw.content(P(190, 855), text(size: fs(23))[构型], anchor: "center")

  // =============== 右：Thermal circuit ===============
  let xa = 420
  let xb = 960
  let yT = 240
  let yB = 450
  // 回路
  draw.line(P(xa, yT), P(570, yT), stroke: 2pt)
  draw.line(P(630, yT), P(770, yT), stroke: 2pt)
  draw.line(P(835, yT), P(xb, yT), stroke: 2pt)
  draw.line(P(xa, yT), P(xa, yB), stroke: 2pt)
  draw.line(P(xb, yT), P(xb, yB), stroke: 2pt)
  draw.line(P(xa, yB), P(580, yB), stroke: 2pt)
  draw.line(P(xa, yB), P(580, yB), stroke: 2pt)
  draw.line(P(xa, yB), P(580, yB), stroke: 2pt)
  draw.line(P(580, yB), P(900, yB), stroke: 2pt)
  draw.line(P(xb, yB), P(900, yB), stroke: 2pt)
  // 电池
  for i in range(4) {
    let x = 590 + i * 18
    let h = if calc.rem(i, 2) == 0 { 52 } else { 28 }
    draw.line(P(x, yB - h / 2), P(x, yB + h / 2), stroke: 2.8pt)
  }
  draw.content(P(650, 520), text(size: fs(24))[$Delta T$], anchor: "center")
  // 两只导热电阻与接触电阻
  hres(480, 570, yT)
  draw.content(P(525, 195), text(size: fs(22))[$R = L / k$], anchor: "center")
  hres(770, 860, yT)
  draw.content(P(820, 195), text(size: fs(22))[$R = L / k$], anchor: "center")
  draw.content(P(690, 305), text(size: fs(22))[$R_c = 1 / h_c$], anchor: "center")
  // 中间接触电阻（小锯齿）
  let pts = ()
  for i in range(9) {
    let x = 635 + 65 * i / 8
    let dy = if calc.rem(i, 2) == 1 { -12 } else { 0 }
    pts.push(P(x, yT + dy))
  }
  draw.line(..pts, stroke: 2pt)

  // 子图题
  draw.content(P(680, 855), text(size: fs(23))[热路], anchor: "center")
})
