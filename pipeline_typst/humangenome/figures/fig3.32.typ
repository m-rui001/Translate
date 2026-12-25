// 图 3.32 —— 四群体树的协方差表：E[(p_i-p0)(p_j-p0)] 等于共享分支长度之和
// 原图 1568×517 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 517
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let w = 6pt
  let hd = ("Segoe Print", "Comic Sans MS")
  // 树
  let top = (250, 55)
  let n1 = (118, 275)
  let n2 = (390, 270)
  let l1 = (10, 445)
  let l2 = (215, 445)
  let l3 = (300, 435)
  let l4 = (480, 435)
  ln(top, n1, stroke: st(o, w)); ln(top, n2, stroke: st(o, w))
  ln(n1, l1, stroke: st(o, w)); ln(n1, l2, stroke: st(o, w))
  ln(n2, l3, stroke: st(o, w)); ln(n2, l4, stroke: st(o, w))
  for p in (top, l1, l2, l3, l4) { circle(p.at(0), p.at(1), 10, fill: o, stroke: none) }
  txt(top.at(0) + 25, 40, "P", size: 12.7pt, font: hd); txt(top.at(0) + 65, 55, "0", size: 7.6pt, font: hd)
  txt(l1.at(0) - 5, 460, "P", size: 11.4pt, font: hd); txt(l1.at(0) + 30, 476, "1", size: 7pt, font: hd)
  txt(l2.at(0) - 5, 460, "P", size: 11.4pt, font: hd); txt(l2.at(0) + 30, 476, "2", size: 7pt, font: hd)
  txt(l3.at(0) - 5, 460, "P", size: 11.4pt, font: hd); txt(l3.at(0) + 30, 476, "3", size: 7pt, font: hd)
  txt(l4.at(0) - 5, 460, "P", size: 11.4pt, font: hd); txt(l4.at(0) + 30, 476, "4", size: 7pt, font: hd)
  txt(112, 150, "a", size: 11.4pt, font: hd); txt(330, 150, "d", size: 11.4pt, font: hd)
  txt(24, 360, "b", size: 11.4pt, font: hd); txt(160, 350, "c", size: 11.4pt, font: hd)
  txt(322, 345, "e", size: 11.4pt, font: hd); txt(450, 350, "f", size: 11.4pt, font: hd)
  // 表格分隔线
  ln((655, 20), (655, 490), stroke: st(o, 5pt))
  ln((655, 105), (1540, 105), stroke: st(o, 5pt))
  let xs = (780, 980, 1180, 1380)
  let hdr = ("p1-p0", "p2-p0", "p3-p0", "p4-p0")
  let rh = ("p1-p0", "p2-p0", "p3-p0", "p4-p0")
  for (i, h) in hdr.enumerate() {
    txt(xs.at(i), 65, "P" + str(i + 1) + "−P0", size: 9.5pt, font: hd)
  }
  for (i, h) in rh.enumerate() {
    txt(660, 155 + i * 92, "P" + str(i + 1) + "−P0", size: 9.5pt, font: hd, anchor: "west")
  }
  let cells = (
    ("a+b", "a", "0", "0"),
    ("a", "a+c", "0", "0"),
    ("0", "0", "d+e", "d"),
    ("0", "0", "d", "d+f"),
  )
  for (r, row) in cells.enumerate() {
    for (c, v) in row.enumerate() {
      txt(xs.at(c), 155 + r * 92, v, size: 10.1pt, font: hd)
    }
  }
})
