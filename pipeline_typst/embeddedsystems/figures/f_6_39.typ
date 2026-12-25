// 图 6.39 六任务依赖图（τ1–τ6）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 263 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 263, wcm: 14)
  bg()
  let n = (
    (1, 50, 40), (2, 50, 170), (3, 180, 105), (4, 330, 40), (5, 330, 170), (6, 480, 105),
  )
  for p in n {
    circ(p.at(1), p.at(2), 26, fill: white, lw: 0.9)
    txt(p.at(1), p.at(2), $tau_#(p.at(0))$, px: 19)
  }
  let edges = ((1, 3), (2, 3), (3, 4), (3, 5), (2, 4), (1, 5), (4, 6), (5, 6))
  for e in edges {
    let a = n.at(e.at(0) - 1)
    let b = n.at(e.at(1) - 1)
    let dx = b.at(1) - a.at(1)
    let dy = b.at(2) - a.at(2)
    let d = calc.sqrt(dx * dx + dy * dy)
    arr(a.at(1) + dx / d * 26, a.at(2) + dy / d * 26, b.at(1) - dx / d * 26, b.at(2) - dy / d * 26, lw: 0.8, scale: 0.3)
  }
})
