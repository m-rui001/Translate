// 图 3.36 —— F4 统计量在无混合(A,B)与有混合(C)树上的取值
// 原图 1568×605 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 605
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let rd = rgb("#f07060")
  let w = 4pt
  let hd = ("Segoe Print", "Comic Sans MS")
  txt(420, 30, "A.", size: 12.7pt, font: hd); txt(1040, 30, "B.", size: 12.7pt, font: hd); txt(1500, 30, "C.", size: 12.7pt, font: hd)
  // 树 A
  let leaf(x) = ln((x, 300), (x, 330), stroke: st(o, w))
  let A = (600, 20)
  ln(A, (480, 140), stroke: st(o, w)); ln(A, (740, 140), stroke: st(o, w))
  ln((480, 140), (420, 330), stroke: st(o, w)); ln((480, 140), (540, 330), stroke: st(o, w))
  ln((740, 140), (700, 330), stroke: st(o, w)); ln((740, 140), (780, 330), stroke: st(o, w))
  txt(500, 100, "a", size: 9.5pt, font: hd); txt(690, 100, "b", size: 9.5pt, font: hd)
  for (x, lab) in ((420, "1"), (540, "2"), (700, "3"), (780, "4")) { txt(x, 350, lab, size: 10.8pt, font: hd) }
  // 树 B
  let B = (1060, 20)
  ln(B, (950, 170), stroke: st(o, w)); ln(B, (1200, 330), stroke: st(o, w))
  ln((950, 170), (890, 330), stroke: st(o, w)); ln((950, 170), (1040, 330), stroke: st(o, w))
  // 实际上 B: ((1,2),3),4
  ln((1060, 20), (1000, 110), stroke: st(o, w)); ln((1060, 20), (1220, 330), stroke: st(o, w))
  ln((1000, 110), (930, 330), stroke: st(o, w)); ln((1000, 110), (1080, 330), stroke: st(o, w))
  txt(1000, 100, "a", size: 9.5pt, font: hd)
  for (x, lab) in ((930, "1"), (1080, "2"), (1160, "3"), (1240, "4")) { txt(x, 350, lab, size: 10.8pt, font: hd) }
  // 树 C
  let C = (1540, 30)
  ln(C, (1450, 120), stroke: st(o, w)); ln(C, (1650, 330), stroke: st(o, w))
  ln((1450, 120), (1380, 330), stroke: st(o, w)); ln((1450, 120), (1540, 330), stroke: st(o, w))
  ln((1540, 330), (1610, 330), stroke: st(o, w))
  txt(1490, 100, "a", size: 8.2pt, font: hd); txt(1550, 100, "b", size: 8.2pt, font: hd)
  txt(1400, 280, "w", size: 8.2pt, font: hd, fill: rd); txt(1530, 280, "1−w", size: 8.2pt, font: hd, fill: rd)
  for (x, lab) in ((1380, "1"), (1540, "2"), (1610, "3"), (1660, "4")) { txt(x, 350, lab, size: 10.8pt, font: hd) }
  // 行标签
  let rows = ("F4 (1,2;3,4)", "F4 (1,3;2,4)", "F4 (1,4;2,3)")
  for (i, r) in rows.enumerate() { txt(10, 420 + i * 60, r, size: 9.5pt, font: hd, anchor: "west") }
  // A 列
  for (i, v) in ("0", "a+b", "a+b").enumerate() { txt(500, 420 + i * 60, v, size: 10.1pt, font: hd) }
  // B 列
  for (i, v) in ("0", "a", "a").enumerate() { txt(1060, 420 + i * 60, v, size: 10.1pt, font: hd) }
  // C 列
  txt(1540, 420, "(1−w)b", size: 10.1pt, font: hd, fill: rd)
  txt(1520, 480, "wa + (1−w)b", size: 10.1pt, font: hd, fill: rd)
  txt(1560, 540, "wa", size: 10.1pt, font: hd, fill: rd)
})
