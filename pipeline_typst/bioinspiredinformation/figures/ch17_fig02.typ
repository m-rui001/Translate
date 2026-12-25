// =====================================================================
//  图 ch17_fig02 —— 突触可塑性的三种基本形式
//  (a) Cooperativity 协同性：弱+强输入同时激活使弱输入增强；
//  (b) Associativity 关联性：弱输入与强输入配对后弱输入增强；
//  (c) Input specificity 输入特异性：仅被激活的输入通路增强
//  每个子图含 Strong / Weak input 刺激与 Before / After 的 EPSP 波形
//  原图：figures/ch17_fig02.png（685×199）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 199, wcm: 14.0)
#let (P, rect, txt, pl, arr, u) = (kit.P, kit.rect, kit.txt, kit.pl, kit.arr, kit.u)
#set page(width: 14.0cm, height: 199 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let bluec = rgb("#2f6fb0")
#let grayc = rgb("#555555")

// 突触后电位波形：快速上升后指数衰减
#let epsp(x0, y0, w, amp, col: ink) = {
  let pts = ()
  for i in range(40) {
    let t = i / 39
    let v = if t < 0.12 { t / 0.12 } else { calc.exp(-(t - 0.12) * 3.5) }
    pts.push((x0 + t * w, y0 - amp * v))
  }
  pl(pts, stroke: st(col, 1.0pt))
}

// 单个子面板：三列布局中，x0 为左边界，宽约 210
#let panel(x0, tag, title, weak-amp: 14, strong-label: [强], weak-label: [弱输入]) = {
  txt(x0 + 2, 12, tag, size: 9pt)
  txt(x0 + 108, 10, title, size: 8pt, weight: "bold")
  // 输入强度示意
  txt(x0 + 4, 46, strong-label, size: 6.5pt)
  arr((x0 + 42, 44), (x0 + 62, 50), col: ink, t: 0.7pt, scale: 0.3)
  txt(x0 + 4, 68, weak-label, size: 6.5pt)
  arr((x0 + 42, 66), (x0 + 62, 60), col: ink, t: 0.7pt, scale: 0.3)
  // Before
  txt(x0 + 64, 98, [之前], size: 7pt)
  draw.line(P(x0 + 30, 148), P(x0 + 148, 148), stroke: st(rgb("#bbbbbb"), 0.5pt))
  epsp(x0 + 36, 148, 48, 20, col: grayc)
  epsp(x0 + 88, 148, 42, 7, col: grayc)
  // After
  txt(x0 + 158, 98, [之后], size: 7pt)
  draw.line(P(x0 + 124, 148), P(x0 + 204, 148), stroke: st(rgb("#bbbbbb"), 0.5pt))
  epsp(x0 + 130, 148, 48, 20, col: bluec)
  epsp(x0 + 176, 148, 34, weak-amp, col: bluec)
}

#context canvas({
  draw.rect(P(0, 0), P(685, 199), fill: white, stroke: none)

  // 三个等宽子图，各占约 220 px
  panel(4, [(a)], [协同性], weak-amp: 14, strong-label: [强], weak-label: [弱输入])
  panel(230, [(b)], [联想性], weak-amp: 14, strong-label: [强输入], weak-label: [弱输入])
  // (c) 输入特异性：两路独立输入，仅被激活的一路增强
  txt(458, 12, [(c)], size: 9pt)
  txt(516, 10, [输入特异性], size: 8pt, weight: "bold")
  // 两条输入通路
  txt(460, 42, [输入 1], size: 6.5pt)
  txt(460, 72, [输入 2], size: 6.5pt)
  // 小方框表示两个独立突触
  rect(492, 34, 516, 50, fill: rgb("#dce8f4"), stroke: st(ink, 0.7pt))
  rect(492, 62, 516, 78, fill: rgb("#f0f0f0"), stroke: st(ink, 0.7pt))
  txt(532, 40, [激活], size: 6pt)
  txt(532, 66, [未激活], size: 6pt)
  // Before / After 波形
  txt(462, 104, [之前], size: 7pt)
  draw.line(P(456, 150), P(540, 150), stroke: st(rgb("#bbbbbb"), 0.5pt))
  epsp(462, 150, 36, 8, col: grayc)
  epsp(504, 150, 32, 14, col: grayc)
  txt(552, 104, [之后], size: 7pt)
  draw.line(P(546, 150), P(640, 150), stroke: st(rgb("#bbbbbb"), 0.5pt))
  epsp(552, 150, 36, 16, col: bluec)
  epsp(594, 150, 32, 8, col: grayc)
  // 标注：仅 active 通路增强
  txt(566, 178, [仅被激活的输入增强], size: 6pt)
})