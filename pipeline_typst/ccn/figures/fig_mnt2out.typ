// 维持到输出回路：A 维持（pre-output）与 B 输出门控两个子图
#set page(width: 15cm, height: 7.18cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(2499, 1197, wcm: 15.0)
#let (P, txt, rect, ln, arr, curve, circle) = (K.P, K.txt, K.rect, K.ln, K.arr, K.curve, K.circle)
#let strip(x, y, w, h, title, vals) = {
  txt(x + w / 2, y - 18, title, size: 10pt)
  // 由多列层片组成的皮层条（梯形/弧形）
  for k in range(4) {
    let dx = k * 14
    curve(((x + dx, y + k * 18), (x + w / 2 + dx, y - 24 + k * 18), (x + w + dx, y + k * 18), (x + w + dx, y + h + k * 18), (x + w / 2 + dx, y + h + 24 + k * 18), (x + dx, y + h + k * 18)), stroke: st(rgb("#555555"), 0.8pt), fill: rgb("#f2f2f2"), close: true)
  }
  for (i, v) in vals.enumerate() {
    txt(x + 30 + i * (w - 60) / (vals.len() - 1), y + 40, v, size: 8pt)
  }
}
#context canvas({
  draw.rect(P(0,0), P(2499,1197), fill: white, stroke: none)
  // A
  txt(30, 40, [A - 维持（输出前）], size: 14pt)
  txt(100, 110, [|-- 维持条带 --|], size: 9pt)
  let a1 = 80.0
  strip(80, 130, 260, 90, [], ("r", "w", "g", "g"))
  txt(430, 110, [|-- 输出条带 --|], size: 9pt)
  strip(430, 130, 240, 90, [], ("r", "w", "g", "g"))
  // 中间省略号
  txt(380, 170, [....], size: 14pt)
  // MD 与 VAN 框
  rect(160, 420, 300, 480, fill: rgb("#f5b8b8"), stroke: st(ink, 0.8pt), radius: 8pt); txt(230, 450, [MD], size: 12pt)
  rect(500, 420, 640, 480, fill: rgb("#f5b8b8"), stroke: st(ink, 0.8pt), radius: 8pt); txt(570, 450, [VAN], size: 12pt)
  txt(110, 620, [SNr/Gpi], size: 11pt)
  arr((170, 620), (190, 480), t: 1.4pt, scale: 0.5)
  arr((230, 420), (130, 220), t: 1.2pt, scale: 0.45)
  arr((230, 420), (330, 220), t: 1.2pt, scale: 0.45)
  arr((570, 420), (500, 220), t: 1.2pt, scale: 0.45)
  arr((570, 420), (600, 220), t: 1.2pt, scale: 0.45)
  txt(740, 560, [动作输出], size: 12pt)
  arr((570, 480), (700, 560), t: 1.4pt, scale: 0.5)
  // B
  txt(1300, 40, [B - 输出门控], size: 14pt)
  txt(1350, 110, [|-- 维持条带 --|], size: 9pt)
  strip(1350, 130, 260, 90, [], ("r", "w", "g", "g"))
  txt(1700, 110, [|-- 输出条带 --|], size: 9pt)
  strip(1700, 130, 240, 90, [], ("r", "w", "g", "g"))
  txt(1650, 170, [....], size: 14pt)
  rect(1410, 420, 1550, 480, fill: rgb("#f5b8b8"), stroke: st(ink, 0.8pt), radius: 8pt); txt(1480, 450, [MD], size: 12pt)
  rect(1750, 420, 1890, 480, fill: rgb("#f5b8b8"), stroke: st(ink, 0.8pt), radius: 8pt); txt(1820, 450, [VAN], size: 12pt)
  txt(1360, 620, [SNr/Gpi], size: 11pt)
  arr((1420, 620), (1440, 480), t: 1.4pt, scale: 0.5, col: rgb("#2e9b3a"))
  arr((1480, 420), (1380, 220), t: 1.2pt, scale: 0.45)
  arr((1480, 420), (1580, 220), t: 1.2pt, scale: 0.45)
  arr((1820, 420), (1750, 220), t: 1.2pt, scale: 0.45)
  arr((1820, 420), (1850, 220), t: 1.2pt, scale: 0.45)
  txt(2000, 560, [动作输出], size: 12pt)
  arr((1820, 480), (1950, 560), t: 1.4pt, scale: 0.5, col: rgb("#d32f2f"))
})
