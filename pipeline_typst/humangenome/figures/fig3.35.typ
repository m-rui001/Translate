// 图 3.35 —— 混合后的协方差表：P3 由 w 来自 P2 分支、1−w 来自常规位置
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
  let rd = rgb("#f07060")
  let w = 6pt
  let hd = ("Segoe Print", "Comic Sans MS")
  // 树
  let top = (250, 45)
  let n1 = (100, 265); let n2 = (380, 255)
  ln(top, n1, stroke: st(o, w)); ln(top, n2, stroke: st(o, w))
  ln(n1, (12, 440), stroke: st(o, w)); ln(n1, (190, 440), stroke: st(o, w))
  ln(n2, (300, 430), stroke: st(o, w)); ln(n2, (490, 430), stroke: st(o, w))
  circle(top.at(0), top.at(1), 9, fill: o, stroke: none)
  txt(top.at(0) + 28, 30, "P", size: 12.7pt, font: hd); txt(top.at(0) + 68, 45, "0", size: 7.6pt, font: hd)
  txt(0, 455, "P", size: 11.4pt, font: hd); txt(35, 470, "1", size: 7pt, font: hd)
  txt(180, 455, "P", size: 11.4pt, font: hd); txt(215, 470, "2", size: 7pt, font: hd)
  txt(290, 445, "P", size: 11.4pt, font: hd); txt(325, 460, "3", size: 7pt, font: hd)
  txt(480, 445, "P", size: 11.4pt, font: hd); txt(515, 460, "4", size: 7pt, font: hd)
  txt(110, 140, "a", size: 10.8pt, font: hd); txt(320, 140, "d", size: 10.8pt, font: hd)
  txt(20, 350, "b", size: 10.8pt, font: hd); txt(160, 360, "c", size: 8.2pt, font: hd)
  txt(330, 350, "e", size: 10.8pt, font: hd); txt(460, 350, "f", size: 10.8pt, font: hd)
  // 红色混合箭头 c -> e
  curve(((210, 350), (250, 360), (280, 380), (305, 420)), stroke: st(rd, 5pt), mark: (end: "stealth", scale: 0.7, fill: rd))
  txt(270, 320, "w", size: 10.8pt, fill: rd)
  // 表格
  ln((700, 20), (700, 495), stroke: st(o, 5pt))
  ln((700, 100), (1550, 100), stroke: st(o, 5pt))
  for (i, x) in (800, 1020, 1240, 1440).enumerate() { txt(x, 62, "P" + str(i + 1) + "−P0", size: 8.4pt, font: hd) }
  for (i, y) in (155, 250, 345, 440).enumerate() { txt(710, y, "P" + str(i + 1) + "−P0", size: 7.6pt, font: hd, anchor: "west") }
  let cells = (
    (("a+b", o), ("a", o), ("wa", rd), ("0", o)),
    (("a", o), ("a+c", o), ("w(a+c1)", rd), ("0", o)),
    (("wa", rd), ("w(a+c1)", rd), ("w²(a+c1+e1)+ (1−w)²(d+e)", rd), ("(1−w)d", rd)),
    (("0", o), ("0", o), ("(1−w)d", rd), ("d+f", o)),
  )
  let xs = (800, 1020, 1240, 1440)
  for (r, row) in cells.enumerate() {
    for (c, (v, col)) in row.enumerate() {
      if r == 2 and c == 2 {
        txt(1240, 300, "w²(a+c1+e1)", size: 7.6pt, font: hd, fill: rd)
        txt(1235, 340, "+", size: 7.6pt, font: hd, fill: rd)
        txt(1240, 380, "(1−w)²(d+e)", size: 8.2pt, font: hd, fill: rd)
      } else {
        txt(xs.at(c), 155 + r * 93, v, size: 9.5pt, font: hd, fill: col)
      }
    }
  }
})
