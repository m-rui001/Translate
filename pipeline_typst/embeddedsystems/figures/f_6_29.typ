// 图 6.29 带权 DAG（红色边权）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 331 / 417, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(417, 331, wcm: 12)
  bg()
  let n = (
    (1, 180, 20), (2, 40, 110), (3, 120, 120), (4, 190, 120), (5, 250, 120), (6, 360, 120),
    (7, 70, 230), (8, 180, 250), (9, 310, 230), (10, 180, 310),
  )
  let edges = (
    (1, 2, 0), (1, 3, 0), (1, 4, 3), (1, 5, 3), (1, 6, 11),
    (2, 7, 7), (2, 8, 7), (3, 8, 7), (4, 8, 7), (4, 9, 0), (5, 9, 7),
    (5, 8, 7), (6, 9, 0), (7, 10, 0), (8, 10, 0), (9, 10, 0),
  )
  for e in edges {
    let a = n.at(e.at(0) - 1)
    let b = n.at(e.at(1) - 1)
    let dx = b.at(1) - a.at(1)
    let dy = b.at(2) - a.at(2)
    let d = calc.sqrt(dx * dx + dy * dy)
    arr(a.at(1) + dx / d * 18, a.at(2) + dy / d * 18, b.at(1) - dx / d * 18, b.at(2) - dy / d * 18, lw: 0.7, scale: 0.25, col: red)
    if e.at(2) > 0 {
      txt((a.at(1) + b.at(1)) / 2 + 6, (a.at(2) + b.at(2)) / 2 - 8, str(e.at(2)), px: 15, fill: red)
    }
  }
  for p in n {
    circ(p.at(1), p.at(2), 18, fill: white, lw: 0.9)
    txt(p.at(1), p.at(2), str(p.at(0)), px: 17)
  }
})
