// Posner 注意脱离机制：Alert/Interrupt/Localize/Disengage/Move/Engage/Inhibit 模块与回路
#set page(width: 9.5cm, height: 18.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(317, 621, wcm: 9.5)
#let (P, txt, rect, ln, arr, pl) = (K.P, K.txt, K.rect, K.ln, K.arr, K.pl)
#let box(x, y, w, label) = {
  rect(x, y, x + w, y + 46, fill: white, stroke: st(ink, 1.2pt))
  txt(x + w / 2, y + 24, label, size: 9pt)
}
#context canvas({
  draw.rect(P(0,0), P(317,621), fill: white, stroke: none)
  // 顶部三个小框：空、+、空
  for (x, w, lbl) in ((30, 60, []), (118, 50, [+]), (220, 60, [])) {
    rect(x, 18, x + w, 58, fill: white, stroke: st(ink, 1.2pt))
    if lbl != [] { txt(x + w / 2, 38, lbl, size: 12pt) }
  }
  // 主列 6 个框
  let names = ([警觉], [中断], [定位], [脱离], [移动], [参与])
  for (i, n) in names.enumerate() {
    box(100, 84 + i * 78, 130, n)
    if i < 5 { arr((165, 130 + i * 78), (165, 162 + i * 78), t: 1.0pt, scale: 0.4) }
  }
  // 底部 Inhibit
  box(130, 560, 110, [抑制])
  // 右侧反馈线
  pl(((250, 245), (280, 245), (280, 585), (240, 585)), stroke: st(ink, 1.0pt))
  arr((280, 585), (240, 585), t: 1.0pt, scale: 0.35)
  pl(((250, 45), (290, 45), (290, 260), (250, 260)), stroke: st(ink, 1.0pt))
  arr((290, 260), (250, 260), t: 1.0pt, scale: 0.35)
  arr((280, 480), (230, 480), t: 1.0pt, scale: 0.35)
  // 左侧回路
  pl(((100, 300), (70, 300), (70, 160), (100, 160)), stroke: st(ink, 1.0pt))
  arr((70, 160), (100, 160), t: 1.0pt, scale: 0.35)
  // 顶部到 Alert
  arr((135, 58), (150, 84), t: 0.9pt, scale: 0.3)
})
