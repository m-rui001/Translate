// =====================================================================
// 图 12.1 —— Exp3 与 Exp3-IX 在伯努利赌博机上的比较
// 原图：figures/fig-12-1.png（740×437，R 风格绘图）
// 横轴为学习率（0..0.5），纵轴为期望遗憾（0.5..2）：
// 点线 Exp3，实线 Exp3-IX。两条曲线均由原图像素逐点量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 740
#let H = 437
#let WCM = 12.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// Exp3-IX（实线）
#let ix = (
  (16, 420), (24, 395), (30, 381), (40, 302), (50, 232), (60, 148), (70, 107),
  (80, 82), (90, 64), (100, 53), (110, 48), (120, 48), (145, 54), (170, 67),
  (195, 74), (220, 87), (245, 99), (270, 110), (295, 123), (320, 135),
  (345, 146), (370, 157), (395, 167), (420, 176), (445, 185), (470, 193),
  (495, 200), (508, 204),
)
// Exp3（点线）
#let exp3 = (
  (16, 418), (30, 380), (40, 325), (50, 246), (60, 190), (70, 157), (80, 140),
  (90, 133), (100, 129), (110, 128), (120, 127), (145, 140), (170, 143),
  (195, 150), (220, 160), (245, 166), (270, 172), (295, 178), (320, 186),
  (345, 189), (370, 191), (395, 194), (420, 197), (445, 203), (470, 206),
  (508, 212),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(..exp3.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.8pt, dash: (2.5pt, 3pt)))
  draw.line(..ix.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.4pt))

  // 坐标框
  rect(16, 16, 508, 420, fill: none, stroke: st(ink, 1.1pt))

  // 刻度
  for (x, lab) in ((16, "0.0"), (114, "0.1"), (212, "0.2"), (311, "0.3"), (409, "0.4"), (508, "0.5")) {
    ln((x, 16), (x, 24), stroke: st(ink, 1pt))
    ln((x, 420), (x, 412), stroke: st(ink, 1pt))
    txt(x, 433, lab, size: 10pt)
  }
  for (y, lab) in ((327, "0.5"), (236, "1"), (145, "1.5"), (54, "2")) {
    ln((16, y), (24, y), stroke: st(ink, 1pt))
    ln((508, y), (500, y), stroke: st(ink, 1pt))
    txt(10, y, lab, size: 10pt, anchor: "east")
  }

  // 图例框
  rect(522, 18, 723, 102, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(535, 43), P(588, 43), stroke: st(ink, 1.8pt, dash: (2.5pt, 3pt)))
  txt(600, 43, [Exp3], size: 10.5pt, anchor: "west")
  draw.line(P(535, 80), P(588, 80), stroke: st(ink, 2.4pt))
  txt(600, 80, [Exp3-IX], size: 10.5pt, anchor: "west")
})
