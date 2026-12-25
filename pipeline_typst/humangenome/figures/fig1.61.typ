// 图 1.61 —— 家庭三人组中的新发单核苷酸突变（无正文版本）
// 原图 2666×1132，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2666
#let H = 1132
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#d02a1e")
  let blue = rgb("#2b34c9")
  let m = 17pt
  // 父亲（左上）方框与两侧序列
  rect(920, 60, 1180, 420, stroke: st(ink, 3.2pt), radius: 6pt)
  // 母亲（右上）圆圈
  circle(1830, 180, 135, stroke: st(ink, 3.6pt))
  ln((1180, 180), (1695, 180), stroke: st(ink, 2.4pt))
  // 孩子（下）方框
  rect(1220, 680, 1520, 1080, stroke: st(ink, 3.2pt), radius: 6pt)
  ln((1390, 180), (1390, 680), stroke: st(ink, 2.4pt))
  // 序列函数
  let s(x, y, a, col, tcol) = {
    txt(x, y, "-TACG", size: m, anchor: "west")
    txt(x + 210, y, a, size: m, fill: tcol, anchor: "west")
    txt(x + 250, y, "ATT-", size: m, anchor: "west")
  }
  s(20, 140, "A", blue, blue)
  s(20, 280, "A", blue, blue)
  s(1850, 120, "A", blue, blue)
  s(1850, 260, "A", blue, blue)
  // 孩子：上一行 T 突变红色
  txt(380, 800, "-TACG", size: m, anchor: "west")
  txt(600, 800, "T", size: m, fill: red, anchor: "west")
  txt(650, 800, "ATT-", size: m, anchor: "west")
  txt(380, 960, "-TACG", size: m, anchor: "west")
  txt(600, 960, "A", size: m, fill: blue, anchor: "west")
  txt(650, 960, "ATT-", size: m, anchor: "west")
  arr((760, 600), (760, 770), col: red, t: 2pt, scale: 0.7)
})
