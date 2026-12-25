// =====================================================================
// 图 7.18 —— 粉末颗粒的形貌、粒度、微观组织、化学成分与物理性能
// 原图：figures/fig7.18.jpg（677×270）
// 结构：中央金色颗粒球（中心白字 颗粒），外绕黑色椭圆轨道与
//       六个蓝色节点，分别引出五组性能标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 270
#let kit = kit(W, H, wcm: 12.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 颗粒球底色（深褐）与随机金色粉末点
  circle(338, 140, 112, fill: rgb("#3a3324"), stroke: none)
  for i in range(420) {
    let a = (i * 137.508) * 1deg
    let rr = 108 * calc.sqrt(calc.rem(i * 0.6180339887, 1))
    let x = 338 + rr * calc.cos(a)
    let y = 140 + rr * calc.sin(a)
    let col = if calc.rem(i, 5) < 3 { rgb("#d7b45a") } else { rgb("#f0dca0") }
    circle(x, y, 1.6 + calc.rem(i * 0.37, 1) * 1.8, fill: col, stroke: none)
  }
  // 中央文字
  txt(338, 132, [颗粒], size: 30pt, fill: white, weight: "bold")

  // 黑色轨道（椭圆）
  ell(338, 140, 172, 42, ang: -16deg, stroke: st(black, 5.5pt))
  // 六个蓝色节点
  let nodes = ((252, 176), (300, 196), (411, 166), (566, 112), (513, 90))
  for (x, y) in nodes {
    circle(x, y, 7, fill: white, stroke: 2.2pt + rgb("#2a4a8a"))
  }
  circle(252, 176, 7, fill: white, stroke: 2.2pt + rgb("#2a4a8a"))

  // 五组文字标签
  txt(14, 144, [形貌], size: 11pt, anchor: "west")
  txt(30, 220, [粒径分布], size: 11pt, anchor: "west")
  txt(338, 258, [微观组织], size: 11pt)
  txt(420, 178, [化学], size: 10pt, anchor: "west")
  txt(420, 196, [成分], size: 10pt, anchor: "west")
  txt(430, 48, [物理性能：], size: 10pt, anchor: "west")
  txt(430, 66, [密度、流动性], size: 10pt, anchor: "west")
})
