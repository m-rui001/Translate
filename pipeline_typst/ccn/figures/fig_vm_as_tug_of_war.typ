// 膜电位拔河模型：抑制与兴奋双方拉动膜电位 Vm，g/E 标注及电压刻度
#set page(width: 13cm, height: 6.96cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(370, 198, wcm: 13.0)
#let (P, txt, ln, curve, circle, rect, dash) = (K.P, K.txt, K.ln, K.curve, K.circle, K.rect, K.dash)
// 简化火柴人（向左/向右倾斜拉绳）
#let figure(cx, cy, col, dir) = {
  let s = dir * 1
  // 头
  draw.circle(P(cx, cy - 28), radius: 12 * K.u, fill: col, stroke: st(ink, 0.7pt))
  // 身体/腿/手臂（用粗线）
  ln((cx, cy - 16), (cx - 6 * s, cy + 8), stroke: st(col, 5pt))
  ln((cx - 6 * s, cy + 8), (cx - 14 * s, cy + 34), stroke: st(col, 4pt))
  ln((cx - 6 * s, cy + 8), (cx + 6 * s, cy + 32), stroke: st(col, 4pt))
  ln((cx - 2 * s, cy - 10), (cx + 16 * s, cy - 2), stroke: st(col, 3pt))
  ln((cx - 2 * s, cy - 6), (cx - 18 * s, cy + 2), stroke: st(col, 3pt))
}
#context canvas({
  draw.rect(P(0,0), P(370,198), fill: white, stroke: none)
  txt(30, 24, [抑制], size: 11pt)
  txt(235, 24, [兴奋], size: 11pt)
  // 左蓝人（向右拉），右红人（向左拉）
  figure(45, 105, rgb("#8a8ae8"), -1)
  figure(320, 105, rgb("#f08080"), 1)
  // 绳子
  ln((62, 98), (300, 98), stroke: st(ink, 2.0pt))
  dash((175, 60), (175, 170), d: (2pt, 2pt))
  txt(180, 90, [Vm], size: 11pt, fill: rgb("#3030d0"))
  // 刻度
  ln((60, 70), (60, 130), stroke: st(ink, 0.8pt)); txt(60, 150, [E_i], size: 9pt); txt(48, 176, [g_i], size: 9pt)
  ln((300, 70), (300, 130), stroke: st(ink, 0.8pt)); txt(300, 150, [E_e], size: 9pt); txt(318, 176, [g_e], size: 9pt)
  txt(60, 190, [(-75mV)], size: 8pt); txt(175, 190, [(-50mV)], size: 8pt); txt(300, 190, [(0mV)], size: 8pt)
})
