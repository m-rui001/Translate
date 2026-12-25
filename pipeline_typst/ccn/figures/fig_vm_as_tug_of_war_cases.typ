// 膜电位拔河三种情形：a 静息、b 超阈值、c 超阈值（较弱输入）
#set page(width: 13cm, height: 12.09cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(530, 493, wcm: 13.0)
#let (P, txt, ln, curve, circle, rect, dash) = (K.P, K.txt, K.ln, K.curve, K.circle, K.rect, K.dash)
#let figure(cx, cy, col, dir) = {
  let s = dir
  draw.circle(P(cx, cy - 28), radius: 10 * K.u, fill: col, stroke: st(ink, 0.7pt))
  ln((cx, cy - 16), (cx - 6 * s, cy + 8), stroke: st(col, 4pt))
  ln((cx - 6 * s, cy + 8), (cx - 14 * s, cy + 30), stroke: st(col, 3pt))
  ln((cx - 6 * s, cy + 8), (cx + 6 * s, cy + 30), stroke: st(col, 3pt))
  ln((cx - 2 * s, cy - 10), (cx + 16 * s, cy - 2), stroke: st(col, 2.5pt))
  ln((cx - 2 * s, cy - 6), (cx - 16 * s, cy + 2), stroke: st(col, 2.5pt))
}
#let case_panel(oy, label, mpx, ratio) = {
  txt(20, oy, [抑制], size: 10pt)
  txt(310, oy, [兴奋], size: 10pt)
  txt(150, oy + 14, label, size: 11pt)
  figure(70, oy + 80, rgb("#8a8ae8"), -1)
  figure(330, oy + 80, rgb("#f08080"), 1)
  ln((88, oy + 72), (312, oy + 72), stroke: st(ink, 2.0pt))
  // 膜电位位置（蓝/红字）
  dash((175, oy + 40), (175, oy + 140), d: (2pt, 2pt))
  txt(mpx, oy + 62, [$V_m$], size: 10pt, fill: rgb("#3030d0"))
  // 刻度
  ln((88, oy + 44), (88, oy + 96), stroke: st(ink, 0.7pt)); txt(88, oy + 112, [$E_i$], size: 8pt); txt(72, oy + 132, [$g_i$], size: 8pt)
  ln((310, oy + 44), (310, oy + 96), stroke: st(ink, 0.7pt)); txt(310, oy + 112, [$E_e$], size: 8pt); txt(328, oy + 132, [$g_e$], size: 8pt)
  txt(175, oy + 124, [$theta$], size: 9pt)
}
#context canvas({
  draw.rect(P(0,0), P(530,493), fill: white, stroke: none)
  case_panel(10, [a) 静息状态], 160, 0.5)
  case_panel(170, [b) 超过阈值], 225, 0.75)
  case_panel(330, [c) 超过阈值（输入较弱）], 230, 0.6)
})
