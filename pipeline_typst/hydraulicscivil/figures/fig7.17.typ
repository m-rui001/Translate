// =====================================================================
// 图 7.17 —— 静水佯谬示例（Example / Hydrostatic paradox 容器剖面）
// 原图：figures/fig7.17.png（888×809），右侧文字在原图中被裁切（"not a p"）。
// 容器上部宽 2.0 m、下部宽 3.0 m，总高 3.5 m（2.5 m + 1.0 m? 图中标 2.5 m/2.5 m）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 888
#let H = 809
#let k = kit(W, H, wcm: 13.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let olive = rgb("#a4ac8e")
#let blue = rgb("#1f77b4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 上部示例文字（原图右侧被裁切） ============
  draw.rect(P(25, 20), P(178, 68), fill: olive, stroke: none)
  txt(32, 48, [示例], size: 16pt, anchor: "west")
  txt(20, 125, [静水压力悖论], size: 19pt, anchor: "west")
  txt(20, 200, [为说明静水压力悖论实际上并不矛盾，], size: 13pt, anchor: "west")
  txt(20, 240, [考虑一个对称容器（见图 7.17）。], size: 13pt, anchor: "west")

  // ============ 容器剖面 ============
  // 上部窄颈（2.0 m）
  draw.line(P(595, 388), P(595, 523), P(680, 523), P(680, 388), stroke: st(ink, 2.4pt))
  // 下部扩大（3.0 m）
  draw.line(P(595, 523), P(508, 652), P(508, 740), stroke: st(ink, 2.4pt))
  draw.line(P(680, 523), P(786, 652), P(786, 740), stroke: st(ink, 2.4pt))
  // 底部地面
  draw.line(P(430, 740), P(888, 740), stroke: st(ink, 2.4pt))
  let x = 432
  while x < 870 {
    draw.line(P(x, 742), P(x + 22, 764), stroke: st(ink, 1.8pt))
    draw.line(P(x + 22, 742), P(x, 764), stroke: st(ink, 1.8pt))
    draw.line(P(x + 11, 764), P(x + 11, 780), stroke: st(ink, 1.6pt))
    x += 30
  }
  // 水位与三角符号
  draw.line(P(595, 450), P(680, 450), stroke: st(blue, 2.2pt))
  draw.line(P(625, 434), P(642, 434), P(633.5, 450), close: true, fill: blue, stroke: st(blue, 1pt))
  draw.line(P(628, 456), P(639, 456), stroke: st(blue, 1.6pt))
  draw.line(P(630, 461), P(637, 461), stroke: st(blue, 1.6pt))

  // 2.0 m 尺寸
  draw.line(P(590, 378), P(688, 378), stroke: st(ink, 2.2pt))
  draw.line(P(582, 386), P(598, 370), stroke: st(ink, 2.4pt))
  draw.line(P(680, 386), P(696, 370), stroke: st(ink, 2.4pt))
  txt(633, 352, [2.0m], size: 18pt)

  // 3.0 m 尺寸（中间虚线 + 尺寸线）
  draw.line(P(640, 450), P(640, 690), stroke: st(ink, 1.8pt, dash: (5pt, 4pt)))
  draw.line(P(634, 680), P(770, 680), stroke: st(ink, 2.2pt))
  draw.line(P(626, 688), P(642, 672), stroke: st(ink, 2.4pt))
  draw.line(P(762, 688), P(778, 672), stroke: st(ink, 2.4pt))
  txt(700, 668, [3.0m], size: 18pt)

  // 右侧高度尺寸 2.5 m、2.5 m（旋转文字）+ 顶部 3.5 m 标注
  draw.line(P(812, 420), P(812, 700), stroke: st(ink, 2.0pt))
  draw.line(P(804, 426), P(820, 412), stroke: st(ink, 2.2pt))
  draw.line(P(804, 590), P(820, 576), stroke: st(ink, 2.2pt))
  draw.line(P(804, 708), P(820, 694), stroke: st(ink, 2.2pt))
  txt(830, 500, [2.5m], size: 17pt, angle: -90deg)
  txt(830, 648, [2.5m], size: 17pt, angle: -90deg)
  txt(830, 400, [3.5m], size: 17pt, angle: -90deg)
  draw.line(P(852, 380), P(852, 410), stroke: st(ink, 2.0pt))
})
