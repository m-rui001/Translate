// 图 2.27 写入 SDL 的有限状态机（另一版式）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 528 / 900, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(900, 528, wcm: 14)
  bg()
  txt(0, 40, [FSM to be], px: 16, anchor: "west")
  txt(0, 68, [in SDL], px: 16, anchor: "west")

  let r = 19
  let n = ((370, 92), (475, 92), (580, 92), (690, 92), (840, 92))
  let names = ("A", "B", "C", "D", "E")
  for i in range(5) {
    circ(n.at(i).at(0), n.at(i).at(1), r, fill: white, lw: 0.8)
    txt(n.at(i).at(0), n.at(i).at(1), names.at(i), px: 15, style: "italic")
  }
  let edge(i, j, lab) = {
    let a = n.at(i)
    let b = n.at(j)
    arr(a.at(0) + r, a.at(1), b.at(0) - r, b.at(1), lw: 0.7, scale: 0.28)
    txt((a.at(0) + b.at(0)) / 2, a.at(1) - 16, lab, px: 14, style: "italic")
  }
  edge(0, 1, [g/w])
  edge(1, 2, [h/x])
  edge(2, 3, [i/y])
  edge(3, 4, [j/z])
  pl(((370, 72), (380, 30), (840, 30), (840, 72)), lw: 0.7)
  txt(550, 40, [f/v], px: 14, style: "italic")
  pl(((840, 112), (650, 160), (390, 112)), lw: 0.7)
  arr(394, 114, 388, 111, lw: 0.7, scale: 0.28)
  txt(555, 146, [k], px: 14, style: "italic")
  circ(370, 18, 5, fill: black, stroke: none)
  arr(370, 23, 370, 73, lw: 0.7, scale: 0.28)

  rect(0, 196, 756, 528, fill: white, stroke: ink, lw: 0.8)
  txt(300, 214, [Process P1], px: 18)
  ell(20, 224, 48, 17, fill: white, lw: 0.8)
  let col(x, s, inp, outp, tgt) = {
    rect(x, 280, x + 62, 318, fill: white, stroke: ink, lw: 0.7, radius: 0.2cm)
    txt(x + 31, 299, s, px: 15, style: "italic")
    pl(((x, 342), (x + 62, 342), (x + 62, 378), (x, 378), (x + 12, 360)), close: true, stroke: ink, lw: 0.7)
    txt(x + 31, 360, inp, px: 15, style: "italic")
    pl(((x, 408), (x + 46, 408), (x + 60, 424), (x + 46, 440), (x, 440)), close: true, stroke: ink, lw: 0.7)
    txt(x + 26, 424, outp, px: 15, style: "italic")
    rect(x, 464, x + 62, 500, fill: white, stroke: ink, lw: 0.7, radius: 0.2cm)
    txt(x + 31, 482, tgt, px: 15, style: "italic")
  }
  col(45, "A", "g", "w", "B")
  col(145, "B", "h", "x", "C")
  col(245, "C", "i", "y", "D")
  col(345, "D", "j", "z", "E")
  col(445, "E", "f", "v", "A")
  rect(605, 342, 667, 378, fill: white, stroke: ink, lw: 0.7)
  txt(636, 360, [k], px: 15, style: "italic")
  rect(605, 464, 667, 500, fill: white, stroke: ink, lw: 0.7, radius: 0.2cm)
  txt(636, 482, [A], px: 15, style: "italic")
  for x in (76, 176, 276, 376, 476) {
    arr(x, 318, x, 340, lw: 0.6, scale: 0.25)
    arr(x, 378, x, 406, lw: 0.6, scale: 0.25)
    arr(x, 440, x, 462, lw: 0.6, scale: 0.25)
  }
  pl(((508, 280), (508, 256), (636, 256), (636, 268)), lw: 0.7)
  arr(636, 266, 636, 338, lw: 0.7, scale: 0.28)
  arr(636, 378, 636, 462, lw: 0.7, scale: 0.28)
  arr(20, 243, 20, 278, lw: 0.7, scale: 0.28)
  for i in range(5) {
    let x1 = 76 + i * 100 + 30
    let x2 = 76 + (i + 1) * 100
    arr(x1, 482, x2 - 4, 482, lw: 0.5, scale: 0.25)
  }
})
