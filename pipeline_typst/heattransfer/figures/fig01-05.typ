// =====================================================================
// 图 1.5 —— 气体层内的导热温度分布（热壁与冷壁之间）
// 原图：figures/fig01-05.png（1028×722 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 722
#let u = W / 1028
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1028, 722), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(180, 620), P(180, 100), stroke: 2pt)
  draw.line(P(180, 620), P(900, 620), stroke: 2pt)
  draw.line(P(180, 100), P(171, 120), stroke: 2pt)
  draw.line(P(180, 100), P(189, 120), stroke: 2pt)
  draw.line(P(900, 620), P(878, 612), stroke: 2pt)
  draw.line(P(900, 620), P(878, 628), stroke: 2pt)
  draw.content(P(150, 90), text(size: fs(30))[$T$], anchor: "center")
  draw.content(P(930, 622), text(size: fs(30))[$x$], anchor: "center")

  // 左侧热壁（竖线 + 斜剖面线）
  draw.line(P(180, 220), P(180, 540), stroke: 2.4pt)
  for i in range(12) {
    let y = 230 + i * 28
    draw.line(P(180, y), P(155, y - 22), stroke: 1.4pt)
  }
  draw.content(P(115, 350), text(size: fs(28))[热], anchor: "center")
  draw.content(P(115, 388), text(size: fs(28))[壁面], anchor: "center")

  // 右侧冷壁
  draw.line(P(650, 220), P(650, 540), stroke: 2.4pt)
  for i in range(12) {
    let y = 230 + i * 28
    draw.line(P(650, y), P(675, y - 22), stroke: 1.4pt)
  }
  draw.content(P(730, 270), text(size: fs(28))[冷], anchor: "center")
  draw.content(P(730, 308), text(size: fs(28))[壁面], anchor: "center")

  // 气体区域内的点状散布
  let seed = (17, 31, 47, 59)
  for i in range(110) {
    let x = 195 + calc.rem(i * 73, 440)
    let y = 230 + calc.rem(i * 137, 300)
    draw.circle(P(x, y), radius: 1.6 * u * 1cm, fill: black, stroke: none)
  }
  draw.content(P(470, 280), text(size: fs(30))[气体], anchor: "center")

  // 温度分布曲线：左高右低，穿过两壁并延伸
  let tpts = (
    P(60, 245), P(180, 285), P(300, 345), P(420, 415),
    P(540, 478), P(650, 520), P(760, 550), P(880, 575),
  )
  draw.line(..tpts, stroke: 2.4pt, curve: "catmull-rom")

  // 斜率三角形 dT/dx 与底边 1
  draw.line(P(385, 410), P(385, 500), stroke: 1.6pt)
  draw.line(P(385, 500), P(510, 500), stroke: 1.6pt)
  draw.content(P(350, 420), text(size: fs(30))[$dif T / dif x$], anchor: "center")
  draw.content(P(448, 530), text(size: fs(28))[1], anchor: "center")

  // Temperature profile 箭头
  draw.line(P(790, 420), P(700, 460), stroke: 2pt)
  draw.line(P(700, 460), P(716, 455), stroke: 2pt)
  draw.line(P(700, 460), P(712, 472), stroke: 2pt)
  draw.content(P(800, 405), text(size: fs(27))[温度], anchor: "west")
  draw.content(P(800, 442), text(size: fs(27))[分布], anchor: "west")
})
