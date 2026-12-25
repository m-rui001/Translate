// 图 3.3 —— 基因型矩阵与派生数据：SNP 等位基因矩阵 Q 与单倍型频率矩阵 P
// 原图 1568×606 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 606
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let w = 6pt
  txt(520, 40, "SNP 位点", size: 9.8pt)
  // 列号
  for i in range(10) { txt(385 + i * 72, 100, str(i + 1), size: 7.1pt) }
  // 行号
  for i in range(8) { txt(270, 160 + i * 62, str(i + 1), size: 7.1pt) }
  txt(10, 380, "个体", size: 9.8pt, anchor: "west")
  // 方括号
  ln((310, 130), (310, 630), stroke: st(o, w)); ln((310, 130), (330, 130), stroke: st(o, w)); ln((310, 630), (330, 630), stroke: st(o, w))
  ln((1030, 130), (1030, 630), stroke: st(o, w)); ln((1010, 130), (1030, 130), stroke: st(o, w)); ln((1010, 630), (1030, 630), stroke: st(o, w))
  ln((350, 128), (1010, 128), stroke: st(o, 4pt))
  let mat = (
    (0, 0, 2, 2, 1, 0, 0, 0, 2, 2),
    (2, 1, 1, 0, 1, 2, 1, 2, 1, 1),
    (1, 2, 0, 1, 0, 2, 2, 1, 0, 0),
    (0, 1, 2, 2, 2, 0, 1, 0, 2, 2),
    (1, 2, 0, 0, 0, 1, 2, 1, 1, 0),
    (1, 0, 2, 1, 2, 0, 0, 1, 1, 2),
    (0, 0, 1, 2, 2, 1, 0, 0, 2, 1),
    (2, 2, 0, 0, 1, 2, 0, 2, 0, 1),
  )
  for (r, row) in mat.enumerate() {
    for (c, v) in row.enumerate() {
      txt(385 + c * 72, 162 + r * 62, str(v), size: 7.1pt)
    }
  }
  // 箭头到 Q
  arr((1100, 240), (1300, 240), col: o, t: 5pt, scale: 0.8)
  txt(1250, 90, "Q =", size: 10.5pt)
  // Q 竖向量
  ln((1410, 30), (1410, 440), stroke: st(o, w)); ln((1410, 30), (1430, 30), stroke: st(o, w))
  ln((1470, 30), (1470, 440), stroke: st(o, w)); ln((1470, 30), (1450, 30), stroke: st(o, w))
  ln((1470, 440), (1450, 440), stroke: st(o, w))
  for (i, v) in (1, 2, 2, 1, 2, 1, 1, 2).enumerate() {
    txt(1440, 55 + i * 48, str(v), size: 7.7pt)
  }
  txt(1540, 260, ";", size: 12.7pt)
  // P 矩阵
  txt(1200, 510, "P =", size: 10.5pt)
  ln((1160, 570), (1160, 760), stroke: st(o, w)); ln((1160, 570), (1180, 570), stroke: st(o, w)); ln((1160, 760), (1180, 760), stroke: st(o, w))
  ln((1460, 570), (1460, 760), stroke: st(o, w)); ln((1440, 570), (1460, 570), stroke: st(o, w)); ln((1440, 760), (1460, 760), stroke: st(o, w))
  for (i, v) in ("0.2", "0.1", "0.8", "0.7").enumerate() { txt(1200 + i * 62, 610, v, size: 6.7pt) }
  for (i, v) in ("0.8", "0.9", "0.1", "0.3").enumerate() { txt(1200 + i * 62, 700, v, size: 6.7pt) }
  txt(1455, 655, "· · · ·", size: 7.1pt)
})
