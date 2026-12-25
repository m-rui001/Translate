// =====================================================================
// 图 10.30 —— 由三个竖壁（1、2、3）与底板 4 组成的开口腔体构型
// 原图：figures/fig10-30-zh.png（1450×650）
// 尺寸：高 0.6 m，竖壁分段 0.4 m、0.4 m，底板 1.2 m（及 1/2 m 标注）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1450
#let H = 650
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 竖直后壁（分为 1、2、3 三段） =================
  // 竖壁外框（斜投影，向右上收拢）
  let walltop = ((505, 275), (795, 165), (820, 175), (530, 292))
  pl(walltop, fill: white, stroke: st(ink, 2.2pt), close: true)
  // 三段竖直分隔线
  draw.line(P(505, 275), P(505, 430), stroke: st(ink, 2.4pt))
  draw.line(P(600, 240), P(600, 400), stroke: st(ink, 2.4pt))
  draw.line(P(690, 208), P(690, 372), stroke: st(ink, 2.4pt))
  draw.line(P(505, 430), P(600, 400), stroke: st(ink, 2.4pt))
  draw.line(P(600, 400), P(690, 372), stroke: st(ink, 2.4pt))
  draw.line(P(690, 372), P(820, 430), stroke: st(ink, 2.4pt))
  // 壁顶边
  draw.line(P(505, 275), P(795, 165), stroke: st(ink, 2.4pt))
  draw.line(P(820, 430), P(1080, 330), stroke: st(ink, 2.4pt))
  // 竖壁右侧竖边
  draw.line(P(790, 165), P(790, 340), stroke: st(ink, 2.4pt))

  // 表面编号
  txt(540, 350, [1], size: 10pt)
  txt(645, 315, [2], size: 10pt)
  txt(740, 280, [3], size: 10pt)
  txt(890, 430, [4], size: 10pt)

  // 壁面阴影短线
  for i in range(0, 6) {
    pl(((758 + i * 3, 185 + i * 2), (775 + i * 3, 250 + i * 2)), stroke: st(ink, 1.0pt))
  }
  for i in range(0, 7) {
    pl(((760 + i * 3, 360 + i * 2), (795 + i * 3, 385 + i * 2)), stroke: st(ink, 1.0pt))
  }
  for i in range(0, 8) {
    pl(((700 + i * 4, 420 - i * 2), (750 + i * 4, 445 - i * 2)), stroke: st(ink, 1.0pt))
  }
  for i in range(0, 6) {
    pl(((660 + i * 4, 540 - i * 3), (690 + i * 4, 555 - i * 3)), stroke: st(ink, 1.0pt))
  }

  // ================= 底板 4 =================
  let floor = ((505, 430), (820, 430), (1085, 330), (770, 330))
  pl(floor, fill: white, stroke: st(ink, 2.2pt), close: true)
  draw.line(P(690, 372), P(950, 280), stroke: st(ink, 1.2pt))
  txt(880, 425, [4], size: 10pt)

  // ================= 尺寸标注 =================
  // 顶部 0.4 m（两段）
  arr((630, 120), (705, 95), t: 1.2pt, both: true, scale: 0.55)
  txt(640, 75, [0.4 m], size: 9pt, angle: -20deg)
  arr((735, 75), (795, 50), t: 1.2pt, both: true, scale: 0.55)
  txt(800, 55, [0.4 m], size: 9pt, angle: -12deg)
  // 右侧高度 0.6 m
  pl(((820, 175), (870, 175)), stroke: st(ink, 1.0pt))
  pl(((820, 430), (870, 430)), stroke: st(ink, 1.0pt))
  arr((855, 140), (855, 172), t: 1.2pt, scale: 0.55)
  arr((855, 465), (855, 433), t: 1.2pt, scale: 0.55)
  txt(865, 300, [0.6 m], size: 9pt, anchor: "west")
  // 底部 1/2 m 与 1.2 m
  pl(((505, 430), (505, 590)), stroke: st(ink, 1.0pt))
  pl(((690, 372), (690, 600)), stroke: st(ink, 1.0pt))
  arr((505, 575), (590, 575), t: 1.2pt, scale: 0.55)
  arr((690, 575), (605, 575), t: 1.2pt, scale: 0.55)
  txt(580, 565, [$1/2$], size: 9pt)
  txt(600, 605, [m], size: 9pt)
  // 1.2 m
  pl(((690, 372), (780, 550)), stroke: st(ink, 0.9pt, dash: (8pt, 5pt)))
  arr((700, 590), (1120, 470), t: 1.2pt, both: true, scale: 0.55)
  txt(1020, 555, [1.2 m], size: 9pt, angle: -15deg)

  // 左下角文字
  txt(185, 540, [构型], size: 10pt)
})
