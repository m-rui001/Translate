// 图 2.5 用红框标出子图（τ3、τ4）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 173 / 366, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(366, 173, wcm: 14)
  bg()
  let r = 17
  let n = ((30, 78), (122, 38), (122, 118), (216, 118), (330, 78))
  let lab = ($tau_1$, $tau_2$, $tau_3$, $tau_4$, $tau_5$)
  for i in range(5) {
    circ(n.at(i).at(0), n.at(i).at(1), r, fill: white, lw: 0.9)
    txt(n.at(i).at(0), n.at(i).at(1), lab.at(i), px: 19)
  }
  let e(i, j) = {
    let a = n.at(i)
    let b = n.at(j)
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let d = calc.sqrt(dx * dx + dy * dy)
    arr(a.at(0) + dx / d * r, a.at(1) + dy / d * r, b.at(0) - dx / d * r, b.at(1) - dy / d * r, lw: 0.8, scale: 0.35)
  }
  e(0, 1)
  e(0, 2)
  e(1, 4)
  e(2, 3)
  e(3, 4)
  // 红色矩形框选 τ3、τ4
  rect(96, 94, 244, 142, fill: none, stroke: red, lw: 1.1)
})
