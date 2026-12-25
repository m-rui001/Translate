// 图 6.10 任务依赖 DAG（节点 1–10）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 433 / 452, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(452, 433, wcm: 12)
  bg()
  let n = (
    (1, 190, 30), (2, 60, 150), (3, 160, 165), (4, 250, 165), (5, 350, 170), (6, 430, 165),
    (7, 110, 300), (8, 225, 320), (9, 360, 310), (10, 250, 400),
  )
  let edges = ((1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (2, 7), (2, 8), (3, 8), (4, 8), (4, 9), (5, 9), (5, 8), (6, 9), (7, 10), (8, 10), (9, 10), (7, 8), (8, 9))
  for e in edges {
    let a = n.at(e.at(0) - 1)
    let b = n.at(e.at(1) - 1)
    let dx = b.at(1) - a.at(1)
    let dy = b.at(2) - a.at(2)
    let d = calc.sqrt(dx * dx + dy * dy)
    arr(a.at(1) + dx / d * 20, a.at(2) + dy / d * 20, b.at(1) - dx / d * 20, b.at(2) - dy / d * 20, lw: 0.7, scale: 0.28)
  }
  for p in n {
    circ(p.at(1), p.at(2), 20, fill: white, lw: 0.9)
    txt(p.at(1), p.at(2), str(p.at(0)), px: 18)
  }
})
