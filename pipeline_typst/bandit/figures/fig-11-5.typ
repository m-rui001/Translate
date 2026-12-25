// =====================================================================
// 图 11.5 —— 不同学习率下 Exp3 的期望遗憾
// 原图：figures/fig-11-5.png（792×515，R 风格绘图）
// 伯努利赌博机（μ1 = 0.5、μ2 = 0.55），n = 10^5；
// 横轴为学习率（0..0.1），纵轴为期望遗憾（100..400）。
// 曲线先陡降后近似线性回升，按原图像素逐点量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 792
#let H = 515
#let WCM = 12.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")

#let pts = (
  (16, 40), (20, 98), (30, 207), (40, 289), (50, 348), (60, 386), (70, 411),
  (80, 427), (90, 440), (100, 448), (110, 453), (120, 456), (135, 458),
  (150, 456), (180, 451), (210, 443), (240, 431), (270, 419), (300, 408),
  (330, 398), (360, 385), (390, 377), (420, 368), (450, 357), (480, 349),
  (510, 341), (540, 334), (570, 325), (598, 316),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.2pt))

  // 坐标框
  rect(16, 15, 599, 498, fill: none, stroke: st(ink, 1.1pt))

  // 刻度
  for (x, lab) in ((16, "0"), (599, "0.1")) {
    ln((x, 15), (x, 24), stroke: st(ink, 1pt))
    ln((x, 498), (x, 489), stroke: st(ink, 1pt))
    txt(x, 513, lab, size: 10.5pt)
  }
  for (y, lab) in ((56, "400"), (167, "300"), (278, "200"), (390, "100")) {
    ln((16, y), (25, y), stroke: st(ink, 1pt))
    ln((599, y), (590, y), stroke: st(ink, 1pt))
    txt(10, y, lab, size: 10.5pt, anchor: "east")
  }

  // 图例框
  rect(615, 18, 777, 62, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(630, 41), P(683, 41), stroke: st(ink, 2.2pt))
  txt(695, 41, [Exp3], size: 11pt, anchor: "west")
})
