// =====================================================================
// 图 12.13 —— 水锤算例说明框与两水池—引水管道系统示意
// 原图：figures/fig12.13.png（1198×587）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1198
#let H = 587
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let cyan = rgb("#168cbd")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 蓝色说明框 ----------------
  rect(20, 18, 1170, 146, fill: cyan, stroke: none)
  txt(55, 45, [可通过所提供的 Octave 例程按此示例操作：],
    size: 13pt, anchor: "west")
  txt(55, 82, [在主程序中运行 waterHammer.m。代入参数并逐],
    size: 13pt, anchor: "west")
  txt(55, 119, [步计算，改变输入值并观察结果变化。],
    size: 13pt, anchor: "west")

  // ---------------- 左水池 ----------------
  draw.line(P(285, 240), P(285, 395), stroke: st(ink, 1.4pt))
  draw.line(P(285, 395), P(405, 395), stroke: st(ink, 1.4pt))
  draw.line(P(405, 240), P(405, 395), stroke: st(ink, 1.4pt))
  draw.line(P(285, 255), P(405, 255), stroke: st(wblue, 1.5pt))
  // 水位符号
  draw.line(P(340, 245), P(355, 262), stroke: st(wblue, 1.2pt))
  draw.line(P(370, 245), P(355, 262), stroke: st(wblue, 1.2pt))
  draw.line(P(340, 245), P(370, 245), stroke: st(wblue, 1.2pt))
  draw.line(P(342, 268), P(368, 268), stroke: st(wblue, 1.2pt))
  draw.line(P(348, 274), P(362, 274), stroke: st(wblue, 1.2pt))

  // 左高程 312m 与 5.0m 标注
  pl(((428, 250), (452, 250), (440, 264)), stroke: st(ink, 1.3pt), close: true)
  txt(470, 250, [312m], size: 17pt, anchor: "west")
  draw.line(P(430, 255), P(430, 395), stroke: st(ink, 1.3pt))
  draw.line(P(430, 255), P(420, 265), stroke: st(ink, 1.3pt))
  draw.line(P(430, 255), P(440, 265), stroke: st(ink, 1.3pt))
  draw.line(P(430, 395), P(420, 385), stroke: st(ink, 1.3pt))
  draw.line(P(430, 395), P(440, 385), stroke: st(ink, 1.3pt))
  txt(428, 318, [5.0m], size: 17pt, anchor: "east")

  // ---------------- 管道 ----------------
  draw.line(P(405, 382), P(690, 520), stroke: st(ink, 1.5pt))
  draw.line(P(405, 398), P(690, 536), stroke: st(ink, 1.5pt))
  // 管端箭头/折断符号
  pl(((676, 505), (700, 520), (678, 522)), stroke: st(ink, 1.3pt), close: true)
  // 管长 L=6000m（沿管轴旋转）
  draw.content(P(540, 455), anchor: "center",
    rotate(26deg, reflow: true, text(size: 18pt)[$L = 6000 "m"$]))

  // ---------------- 右水池 ----------------
  draw.line(P(705, 395), P(705, 545), stroke: st(ink, 1.4pt))
  draw.line(P(705, 545), P(835, 545), stroke: st(ink, 1.4pt))
  draw.line(P(835, 395), P(835, 545), stroke: st(ink, 1.4pt))
  draw.line(P(705, 410), P(835, 410), stroke: st(wblue, 1.5pt))
  draw.line(P(760, 400), P(775, 417), stroke: st(wblue, 1.2pt))
  draw.line(P(790, 400), P(775, 417), stroke: st(wblue, 1.2pt))
  draw.line(P(760, 400), P(790, 400), stroke: st(wblue, 1.2pt))
  draw.line(P(762, 423), P(788, 423), stroke: st(wblue, 1.2pt))
  draw.line(P(768, 429), P(782, 429), stroke: st(wblue, 1.2pt))

  // 右高程 298m 与 5.0m 标注
  pl(((675, 404), (699, 404), (687, 418)), stroke: st(ink, 1.3pt), close: true)
  txt(668, 405, [298m], size: 17pt, anchor: "east")
  draw.line(P(858, 410), P(858, 545), stroke: st(ink, 1.3pt))
  draw.line(P(858, 410), P(848, 420), stroke: st(ink, 1.3pt))
  draw.line(P(858, 410), P(868, 420), stroke: st(ink, 1.3pt))
  draw.line(P(858, 545), P(848, 535), stroke: st(ink, 1.3pt))
  draw.line(P(858, 545), P(868, 535), stroke: st(ink, 1.3pt))
  txt(865, 470, [5.0m], size: 17pt, anchor: "west")
})
