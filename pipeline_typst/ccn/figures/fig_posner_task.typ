// Posner 提示任务：Valid Trial 与 Invalid Trial 的 Cue/Target 显示屏与时间轴
#set page(width: 14cm, height: 6.48cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(732, 334, wcm: 14.0)
#let (P, txt, rect, ln, arr) = (K.P, K.txt, K.rect, K.ln, K.arr)
#let screen(x, y, cue_left: true, target_left: true) = {
  rect(x, y, x + 215, y + 100, fill: white, stroke: st(ink, 1.0pt))
  // 两个方框 + 中央 +
  let lbox = if cue_left { rgb("#1a1a1a") } else { white }
  let rbox = if cue_left { white } else { rgb("#1a1a1a") }
  rect(x + 38, y + 42, x + 68, y + 72, fill: lbox, stroke: st(ink, 2.0pt))
  rect(x + 148, y + 42, x + 178, y + 72, fill: rbox, stroke: st(ink, 2.0pt))
  txt(x + 108, y + 56, [+], size: 14pt)
}
#context canvas({
  draw.rect(P(0,0), P(732,334), fill: white, stroke: none)
  txt(110, 20, [有效试次], size: 11pt)
  txt(380, 20, [无效试次], size: 11pt)
  txt(26, 80, [线索], size: 10pt)
  txt(26, 200, [目标], size: 10pt)
  // Valid: cue 左黑，target 左星
  screen(100, 40, cue_left: true)
  rect(138, 82, 168, 112, fill: white, stroke: st(ink, 2.0pt)); txt(153, 96, [\*], size: 14pt)
  txt(215, 160, [+], size: 14pt)
  // Valid target 行
  rect(100, 165, 315, 265, fill: white, stroke: st(ink, 1.0pt))
  rect(138, 207, 168, 237, fill: white, stroke: st(ink, 2.0pt))
  rect(248, 207, 278, 237, fill: white, stroke: st(ink, 2.0pt))
  txt(208, 221, [+], size: 14pt)
  txt(153, 215, [\*], size: 14pt)
  // Invalid: cue 左黑，target 右星
  screen(380, 40, cue_left: true)
  rect(418, 82, 448, 112, fill: rgb("#1a1a1a"), stroke: st(ink, 2.0pt))
  rect(380, 165, 595, 265, fill: white, stroke: st(ink, 1.0pt))
  rect(418, 207, 448, 237, fill: white, stroke: st(ink, 2.0pt))
  rect(528, 207, 558, 237, fill: white, stroke: st(ink, 2.0pt))
  txt(488, 221, [+], size: 14pt)
  txt(543, 215, [\*], size: 14pt)
  // 时间箭头向下
  arr((650, 40), (650, 270), t: 1.4pt, scale: 0.5)
  txt(672, 160, [时间], size: 10pt, angle: 90deg)
})
