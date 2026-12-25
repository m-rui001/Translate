// =====================================================================
// 图 10.11 —— 由 1、2、3、4 四个表面组成的封闭腔
// 原图：figures/fig10-11-zh.png（818×444）
// 说明：面 1 为内表面（实线），面 3、面 4 为虚线表示的延伸面，
//       面 2 为带阴影的底面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 818
#let H = 444
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 面 1：正对观察者的矩形
  rect(205, 20, 500, 305, stroke: st(ink, 2.0pt))
  // 左侧墙面阴影短线
  for i in range(0, 8) {
    pl(((208 + i * 3, 40 + i * 2), (215 + i * 3, 105 + i * 2)), stroke: st(ink, 0.8pt))
  }
  // 面 3：右侧虚线矩形
  pl(((500, 20), (785, 20), (785, 305), (500, 305)), stroke: st(ink, 1.8pt, dash: (12pt, 6pt)))
  // 面 2：底面平行四边形（实线）
  pl(((500, 305), (785, 305), (585, 415), (300, 415)), stroke: st(ink, 2.0pt))
  // 交线附近斜线阴影
  for i in range(0, 10) {
    pl(((455 + i * 9, 305), (470 + i * 9, 328)), stroke: st(ink, 0.8pt))
  }
  // 面 4：左下虚线平行四边形
  pl(((205, 305), (300, 415), (60, 415), (205, 305)), stroke: st(ink, 1.8pt, dash: (12pt, 6pt)))
  pl(((60, 415), (60, 305), (205, 305)), stroke: st(ink, 1.8pt, dash: (12pt, 6pt)))
  // 水平投影虚线
  pl(((60, 415), (300, 415)), stroke: st(ink, 1.8pt, dash: (12pt, 6pt)))

  // 表面编号
  txt(350, 165, [1], size: 12pt)
  txt(530, 385, [2], size: 12pt)
  txt(645, 160, [3], size: 12pt)
  txt(220, 385, [4], size: 12pt)
})
