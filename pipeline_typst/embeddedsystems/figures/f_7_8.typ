// 图 7.8 五任务图到等价任务图的变换
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 151 / 599, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(599, 151, wcm: 14)
  bg()
  let draw_graph(x0) = {
    let n = (
      (1, x0 + 10, 50), (2, x0 + 80, 18), (3, x0 + 80, 82),
      (4, x0 + 150, 18), (5, x0 + 150, 82),
    )
    for p in n {
      circ(p.at(1), p.at(2), 15, fill: white, lw: 0.8)
      txt(p.at(1), p.at(2), $tau_#(p.at(0))$, px: 14)
    }
    for (a, b) in ((1, 2), (1, 3), (2, 4), (3, 5), (4, 5), (3, 4)) {
      let p1 = n.at(a - 1)
      let p2 = n.at(b - 1)
      let dx = p2.at(1) - p1.at(1)
      let dy = p2.at(2) - p1.at(2)
      let d = calc.sqrt(dx * dx + dy * dy)
      arr(p1.at(1) + dx / d * 15, p1.at(2) + dy / d * 15, p2.at(1) - dx / d * 15, p2.at(2) - dy / d * 15, lw: 0.7, scale: 0.25)
    }
  }
  draw_graph(20)
  arr(230, 55, 300, 55, lw: 1.0, scale: 0.4)
  draw_graph(330)
})
