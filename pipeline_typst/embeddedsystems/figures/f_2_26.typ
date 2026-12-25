// 图 2.26 写入 SDL 的有限状态机（顶部状态图 + Process P1）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 528 / 900, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(900, 528, wcm: 14)
  bg()
  txt(0, 32, [FSM to be], px: 16, anchor: "west")
  txt(0, 60, [in SDL], px: 16, anchor: "west")

  // 顶部状态图
  let r = 19
  let n = ((350, 86), (455, 86), (560, 86), (670, 86), (820, 86))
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
  pl(((350, 66), (360, 24), (820, 24), (820, 66)), lw: 0.7)
  txt(530, 34, [f/v], px: 14, style: "italic")
  pl(((820, 106), (630, 154), (370, 106)), lw: 0.7)
  arr(374, 108, 368, 105, lw: 0.7, scale: 0.28)
  txt(535, 140, [k], px: 14, style: "italic")
  circ(350, 12, 5, fill: black, stroke: none)
  arr(350, 17, 350, 67, lw: 0.7, scale: 0.28)

  // Process P1 框
  rect(0, 186, 750, 528, fill: white, stroke: ink, lw: 0.8)
  txt(300, 204, [Process P1], px: 18)
  ell(20, 214, 48, 17, fill: white, lw: 0.8)
  let col(x, s, inp, outp, tgt) = {
    rect(x, 274, x + 62, 312, fill: white, stroke: ink, lw: 0.7, radius: 0.2cm)
    txt(x + 31, 293, s, px: 15, style: "italic")
    pl(((x, 338), (x + 62, 338), (x + 62, 374), (x, 374), (x + 12, 356)), close: true, stroke: ink, lw: 0.7)
    txt(x + 31, 356, inp, px: 15, style: "italic")
    pl(((x, 404), (x + 46, 404), (x + 60, 420), (x + 46, 436), (x, 436)), close: true, stroke: ink, lw: 0.7)
    txt(x + 26, 420, outp, px: 15, style: "italic")
    rect(x, 460, x + 62, 496, fill: white, stroke: ink, lw: 0.7, radius: 0.2cm)
    txt(x + 31, 478, tgt, px: 15, style: "italic")
  }
  col(45, "A", "g", "w", "B")
  col(145, "B", "h", "x", "C")
  col(245, "C", "i", "y", "D")
  col(345, "D", "j", "z", "E")
  col(445, "E", "f", "v", "A")
  rect(600, 338, 662, 374, fill: white, stroke: ink, lw: 0.7)
  txt(631, 356, [k], px: 15, style: "italic")
  rect(600, 460, 662, 496, fill: white, stroke: ink, lw: 0.7, radius: 0.2cm)
  txt(631, 478, [A], px: 15, style: "italic")
  for x in (76, 176, 276, 376, 476) {
    arr(x, 312, x, 336, lw: 0.6, scale: 0.25)
    arr(x, 374, x, 402, lw: 0.6, scale: 0.25)
    arr(x, 436, x, 458, lw: 0.6, scale: 0.25)
  }
  pl(((508, 274), (508, 250), (631, 250), (631, 264)), lw: 0.7)
  arr(631, 262, 631, 334, lw: 0.7, scale: 0.28)
  arr(631, 374, 631, 458, lw: 0.7, scale: 0.28)
  arr(20, 233, 20, 272, lw: 0.7, scale: 0.28)
  for i in range(5) {
    let x1 = 76 + i * 100 + 30
    let x2 = 76 + (i + 1) * 100
    arr(x1, 478, x2 - 4, 478, lw: 0.5, scale: 0.25)
  }
})
