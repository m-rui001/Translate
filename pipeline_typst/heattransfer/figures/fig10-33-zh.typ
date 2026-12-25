// =====================================================================
// 图 10.33 —— 由竖壁 1、2、3 与底板 4、5 构成的开口腔体（0.4+0.4 m 等）
// 原图：figures/fig10-33-zh.png（888×892）
// 尺寸：竖壁分段 0.4 m、0.4 m，高 0.6 m；底板 0.8 m、0.6 m、1.2 m。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 888
#let H = 892
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 竖直后壁（三段 1、2、3） =================
  // 顶边
  draw.line(P(125, 375), P(600, 150), stroke: st(ink, 2.6pt))
  // 底边
  draw.line(P(125, 600), P(600, 380), stroke: st(ink, 2.6pt))
  // 竖边与分隔线
  draw.line(P(125, 375), P(125, 600), stroke: st(ink, 2.6pt))
  draw.line(P(285, 305), P(285, 535), stroke: st(ink, 2.4pt))
  draw.line(P(455, 230), P(455, 445), stroke: st(ink, 2.4pt))
  draw.line(P(600, 150), P(600, 380), stroke: st(ink, 2.6pt))
  txt(210, 470, [1], size: 10pt)
  txt(365, 400, [2], size: 10pt)
  txt(530, 320, [3], size: 10pt)

  // 壁面阴影短线
  for i in range(0, 7) {
    pl(((555 + i * 3, 180 + i * 2), (575 + i * 3, 250 + i * 2)), stroke: st(ink, 1.0pt))
  }
  for i in range(0, 8) {
    pl(((140 + i * 4, 540 + i * 2), (165 + i * 4, 590 + i * 2)), stroke: st(ink, 1.0pt))
  }
  for i in range(0, 6) {
    pl(((470 + i * 4, 400 + i * 2), (520 + i * 4, 420 + i * 2)), stroke: st(ink, 1.0pt))
  }
  // 角部小方块
  rect(455, 330, 480, 355, fill: white, stroke: st(ink, 1.2pt))

  // ================= 底板 4 与 5 =================
  // 前沿与侧沿
  draw.line(P(125, 600), P(360, 790), stroke: st(ink, 2.6pt))
  draw.line(P(360, 790), P(600, 590), stroke: st(ink, 2.6pt))
  draw.line(P(600, 590), P(855, 430), stroke: st(ink, 2.6pt))
  draw.line(P(600, 380), P(855, 430), stroke: st(ink, 2.6pt))
  draw.line(P(360, 790), P(855, 430), stroke: st(ink, 2.2pt))
  // 4 与 5 分隔线
  draw.line(P(360, 790), P(600, 590), stroke: st(ink, 2.6pt))
  txt(340, 640, [4], size: 10pt)
  txt(640, 520, [5], size: 10pt)

  // 底板阴影短线
  for i in range(0, 8) {
    pl(((215 + i * 8, 600 + i * 5), (270 + i * 8, 625 + i * 5)), stroke: st(ink, 1.0pt))
  }
  for i in range(0, 8) {
    pl(((610 + i * 8, 370 + i * 2), (700 + i * 8, 395 + i * 2)), stroke: st(ink, 1.0pt))
  }
  for i in range(0, 6) {
    pl(((290 + i * 6, 760 + i * 2), (360 + i * 6, 785 + i * 2)), stroke: st(ink, 1.0pt))
  }

  // ================= 尺寸标注 =================
  // 顶部分段 0.4 m、0.4 m
  arr((90, 330), (170, 290), t: 1.2pt, both: true, scale: 0.55)
  txt(105, 270, [0.4 m], size: 9pt, angle: -22deg)
  arr((270, 250), (360, 205), t: 1.2pt, both: true, scale: 0.55)
  txt(290, 185, [0.4 m], size: 9pt, angle: -22deg)
  arr((500, 150), (625, 90), t: 1.2pt, both: true, scale: 0.55)
  txt(535, 120, [0.4 m], size: 9pt, angle: -22deg)
  // 右侧高度 0.6 m
  pl(((600, 150), (680, 150)), stroke: st(ink, 1.0pt))
  pl(((600, 380), (680, 380)), stroke: st(ink, 1.0pt))
  arr((655, 120), (655, 147), t: 1.2pt, scale: 0.55)
  arr((655, 410), (655, 383), t: 1.2pt, scale: 0.55)
  txt(665, 300, [0.6 m], size: 9pt, anchor: "west")

  // 底部尺寸 0.8 m、0.6 m、1.2 m
  pl(((125, 600), (130, 855)), stroke: st(ink, 1.0pt))
  arr((130, 700), (360, 790), t: 1.2pt, scale: 0.55)
  arr((360, 790), (130, 745), t: 1.2pt, scale: 0.55)
  txt(185, 755, [0.8 m], size: 9pt, angle: 20deg)
  // 0.6 m（右向）
  pl(((360, 790), (360, 870)), stroke: st(ink, 1.0pt))
  pl(((600, 590), (600, 650)), stroke: st(ink, 1.0pt))
  arr((370, 720), (590, 630), t: 1.2pt, scale: 0.55)
  arr((600, 630), (395, 700), t: 1.2pt, scale: 0.55)
  txt(485, 665, [0.6 m], size: 9pt, angle: -24deg)
  // 1.2 m
  pl(((600, 590), (600, 830)), stroke: st(ink, 1.0pt))
  pl(((855, 430), (855, 560)), stroke: st(ink, 1.0pt))
  arr((690, 750), (850, 590), t: 1.2pt, scale: 0.55)
  arr((855, 570), (680, 660), t: 1.2pt, scale: 0.55)
  txt(790, 650, [1.2 m], size: 9pt, angle: -34deg)
})
