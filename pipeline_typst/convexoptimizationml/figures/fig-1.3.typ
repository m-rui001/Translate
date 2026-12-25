// 图 1.3 高斯利用观测确定谷神星轨道的方法（示意）
#set page(width: 12cm, height: 9.98cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 742
#let Hpx = 617
#let u = 12cm / Wpx

#context canvas(length: u, {
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let c-blue = rgb("#444da0")

  // 谷神星轨道（略呈椭圆的蓝色曲线）
  draw.circle(P(349, 326), radius: (261, 284), fill: none, stroke: (paint: c-blue, thickness: 1.6pt))

  // 太阳：橙色圆盘 + 浅色光晕
  draw.circle(P(351, 326), radius: 59, fill: rgb("#f6c27a"), stroke: none)
  draw.circle(P(351, 326), radius: 52, fill: rgb("#ee8a3c"), stroke: none)
  draw.circle(P(351, 326), radius: 34, fill: rgb("#f8bb63"), stroke: none)
  lbl(349, 330, [太阳], size: 11pt, fill: rgb("#5b2d12"))

  // 过太阳的三条虚线方向轴
  seg(351, 590, 351, 95, color: gray, thick: 0.7pt, dash: "dashed")
  arr(351, 330, 585, 330, color: gray, thick: 0.7pt, dash: "dashed")
  arr(351, 330, 175, 600, color: gray, thick: 0.7pt, dash: "dashed")

  // 背景小圆点（观测目标/星空）
  for p in ((188, 150), (61, 230), (143, 478), (287, 557), (420, 552), (510, 518), (579, 431), (608, 230), (555, 157)) {
    draw.circle(P(p.at(0), p.at(1)), radius: 3.6, fill: ink, stroke: none)
  }

  // 左右两颗星形观测点
  let star(cx, cy) = {
    let pts = ()
    for k in range(10) {
      let rr = if calc.odd(k) { 12 } else { 24 }
      let a = calc.pi * k / 5 - calc.pi / 2
      pts.push((cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
    }
    let pp = ()
    for p in pts { pp.push(P(p.at(0), p.at(1))) }
    draw.line(..pp, close: true, fill: lgreen, stroke: (paint: ink, thickness: 1.1pt))
    draw.circle(P(cx, cy), radius: 4, fill: ink, stroke: none)
  }
  star(91, 335)
  star(605, 333)
  lbl(62, 300, [$b_2$], size: 13pt, fill: ink)
  lbl(326, 103, [$b_2$], size: 13pt, fill: ink)

  // 轨道上的两个预测点 A2x / A1x 及蓝色箭头
  draw.circle(P(278, 32), radius: 4, fill: c-blue, stroke: none)
  draw.circle(P(520, 35), radius: 4, fill: c-blue, stroke: none)
  arr(91, 305, 275, 62, color: c-blue, thick: 1.2pt, scale: 0.35)
  arr(605, 305, 523, 65, color: c-blue, thick: 1.2pt, scale: 0.35)
  lbl(270, 18, [$A_2^x$], size: 14pt, fill: c-blue)
  lbl(540, 20, [$A_1^x$], size: 14pt, fill: c-blue)
  lbl(385, 105, [$b_1$], size: 13pt, fill: ink)
})
