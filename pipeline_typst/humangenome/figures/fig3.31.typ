// 图 3.31 —— 页面摘录：分支间漂移独立，E[(p1−p0)(p2−p0)]=0 与共享分支的协方差
// 原图 850×820
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 850
#let H = 700
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.1pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let hd = ("Segoe Print", "Comic Sans MS")
  let para(y, lines) = {
    for (i, t) in lines.enumerate() { txt(4, y + i * 28, t, size: 6.8pt, anchor: "west") }
  }
  para(28, ("Next, how does this look if we have multiple populations related by a", "population tree? A key implication of our model is that drift along dif-", "ferent branches is independent ⁴²⁷ ⁴²⁸:"))
  // 加粗 drift along different branches is independent
  // 小树
  curve(((250, 175), (270, 210), (285, 230)), stroke: st(o, 5pt))
  curve(((300, 175), (280, 210), (295, 230)), stroke: st(o, 5pt))
  txt(285, 150, "P", size: 9pt, font: hd); txt(320, 165, "0", size: 6pt, font: hd)
  txt(240, 250, "P", size: 8.3pt, font: hd); txt(270, 265, "1", size: 6pt, font: hd)
  txt(315, 250, "P", size: 8.3pt, font: hd); txt(345, 265, "2", size: 6pt, font: hd)
  txt(420, 200, "E[(p", size: 10.9pt, font: hd); txt(492, 210, "1", size: 6.4pt, font: hd); txt(520, 200, "−p", size: 10.9pt, font: hd); txt(558, 210, "0", size: 6.4pt, font: hd); txt(590, 200, ")(p", size: 10.9pt, font: hd); txt(640, 210, "2", size: 6.4pt, font: hd); txt(668, 200, "−p", size: 10.9pt, font: hd); txt(706, 210, "0", size: 6.4pt, font: hd); txt(735, 200, ")] = 0", size: 10.9pt, font: hd)
  para(310, ("Notice that the quantity E[(p₁ − p₀)(p₂ − p₀)] measures the covariance of", "frequencies between populations 1 and 2, so in this tree we expect zero", "covariance between these two populations."))
  para(420, ("What about for populations that share a branch? Using the assumption", "that drift is independent along each branch we can show the following:"))
  // 底部小图
  txt(260, 560, "P", size: 10.2pt, font: hd); txt(295, 575, "0", size: 6pt, font: hd)
  ln((280, 600), (280, 670), stroke: st(o, 5pt))
  txt(252, 660, "a", size: 9pt, font: hd)
  txt(420, 590, "E[(p", size: 10.9pt, font: hd); txt(495, 600, "1", size: 6.4pt, font: hd); txt(522, 590, "−p", size: 10.9pt, font: hd); txt(562, 600, "0", size: 6.4pt, font: hd); txt(592, 590, ")", size: 10.9pt, font: hd)
  txt(618, 560, "2", size: 6pt, font: hd)
  txt(615, 590, "] = a+b", size: 10.9pt, font: hd)
})
