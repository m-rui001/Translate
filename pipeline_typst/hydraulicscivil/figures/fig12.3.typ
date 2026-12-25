// =====================================================================
// 图 12.3 —— 一维可压缩/不可压缩流动控制体（微元 dx）的动量与质量守恒
// 原图：figures/fig12.3.png（953×407）
// 虚线为管轴线（与水平成 δ 角），灰色平行四边形为控制体。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 953
#let H = 407
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#let dash-pat = (7pt, 4pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 倾斜管轴线（虚线）与右端水平参考虚线
  draw.line(P(10, 78), P(920, 328), stroke: st(ink, 1.4pt, dash: dash-pat))
  draw.line(P(760, 328), P(920, 328), stroke: st(ink, 1.4pt, dash: dash-pat))

  // 控制体（灰色平行四边形）
  pl(((420, 160), (580, 200), (545, 300), (385, 260)),
    stroke: st(ink, 1.3pt, dash: (3pt, 2pt)), fill: rgb("#e8e8e8"), close: true)

  // 流入/流出动量通量箭头
  arr((60, 100), (400, 192), t: 1.4pt, scale: 0.65)
  arr((560, 228), (760, 283), t: 1.4pt, scale: 0.65)

  // 截面与速度
  txt(500, 148, [$A$], size: 16pt)
  arr((485, 210), (485, 242), t: 1.3pt, scale: 0.55)
  txt(510, 225, [$w$], size: 15pt)
  draw.line(P(460, 170), P(460, 198), stroke: st(ink, 1.2pt, dash: (4pt, 2pt)))
  draw.line(P(420, 160), P(460, 170), stroke: st(ink, 1.2pt, dash: (4pt, 2pt)))

  // 微元长度 dx 标注
  draw.line(P(350, 262), P(530, 322), stroke: st(ink, 1.2pt))
  draw.line(P(350, 262), P(360, 274), stroke: st(ink, 1.2pt))
  draw.line(P(530, 322), P(540, 334), stroke: st(ink, 1.2pt))
  txt(450, 300, [$d x$], size: 15pt)

  // 倾角 δ
  draw.line(P(760, 300), P(760, 328), stroke: st(ink, 1.2pt))
  txt(790, 305, [$δ$], size: 17pt)

  // 流入端表达式
  txt(270, 90, [$ρ v A + (∂(ρ v A))/(∂ x) (−(d x)/2)$], size: 16pt)
  // 流出端表达式
  txt(810, 235, [$ρ v A + (∂(ρ v A))/(∂ x) (+(d x)/2)$], size: 16pt)
})
