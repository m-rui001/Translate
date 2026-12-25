// =====================================================================
// 图 11.19 —— 壁面 y = 0 处表面 s 的局部标注（原图裁切片段）
// 原图：figures/fig11-19.png（195×156）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 195
#let H = 156
#let wcm = 4.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 壁面线（右侧粗虚线，原图裁切）
  draw.line(P(150, 62), P(195, 62), stroke: st(ink, 5.0pt))
  txt(175, 30, [$s$], size: 10pt)
  // y = 0 标注
  txt(45, 80, [$y = 0$], size: 22pt, weight: "bold")
})
