// 阅读模型层级：V1 → V4 → IT → 语音输出 四个层级及输入字符串
#set page(width: 8.7cm, height: 11.9cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(290, 391, wcm: 8.7)
#let (P, txt, rect, ln, curve, arr) = (K.P, K.txt, K.rect, K.ln, K.curve, K.arr)
#context canvas({
  draw.rect(P(0,0), P(290,391), fill: white, stroke: none)
  // 四层框（自上而下，彩色渐变底）
  let boxes = (
    (20, 16, 212, 66, rgb("#f5a0a0"), [语音], [输出], [/w/|/o/|/r/|/d/|/s/]),
    (20, 104, 212, 160, rgb("#f0a8e0"), [IT], [], [……词语……]),
    (20, 218, 212, 288, rgb("#c0a0f0"), [V4], [], [词形]),
    (20, 330, 212, 386, rgb("#a0a8f8"), [V1], [], [词……词]),
  )
  for b in boxes {
    let (x0, y0, x1, y1, col, l1, l2, s1) = b
    rect(x0, y0, x1, y1, fill: col, stroke: st(ink, 1.6pt))
    if s1 != [] { txt((x0 + x1) / 2, y0 + 30, s1, size: 11pt) }
    if l1 != [] { txt(x1 + 8, y0 + 40, l1, size: 8pt, anchor: "start") }
    if l2 != [] { txt(x1 + 8, y0 + 54, l2, size: 8pt, anchor: "start") }
  }
  // 层间连接（双向竖线）
  for (y0, y1) in ((66, 104), (160, 218), (288, 330)) {
    ln((95, y0), (95, y1), stroke: st(ink, 1.6pt))
    ln((110, y0), (110, y1), stroke: st(ink, 1.6pt))
  }
})
