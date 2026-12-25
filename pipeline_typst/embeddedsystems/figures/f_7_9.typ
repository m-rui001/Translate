// 图 7.9 带源节点的任务图变换
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 201 / 694, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(694, 201, wcm: 14)
  bg()
  let draw_graph(x0) = {
    let n = (
      (1, x0 + 10, 100), (2, x0 + 90, 34), (3, x0 + 90, 94),
      (4, x0 + 160, 34), (5, x0 + 180, 100),
    )
    // 源点黑圆
    circ(x0 + 70, 18, 7, fill: black, stroke: none)
    arr(x0 + 72, 24, x0 + 88, 30, lw: 0.7, scale: 0.25)
    for p in n {
      circ(p.at(1), p.at(2), 15, fill: white, lw: 0.8)
      txt(p.at(1), p.at(2), $tau_#(p.at(0))$, px: 14)
    }
    for (a, b) in ((1, 2), (1, 3), (2, 4), (3, 4), (3, 100), (4, 5)) {
      if b == 100 { continue }
      let p1 = n.at(a - 1)
      let p2 = n.at(b - 1)
      let dx = p2.at(1) - p1.at(1)
      let dy = p2.at(2) - p1.at(2)
      let d = calc.sqrt(dx * dx + dy * dy)
      arr(p1.at(1) + dx / d * 15, p1.at(2) + dy / d * 15, p2.at(1) - dx / d * 15, p2.at(2) - dy / d * 15, lw: 0.7, scale: 0.25)
    }
  }
  draw_graph(20)
  arr(250, 70, 310, 70, lw: 1.0, scale: 0.4)
  draw_graph(340)
})
