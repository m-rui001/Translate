// =====================================================================
// 图 2.4 —— 任意体积 R 内的热源与表面 S 上的热流（傅里叶定律）
// 原图：figures/fig02-04.png（1128×599 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 599
#let u = W / 1128
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1128, 599), fill: white, stroke: none)

  // 不规则体积 R 的边界 S
  let pts = (
    P(130, 350), P(165, 245), P(260, 175), P(400, 130), P(560, 115),
    P(730, 135), P(850, 200), P(895, 300), P(880, 420), P(800, 500),
    P(670, 545), P(520, 555), P(380, 530), P(250, 480), P(165, 430),
  )
  draw.line(..pts, close: true, fill: white, stroke: 2.2pt, curve: "catmull-rom")
  // 边界内点线阴影（下半圈）
  for i in range(26) {
    let a = 130 + i * 4.6
    let x = 500 + 370 * calc.cos(a * 1deg)
    let y = 340 + 220 * calc.sin(a * 1deg)
    if y > 330 {
      draw.circle(P(x, y), radius: 1.6 * u * 1cm, fill: black, stroke: none)
    }
  }

  // 区域标注 S 与 R
  draw.content(P(470, 110), text(size: fs(30))[$S$], anchor: "center")
  draw.content(P(300, 300), text(size: fs(30))[$R$], anchor: "center")

  // 表面微元 dS（平行四边形）
  let dsp = (P(610, 240), P(690, 200), P(740, 255), P(655, 300))
  draw.line(..dsp, close: true, fill: white, stroke: 1.8pt)
  // 微元中心点
  draw.circle(P(672, 250), radius: 6 * u * 1cm, fill: black, stroke: none)
  // 外法线 n 箭头
  draw.line(P(672, 250), P(800, 150), stroke: 2pt)
  draw.line(P(800, 150), P(778, 158), stroke: 2pt)
  draw.line(P(800, 150), P(780, 170), stroke: 2pt)
  draw.content(P(815, 130), text(size: fs(26))[$arrow(n)$], anchor: "center")
  // 热流 q = -k ∇T 箭头
  draw.line(P(672, 250), P(855, 270), stroke: 2pt)
  draw.line(P(855, 270), P(832, 260), stroke: 2pt)
  draw.line(P(855, 270), P(832, 280), stroke: 2pt)
  draw.content(P(870, 290), text(size: fs(24))[$arrow(q) = -k arrow(nabla) T$], anchor: "west")
  // dS 引线与标注
  draw.line(P(610, 275), P(565, 300), stroke: 1.4pt)
  draw.content(P(555, 300), text(size: fs(26))[$dif S$], anchor: "east")

  // 内部热源点（实心圆 + 波纹虚线引线）
  let sx = 750
  let sy = 410
  draw.circle(P(sx, sy), radius: 8 * u * 1cm, fill: black, stroke: none)
  draw.line(..(P(sx + 10, sy), P(sx + 32, sy - 15), P(sx + 38, sy + 8), P(sx + 62, sy - 8), P(sx + 85, sy + 8)), curve: "catmull-rom", stroke: 1.6pt)
  draw.line(P(sx + 85, sy + 8), P(sx + 130, sy + 30), stroke: 2pt)
  draw.line(P(sx + 130, sy + 30), P(sx + 180, sy + 30), stroke: 2pt)
  draw.content(P(840, 380), text(size: fs(23))[存在热], anchor: "west")
  draw.content(P(840, 415), text(size: fs(23))[源 $dot(q)(arrow(r)) thin "W/m"^3$], anchor: "west")
  draw.content(P(840, 460), text(size: fs(23))[分布于 R], anchor: "west")

  // 微元体 dR（虚线小立方体）
  draw.line(P(560, 390), P(610, 385), P(625, 425), P(575, 430), close: true, stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  draw.line(P(575, 430), P(570, 445), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  draw.line(P(610, 385), P(625, 395), P(625, 425), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  draw.line(P(625, 395), P(570, 400), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  draw.line(P(570, 445), P(585, 455), P(625, 448), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  draw.content(P(640, 455), text(size: fs(24))[$dif R$], anchor: "west")
})
