// =====================================================================
// 图 26.2 —— 布雷格曼散度 D_f(x, y) 的几何含义
// 原图：figures/fig-26-2-fixed.png（479×420）
// 粗实线为凸函数 f(x)，虚线为 f 在 y 处的线性（切线）近似
// f(y) + ⟨x − y, ∇f(y)⟩；二者在 x 处的竖直差距即 D_f(x, y)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 479
#let H = 420
#let WCM = 11.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 函数 f 的采样点（由原图像素量取）
#let fpts = (
  (16, 336), (20, 333), (40, 332), (60, 332), (80, 327), (100, 323),
  (120, 317), (140, 311), (160, 303), (180, 295), (200, 284), (220, 273),
  (240, 260), (260, 247), (280, 232), (300, 216), (320, 200), (340, 182),
  (360, 162), (380, 142), (400, 120), (420, 97), (440, 74), (460, 49),
  (462, 47),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 切线（虚线）
  draw.line(P(16, 350), P(462, 208), stroke: st(ink, 2.2pt, dash: (7pt, 5pt)))
  // 凸函数 f（粗实线）
  draw.catmull(..fpts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 3.4pt))

  // 竖直虚线表示 D_f(x, y)
  draw.line(P(350, 172), P(350, 244), stroke: st(ink, 1.6pt, dash: (1.5pt, 4pt)))
  txt(368, 188, [$D_f (x, y)$], size: 14pt, anchor: "west")

  // 坐标框
  rect(16, 16, 462, 381, fill: none, stroke: st(ink, 1.1pt))
  ln((127, 381), (127, 368), stroke: st(ink, 1pt))
  ln((349, 381), (349, 368), stroke: st(ink, 1pt))
  txt(127, 404, [$y$], size: 14pt)
  txt(349, 404, [$x$], size: 14pt)
  ln((127, 16), (127, 28), stroke: st(ink, 1pt))
  ln((349, 16), (349, 28), stroke: st(ink, 1pt))
  ln((16, 323), (28, 323), stroke: st(ink, 1pt))
  ln((16, 208), (28, 208), stroke: st(ink, 1pt))

  // 图例框
  rect(30, 28, 363, 109, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(46, 51), P(104, 51), stroke: st(ink, 3.4pt))
  txt(118, 51, [$f(x)$], size: 14pt, anchor: "west")
  draw.line(P(46, 88), P(104, 88), stroke: st(ink, 2.2pt, dash: (7pt, 5pt)))
  txt(118, 88, [$f(y) + ⟨x - y, ∇f(y)⟩$], size: 13pt, anchor: "west")
})
