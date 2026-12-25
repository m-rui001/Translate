// Tanaka 2003 拓扑结构示意：三维皮层块表面上的形状图标与神经元偏好
#set page(width: 15cm, height: 12.78cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(925, 788, wcm: 15.0)
#let (P, txt, ln, circle, curve, arr, rect) = (K.P, K.txt, K.ln, K.circle, K.curve, K.arr, K.rect)
// 简化形状图标
#let shape(kind, cx, cy) = {
  if kind == 0 { circle(cx, cy, 18, fill: white, stroke: st(ink, 1.6pt)) }
  else if kind == 1 { curve(((cx - 20, cy + 10), (cx - 6, cy - 18), (cx + 20, cy - 8), (cx + 8, cy + 18)), stroke: st(ink, 1.6pt), close: true) }
  else if kind == 2 { for i in range(8) { let a = 2 * calc.pi * i / 8; ln((cx, cy), (cx + 22 * calc.cos(a), cy + 22 * calc.sin(a)), stroke: st(ink, 1.4pt)) } }
  else if kind == 3 { rect(cx - 18, cy - 18, cx + 18, cy + 18, fill: white, stroke: st(ink, 1.6pt)); rect(cx - 6, cy + 12, cx + 6, cy + 28, fill: ink, stroke: none) }
  else if kind == 4 { ln((cx - 22, cy), (cx + 22, cy), stroke: st(ink, 2.0pt)); ln((cx - 22, cy - 16), (cx - 22, cy + 16), stroke: st(ink, 2.0pt)) }
  else if kind == 5 { curve(((cx - 22, cy - 14), (cx - 8, cy - 4), (cx + 6, cy - 18), (cx + 8, cy + 18), (cx - 22, cy + 14)), stroke: st(ink, 1.8pt)) }
  else if kind == 6 { rect(cx - 20, cy - 14, cx + 20, cy + 14, fill: ink, stroke: none) }
  else { circle(cx, cy, 20, fill: white, stroke: st(ink, 1.6pt)); circle(cx, cy, 11, fill: ink) }
}
#context canvas({
  draw.rect(P(0,0), P(925,788), fill: white, stroke: none)
  // 三维皮层块：顶面大菱形 + 侧面
  let A = (60, 180); let B = (500, 220); let C = (760, 120); let D = (320, 80)
  draw.line(P(A.at(0), A.at(1)), P(B.at(0), B.at(1)), P(C.at(0), C.at(1)), P(D.at(0), D.at(1)), close: true, fill: rgb("#f7f7f7"), stroke: st(ink, 1.6pt))
  // 侧面
  draw.line(P(A.at(0), A.at(1)), P(B.at(0), B.at(1)), P(B.at(0), B.at(1) + 170), P(A.at(0), A.at(1) + 170), close: true, fill: rgb("#e8e8e8"), stroke: st(ink, 1.6pt))
  draw.line(P(B.at(0), B.at(1)), P(C.at(0), C.at(1)), P(C.at(0), C.at(1) + 170), P(B.at(0), B.at(1) + 170), close: true, fill: rgb("#dedede"), stroke: st(ink, 1.6pt))
  // 顶面图标与箭头（沿对角线排列）
  let pts = ((180, 160, 0), (270, 190, 1), (360, 180, 2), (450, 200, 3), (540, 160, 4), (620, 150, 5), (400, 120, 6), (520, 110, 7))
  for (x, y, k) in pts { shape(k, x, y) }
  // 黑色箭头表示拓扑演化方向
  arr((180, 250), (640, 260), t: 2.0pt, scale: 0.6)
  arr((260, 330), (470, 340), t: 2.0pt, scale: 0.6)
  // 柱内神经元小圆
  for i in range(6) { circle(120 + i * 30, 400 + calc.rem(i, 2) * 20, 5, fill: rgb("#555555")) }
  for i in range(6) { circle(520 + i * 30, 380 + calc.rem(i, 2) * 20, 5, fill: rgb("#555555")) }
})
