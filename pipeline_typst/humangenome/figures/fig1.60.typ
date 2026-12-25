// 图 1.60 —— 孩子中的一个单核苷酸突变：家庭三人组检测新发突变
// 原图 866×570（含上下英文正文的截图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 866
#let H = 570
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(4, 20, "an allele that is not present in either parent, this must have arisen by mu-", size: 9.6pt, anchor: "west")
  txt(4, 44, "tation, most likely in the germline of a parent ⁹⁴:", size: 9.6pt, anchor: "west")
  let red = rgb("#c0392b")
  let blue = rgb("#2b34c9")
  // 父亲方框
  rect(330, 130, 380, 180, stroke: st(ink, 1.4pt))
  // 母亲圆圈
  circle(500, 155, 26, stroke: st(ink, 1.4pt))
  ln((380, 155), (474, 155), stroke: st(ink, 1.2pt))
  // 孩子方框
  rect(430, 260, 480, 310, stroke: st(ink, 1.4pt))
  ln((455, 180), (455, 260), stroke: st(ink, 1.2pt))
  // 父亲序列
  txt(70, 140, "-TACG", size: 11pt, anchor: "west")
  txt(170, 140, "A", size: 11pt, fill: red, anchor: "west")
  txt(190, 140, "ATT-", size: 11pt, anchor: "west")
  txt(70, 185, "-TACG", size: 11pt, anchor: "west")
  txt(170, 185, "A", size: 11pt, fill: red, anchor: "west")
  txt(190, 185, "ATT-", size: 11pt, anchor: "west")
  // 母亲序列（图上左侧框旁为 AA，实际图中右/左）
  txt(520, 140, "-TACG", size: 11pt, anchor: "west")
  txt(620, 140, "A", size: 11pt, fill: blue, anchor: "west")
  txt(640, 140, "ATT-", size: 11pt, anchor: "west")
  txt(520, 185, "-TACG", size: 11pt, anchor: "west")
  txt(620, 185, "A", size: 11pt, fill: blue, anchor: "west")
  txt(640, 185, "ATT-", size: 11pt, anchor: "west")
  // 孩子序列：新发 T
  arr((175, 225), (175, 262), col: red, t: 1pt, scale: 0.4)
  txt(110, 285, "-TACG", size: 11pt, anchor: "west")
  txt(212, 285, "T", size: 12pt, fill: red, anchor: "west")
  txt(235, 285, "ATT-", size: 11pt, anchor: "west")
  txt(110, 330, "-TACG", size: 11pt, anchor: "west")
  txt(212, 330, "A", size: 11pt, fill: blue, anchor: "west")
  txt(235, 330, "ATT-", size: 11pt, anchor: "west")
  // 底部正文
  txt(4, 400, "Starting around 2010, with access to 2nd-generation sequencing, there", size: 9.6pt, anchor: "west")
  txt(4, 425, "has been a series of studies characterizing mutation rates in a variety of", size: 9.6pt, anchor: "west")
  txt(4, 450, "populations ⁹⁵. Several of the most extensive studies have come from the", size: 9.6pt, anchor: "west")
})
