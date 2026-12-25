// =====================================================================
// 图 10.34 —— 正方形截面腔体（0.25 m × 0.25 m）内置同心圆管（直径 0.1 m）
// 原图：figures/fig10-34-zh.png（578×580）
// 说明：腔壁编号 1（底）、2（右）、3（顶）、4（左），圆管表面为 5。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 578
#let H = 580
#let wcm = 9.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 正方形腔体 =================
  rect(182, 90, 500, 410, stroke: st(ink, 3.0pt))
  // 中心线（点划线）
  draw.line(P(182, 250), P(510, 250), stroke: st(ink, 1.2pt, dash: (14pt, 5pt, 3pt, 5pt)))
  draw.line(P(340, 45), P(340, 455), stroke: st(ink, 1.2pt, dash: (14pt, 5pt, 3pt, 5pt)))
  // 圆管 5
  draw.circle(P(340, 250), radius: 100 * u, stroke: st(ink, 2.6pt))
  // 圆心十字
  draw.line(P(330, 250), P(350, 250), stroke: st(ink, 1.2pt))
  draw.line(P(340, 240), P(340, 260), stroke: st(ink, 1.2pt))
  txt(340, 235, [5], size: 10pt)

  // 腔壁编号
  txt(275, 70, [3], size: 10pt)
  txt(520, 180, [2], size: 10pt)
  txt(165, 380, [4], size: 10pt)
  txt(455, 445, [1], size: 10pt)

  // ================= 尺寸标注 =================
  // 圆管直径 0.1 m
  pl(((240, 250), (240, 390)), stroke: st(ink, 1.0pt))
  pl(((440, 250), (440, 390)), stroke: st(ink, 1.0pt))
  arr((240, 375), (335, 375), t: 1.1pt, scale: 0.55)
  arr((440, 375), (350, 375), t: 1.1pt, scale: 0.55)
  txt(340, 385, [0.1 m], size: 10pt)

  // 腔高 0.25 m（左侧）
  pl(((182, 90), (80, 90)), stroke: st(ink, 1.0pt))
  pl(((182, 410), (80, 410)), stroke: st(ink, 1.0pt))
  arr((105, 95), (105, 190), t: 1.2pt, scale: 0.55)
  arr((105, 405), (105, 310), t: 1.2pt, scale: 0.55)
  txt(120, 255, [0.25 m], size: 10pt)

  // 腔宽 0.25 m（底部）
  pl(((182, 410), (182, 495)), stroke: st(ink, 1.0pt))
  pl(((500, 410), (500, 495)), stroke: st(ink, 1.0pt))
  arr((187, 480), (330, 480), t: 1.2pt, scale: 0.55)
  arr((495, 480), (360, 480), t: 1.2pt, scale: 0.55)
  txt(355, 490, [0.25 m], size: 10pt)
})
