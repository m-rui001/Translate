// Tanaka 2003 拓扑图：8 种形状刺激及两块皮层图中偏好区域等高线
#set page(width: 12cm, height: 14.76cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(675, 830, wcm: 12.0)
#let (P, txt, rect, ln, curve, circle) = (K.P, K.txt, K.rect, K.ln, K.curve, K.circle)
// 形状 1-8
#let shape(kind, cx, cy) = {
  if kind == 1 { draw.circle(P(cx, cy - 8), radius: 28 * K.u, fill: white, stroke: st(ink, 1.6pt)); ln((cx, cy + 20), (cx, cy + 42), stroke: st(ink, 1.6pt)) }
  else if kind == 2 { circle(cx, cy, 24, fill: ink); ln((cx, cy + 24), (cx, cy + 38), stroke: st(ink, 2.4pt)) }
  else if kind == 3 { circle(cx, cy - 10, 22, fill: white, stroke: st(ink, 1.4pt)); circle(cx, cy - 10, 12, fill: ink) }
  else if kind == 4 { rect(cx - 24, cy - 26, cx + 24, cy + 26, fill: white, stroke: st(ink, 1.6pt)); rect(cx - 8, cy + 8, cx + 8, cy + 34, fill: ink, stroke: none) }
  else if kind == 5 { rect(cx - 28, cy - 12, cx + 28, cy + 8, fill: ink, stroke: none); rect(cx - 8, cy + 4, cx + 8, cy + 30, fill: ink, stroke: none) }
  else if kind == 6 { curve(((cx - 26, cy - 18), (cx + 26, cy - 18), (cx + 26, cy + 4), (cx + 10, cy + 4), (cx + 10, cy + 24), (cx - 12, cy + 24), (cx - 12, cy + 4), (cx - 26, cy + 4)), stroke: none, fill: ink, close: true) }
  else if kind == 7 { rect(cx - 24, cy - 24, cx + 24, cy + 24, fill: white, stroke: st(ink, 1.4pt)); for i in range(4) { rect(cx - 22 + i * 4, cy - 22, cx + 22 - i * 4, cy + 22, fill: rgb("#555555"), stroke: none) } }
  else { circle(cx, cy, 26, fill: white, stroke: st(ink, 1.6pt)); circle(cx, cy, 17, fill: white, stroke: st(ink, 1.4pt)); circle(cx, cy, 8, fill: ink) }
}
#context canvas({
  draw.rect(P(0,0), P(675,830), fill: white, stroke: none)
  // 顶部 1-4 形状
  for i in range(4) {
    shape(i + 1, 90 + i * 165, 72)
    txt(40 + i * 165, 40, [#(i + 1)], size: 8pt)
  }
  // 两块皮层方框
  rect(40, 170, 620, 400, fill: rgb("#fafafa"), stroke: st(ink, 1.2pt))
  rect(40, 430, 620, 660, fill: rgb("#fafafa"), stroke: st(ink, 1.2pt))
  // 第一块图的等高线（数字 1-8 散布）
  for (t, x, y) in (("1", 100, 210), ("1", 210, 230), ("2", 250, 260), ("3", 140, 300), ("3", 320, 290),
                     ("2", 380, 240), ("4", 180, 350), ("3", 420, 330), ("4", 360, 360), ("2", 480, 280)) {
    circle(x, y, 26, fill: none, stroke: st(rgb("#555555"), 0.9pt))
    txt(x, y, t, size: 7pt)
    ln((x - 12, y + 18), (x + 20, y - 14), stroke: st(rgb("#888888"), 0.6pt))
  }
  // 第二块图
  for (t, x, y) in (("5", 120, 490), ("6", 180, 520), ("5", 250, 480), ("7", 340, 510), ("6", 400, 470),
                     ("8", 450, 530), ("7", 520, 490), ("5", 560, 560), ("6", 300, 590), ("8", 380, 600)) {
    circle(x, y, 26, fill: none, stroke: st(rgb("#555555"), 0.9pt))
    txt(x, y, t, size: 7pt)
    ln((x - 12, y - 18), (x + 20, y + 14), stroke: st(rgb("#888888"), 0.6pt))
  }
  // 底部 5-8 形状
  for i in range(4) {
    shape(i + 5, 90 + i * 165, 730)
    txt(40 + i * 165, 680, [#(i + 5)], size: 8pt)
  }
  // 比例尺 1 mm
  ln((570, 670), (570, 700), stroke: st(ink, 2.0pt))
  txt(590, 686, [1 毫米], size: 8pt)
})
