// 图 1.53 —— 读段比对：双端读段比对到参考基因组，允许错配
// 原图 2321×1933，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2321
#let H = 1933
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2b34c9")
  let red = rgb("#d02a1e")
  let m = 14.5pt
  txt(430, 100, "读段比对到参考基因组", size: m, anchor: "west")
  // 左框
  rect(10, 240, 470, 420, stroke: st(blue, 1.8pt), radius: 6pt)
  txt(55, 300, "双端读段", size: 12.5pt, fill: blue, anchor: "west")
  txt(150, 375, "读段", size: 12.5pt, fill: blue, anchor: "west")
  // 读段序列
  txt(580, 345, "ATCCGATCGA", size: 12pt, fill: blue, anchor: "west")
  txt(1160, 345, "TCAGGATCAT", size: 12pt, fill: blue, anchor: "west")
  ln((585, 380), (945, 380), stroke: st(blue, 1.6pt))
  ln((1175, 380), (1495, 380), stroke: st(blue, 1.6pt))
  curve(((960, 360), (1010, 270), (1110, 275), (1145, 350)), stroke: st(blue, 1.4pt))
  // 读段比对箭头
  arr((660, 420), (960, 610), col: blue, t: 1.8pt, scale: 0.8)
  arr((1340, 440), (1745, 610), col: blue, t: 1.8pt, scale: 0.8)
  txt(950, 520, "读段比对", size: 12pt, fill: blue, anchor: "west")
  // 参考序列
  txt(150, 660, "....AACTTAGATCGACGAATCGATCGAATCTTCACATCAGGTTCATACGT.....", size: 11pt, anchor: "west")
  // 参考框
  rect(230, 720, 1160, 890, stroke: st(ink, 2pt))
  txt(275, 785, "参考基因组", size: 12.5pt, anchor: "west")
  txt(500, 860, "（3 GB）", size: 12pt, anchor: "west")
  // 错配标注
  arr((1730, 730), (1700, 675), col: red, t: 1.6pt, scale: 0.7)
  txt(1735, 760, "比对允许", size: 10pt, fill: red, anchor: "west")
  txt(1830, 825, "错配", size: 10pt, fill: red, anchor: "west")
})
