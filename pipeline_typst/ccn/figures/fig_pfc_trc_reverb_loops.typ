// PFC 与丘脑 TRC 的反复回路：皮层-皮层与皮层-丘脑-皮层 reverberation
#set page(width: 14cm, height: 11.47cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(647, 530, wcm: 14.0)
#let (P, txt, rect, ln, arr, curve, circle) = (K.P, K.txt, K.rect, K.ln, K.arr, K.curve, K.circle)
#let green = rgb("#4a9a5a")
#let blue = rgb("#3030d0")
#let mag = rgb("#d020d0")
// 三维柱状皮层条
#let cyl(cx, cy, rx, ry, h, label, col) = {
  draw.line(P(cx - rx, cy), P(cx - rx, cy + h), stroke: st(col, 1.2pt))
  draw.line(P(cx + rx, cy), P(cx + rx, cy + h), stroke: st(col, 1.2pt))
  draw.arc(P(cx, cy + h), start: 180deg, stop: 360deg, radius: rx * K.u, stroke: st(col, 1.2pt))
  draw.arc(P(cx, cy), start: 180deg, stop: 360deg, radius: rx * K.u, stroke: st(col, 1.6pt))
  draw.arc(P(cx, cy), start: 0deg, stop: 180deg, radius: rx * K.u, stroke: st(col, 0.8pt))
  draw.arc(P(cx, cy + h), start: 0deg, stop: 180deg, radius: rx * K.u, stroke: st(col, 0.8pt))
  txt(cx + rx + 10, cy + 40, label, size: 9pt)
}
#context canvas({
  draw.rect(P(0,0), P(647,530), fill: white, stroke: none)
  txt(320, 20, [PFC 条带], size: 10pt)
  // 上层 S 与下层 D 柱
  cyl(330, 70, 150, 30, 80, [S], rgb("#555555"))
  cyl(330, 200, 150, 30, 80, [D], rgb("#555555"))
  // Pyr 三角
  for (x, y) in ((260, 110), (360, 96), (260, 240), (360, 226)) {
    txt(x + 18, y, [锥体], size: 7pt)
    draw.line(P(x + 10, y - 10), P(x - 12, y + 14), P(x + 22, y + 14), close: true, fill: green, stroke: st(ink, 0.7pt))
  }
  txt(200, 110, [皮层], size: 7pt); txt(200, 124, [输入], size: 7pt)
  // 左侧绿色输入 Pyr
  draw.line(P(130, 130), P(108, 154), P(142, 154), close: true, fill: green, stroke: st(ink, 0.7pt))
  txt(140, 140, [锥体], size: 6pt)
  arr((148, 130), (238, 116), t: 0.7pt, scale: 0.35)
  // 顶部蓝色往返（Corticocortical reverberation）
  curve(((270, 86), (300, 60), (340, 58), (368, 78)), stroke: st(blue, 1.4pt))
  arr((270, 86), (300, 60), col: blue, t: 1.4pt, scale: 0.35)
  arr((368, 78), (340, 58), col: blue, t: 1.4pt, scale: 0.35)
  txt(320, 52, [皮层-皮层], size: 6pt, fill: blue); txt(320, 64, [回响], size: 6pt, fill: blue)
  txt(415, 90, [NMDAR], size: 6pt); txt(415, 102, [mGluR5], size: 6pt)
  // 层间与丘脑往返（品红）
  for x in (270, 360) {
    arr((x - 20, 122), (x - 30, 232), col: mag, t: 1.2pt, scale: 0.35)
    arr((x + 26, 232), (x + 12, 122), col: mag, t: 1.2pt, scale: 0.35)
  }
  txt(250, 300, [皮层-丘脑-皮层], size: 6pt, fill: mag); txt(250, 312, [回响], size: 6pt, fill: mag)
  // 底部 TRC 与 SNr
  circle(250, 370, 26, fill: rgb("#7ac0a0"), stroke: st(ink, 0.8pt)); txt(250, 370, [TRC], size: 7pt)
  circle(450, 370, 26, fill: rgb("#7ac0a0"), stroke: st(ink, 0.8pt)); txt(450, 370, [TRC], size: 7pt)
  txt(350, 370, [丘脑], size: 7pt); txt(350, 384, [(VA/MD)], size: 7pt)
  txt(466, 318, [NMDAR], size: 6pt); txt(466, 330, [mGluR1], size: 6pt)
  // TRC 到皮层箭头
  arr((240, 344), (250, 270), col: green, t: 1.0pt, scale: 0.35)
  arr((262, 270), (262, 344), col: green, t: 1.0pt, scale: 0.35)
  arr((442, 344), (380, 270), col: green, t: 1.0pt, scale: 0.35)
  arr((370, 270), (438, 344), col: green, t: 1.0pt, scale: 0.35)
  // SNr
  circle(310, 470, 20, fill: rgb("#f08080"), stroke: st(ink, 0.8pt)); txt(310, 470, [SNr], size: 7pt)
  arr((280, 450), (290, 390), t: 0.9pt, scale: 0.3); arr((340, 450), (420, 390), t: 0.9pt, scale: 0.3)
  txt(120, 380, [基底神经节], size: 7pt); txt(120, 394, [门控输出], size: 7pt)
  txt(310, 510, [基底神经节门控输出], size: 7pt)
})
