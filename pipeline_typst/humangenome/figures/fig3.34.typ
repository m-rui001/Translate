// 图 3.34 —— 两种可能来源树：以概率 w 的 P2/P3 紧密树与概率 1−w 的常规树
// 原图 850×454
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 850
#let H = 454
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let rd = rgb("#e04030")
  let w = 4pt
  let hd = ("Segoe Print", "Comic Sans MS")
  txt(2, 14, "different parts of their genome come from a mixture of two different trees,", size: 6pt, anchor: "west", font: ("Times New Roman",), style: "italic")
  txt(2, 40, "like this:", size: 6pt, anchor: "west", font: ("Times New Roman",))
  let tree(ox, title, redprob, tight) = {
    txt(ox + 160, 80, "PROBABILITY = ", size: 8.2pt, font: hd)
    txt(ox + 420, 80, redprob, size: 9.1pt, font: hd, fill: rd)
    let top = (ox + 160, 110)
    ln(top, (ox + 65, 210), stroke: st(o, w))
    ln(top, (ox + 285, 210), stroke: st(o, w))
    circle(top.at(0), top.at(1), 7, fill: o, stroke: none)
    txt(top.at(0) - 40, 160, "a", size: 10.9pt, font: hd); txt(top.at(0) + 70, 155, "d", size: 10.9pt, font: hd)
    let n1 = (ox + 65, 210); let n2 = (ox + 285, 210)
    if tight {
      // P2-P3 共享支 (c1,c2,e1)
      ln(n1, (ox + 50, 330), stroke: st(o, w))
      ln(n1, (ox + 120, 270), stroke: st(o, w))
      txt(ox + 75, 250, "c1", size: 8.2pt, fill: rd)
      ln((ox + 120, 270), (ox + 90, 330), stroke: st(o, w))
      ln((ox + 120, 270), (ox + 170, 330), stroke: st(o, w))
      txt(ox + 100, 315, "c2", size: 8.2pt, fill: rd); txt(ox + 150, 280, "e1", size: 8.2pt, fill: rd)
      for p in ((ox + 50, 340), (ox + 90, 340), (ox + 170, 340)) { circle(p.at(0), p.at(1), 7, fill: o, stroke: none) }
      txt(ox + 35, 350, "P", size: 10pt, font: hd); txt(ox + 55, 360, "1", size: 6pt, font: hd)
      txt(ox + 78, 358, "P", size: 10pt, font: hd); txt(ox + 98, 368, "2", size: 6pt, font: hd)
      txt(ox + 158, 358, "P", size: 10pt, font: hd); txt(ox + 178, 368, "3", size: 6pt, font: hd)
      txt(ox + 20, 280, "b", size: 10pt, font: hd)
    } else {
      ln(n1, (ox + 30, 330), stroke: st(o, w)); ln(n1, (ox + 105, 330), stroke: st(o, w))
      txt(ox + 45, 275, "b", size: 10pt, font: hd); txt(ox + 85, 265, "c1", size: 9.1pt, fill: rd); txt(ox + 80, 315, "c2", size: 8.2pt, fill: rd)
      ln(n2, (ox + 250, 330), stroke: st(o, w)); ln(n2, (ox + 330, 330), stroke: st(o, w))
      txt(ox + 285, 290, "e", size: 10pt, font: hd); txt(ox + 335, 265, "f", size: 10pt, font: hd)
      for p in ((ox + 30, 340), (ox + 105, 340), (ox + 250, 340), (ox + 330, 340)) { circle(p.at(0), p.at(1), 7, fill: o, stroke: none) }
      txt(ox + 15, 350, "P", size: 10pt, font: hd); txt(ox + 35, 360, "1", size: 6pt, font: hd)
      txt(ox + 93, 358, "P", size: 10pt, font: hd); txt(ox + 113, 368, "2", size: 6pt, font: hd)
      txt(ox + 238, 358, "P", size: 10pt, font: hd); txt(ox + 258, 368, "3", size: 6pt, font: hd)
      txt(ox + 318, 358, "P", size: 10pt, font: hd); txt(ox + 338, 368, "4", size: 6pt, font: hd)
    }
  }
  tree(60, "w", "w", true)
  tree(480, "1-w", "1−w", false) // 修正标题前缀
  // 正文底部
  txt(2, 380, "Now the covariances are a weighted sum of the covariances in these two", size: 6pt, anchor: "west", font: ("Times New Roman",))
  txt(2, 406, "different trees:", size: 6pt, anchor: "west", font: ("Times New Roman",))
})
