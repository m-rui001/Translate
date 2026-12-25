// =====================================================================
// 图 10.29 —— 由表面 1、2、3、4 围成的长形腔体（2 m × 3 m × 0.8 m）
// 原图：figures/fig10-29-zh.png（952×439）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 952
#let H = 439
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 长方体腔体（斜投影） =================
  // 前面（表面 1）
  let f = ((28, 245), (322, 305), (322, 395), (28, 380))
  pl(f, fill: white, stroke: st(ink, 2.6pt), close: true)
  // 顶面
  let top = ((28, 245), (575, 75), (790, 85), (322, 305))
  pl(top, fill: white, stroke: st(ink, 2.6pt), close: true)
  // 右侧面（表面 3）
  let right = ((322, 305), (790, 85), (790, 195), (322, 395))
  pl(right, fill: white, stroke: st(ink, 2.6pt), close: true)
  // 后端可见短边
  pl(((575, 75), (575, 175)), stroke: st(ink, 2.2pt))
  // 隐藏边（虚线）：后面底边与左后竖边
  pl(((28, 380), (575, 185)), stroke: st(ink, 1.4pt, dash: (14pt, 8pt)))
  pl(((575, 185), (790, 195)), stroke: st(ink, 1.4pt, dash: (14pt, 8pt)))

  // 表面 2（左后内壁）与表面 4（底面）
  txt(520, 135, [2], size: 10pt)
  txt(560, 205, [4], size: 10pt)
  txt(650, 105, [3], size: 10pt)
  txt(115, 300, [1], size: 11pt)

  // 表面阴影短线
  for i in range(0, 7) {
    pl(((40 + i * 3, 290 + i * 2), (48 + i * 3, 340 + i * 2)), stroke: st(ink, 1.0pt))
  }
  for i in range(0, 7) {
    pl(((515 + i * 4, 105 + i * 2), (532 + i * 4, 150 + i * 2)), stroke: st(ink, 1.0pt))
  }
  for i in range(0, 8) {
    pl(((530 + i * 3, 180 + i * 1), (560 + i * 4, 200 + i * 1)), stroke: st(ink, 1.0pt))
  }
  for i in range(0, 7) {
    pl(((370 + i * 4, 335 - i * 2), (395 + i * 4, 360 - i * 2)), stroke: st(ink, 1.0pt))
  }

  // ================= 尺寸标注 =================
  // 底部 2 m
  pl(((28, 395), (28, 420)), stroke: st(ink, 1.0pt))
  pl(((322, 395), (322, 420)), stroke: st(ink, 1.0pt))
  arr((28, 405), (175, 405), t: 1.2pt, scale: 0.6)
  arr((322, 405), (220, 405), t: 1.2pt, scale: 0.6)
  txt(185, 408, [2 m], size: 10pt)
  // 斜向 3 m
  arr((345, 390), (795, 275), t: 1.2pt, both: true, scale: 0.6)
  txt(575, 330, [3 m], size: 10pt)
  // 右侧高度 0.8 m
  pl(((790, 85), (835, 85)), stroke: st(ink, 1.0pt))
  pl(((790, 195), (835, 195)), stroke: st(ink, 1.0pt))
  arr((825, 40), (825, 82), t: 1.2pt, scale: 0.6)
  arr((825, 240), (825, 198), t: 1.2pt, scale: 0.6)
  txt(830, 130, [0.8 m], size: 10pt, anchor: "west")
})
