// 图 3.33 —— 页面摘录：协方差=共享分支之和 + 混合情形树的开头
// 原图 850×729
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 850
#let H = 729
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let hd = ("Segoe Print", "Comic Sans MS")
  // 小树
  let top = (200, 35)
  let n1 = (145, 120); let n2 = (250, 115)
  ln(top, n1, stroke: st(o, 2pt)); ln(top, n2, stroke: st(o, 2pt))
  ln(n1, (120, 195), stroke: st(o, 2pt)); ln(n1, (170, 195), stroke: st(o, 2pt))
  ln(n2, (235, 195), stroke: st(o, 2pt)); ln(n2, (295, 190), stroke: st(o, 2pt))
  for p in (top, (120, 195), (170, 195), (235, 195), (295, 190)) { circle(p.at(0), p.at(1), 4, fill: o, stroke: none) }
  txt(208, 20, "P", size: 6.9pt); txt(225, 25, "0", size: 6pt)
  txt(108, 202, "P", size: 6.4pt); txt(123, 207, "1", size: 6pt)
  txt(158, 202, "P", size: 6.4pt); txt(173, 207, "2", size: 6pt)
  txt(225, 202, "P", size: 6.4pt); txt(240, 207, "3", size: 6pt)
  txt(286, 197, "P", size: 6.4pt); txt(301, 202, "4", size: 6pt)
  txt(180, 70, "a", size: 6pt); txt(240, 70, "d", size: 6pt)
  txt(128, 155, "b", size: 6pt); txt(170, 150, "c", size: 6pt)
  txt(262, 150, "e", size: 6pt); txt(322, 150, "f", size: 6pt)
  // 小表格
  ln((360, 10), (360, 235), stroke: st(o, 2pt))
  ln((360, 50), (830, 50), stroke: st(o, 2pt))
  for (i, x) in (420, 520, 620, 730).enumerate() { txt(x, 30, "P" + str(i + 1) + "−P0", size: 6pt, font: hd) }
  for (i, y) in (75, 118, 160, 200).enumerate() { txt(365, y, "P" + str(i + 1) + "−P0", size: 6pt, font: hd) }
  let cells = (("a+b", "a", "0", "0"), ("a", "a+c", "0", "0"), ("0", "0", "d+e", "d"), ("0", "0", "d", "d+f"))
  for (r, row) in cells.enumerate() {
    for (c, v) in row.enumerate() { txt((420, 520, 620, 730).at(c), 75 + r * 42, v, size: 6.4pt, font: hd) }
  }
  // 正文
  let para(y, lines, ital: false) = {
    for (i, t) in lines.enumerate() { txt(4, y + i * 27, t, size: 7.2pt, anchor: "west", style: if ital { "italic" } else { "normal" }) }
  }
  para(300, ("In short, we calculate expected values of the form E[(p_i − p_0)(p_j − p_0)] as the", "sum of the branches shared between i and j. This simple calculation rule", "extends directly to larger trees as well."), ital: true)
  para(400, ("What about admixture? The tree below shows a similar relationship among", "the populations, but with an admixture event contributing a fraction w of", "the ancestry to Population 3:"))
  // 底部混合树开头
  let t2 = (430, 560)
  ln(t2, (340, 720), stroke: st(o, 3pt)); ln(t2, (500, 720), stroke: st(o, 3pt))
  circle(t2.at(0), t2.at(1), 6, fill: o, stroke: none)
  txt(445, 540, "P", size: 10.9pt, font: hd); txt(468, 550, "0", size: 6.4pt, font: hd)
  txt(385, 630, "a", size: 9.9pt, font: hd); txt(465, 620, "d", size: 10.9pt, font: hd)
})
