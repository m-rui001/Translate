// 图 8.5  ECS 与 PVS 之间有效转移系数 t_ep 以及 k_e 不同时脑内总示踪剂含量
#set page(width: 14cm, height: 3.47cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PXW = 1040
#let PXH = 258
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let cols = (rgb(40, 95, 185), rgb(235, 125, 35), rgb(50, 165, 75), rgb(215, 55, 55))
#let conc(t, peak, tp: 18, lam: 0.045) = { if t <= tp { peak * t / tp } else { peak * calc.exp(-lam * (t - tp)) } }

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 顶部残留文字（原图左上）
  content(P(10, 22), anchor: "north-west", text(size: fs(17))[k_e values (mm/s): 0.2, 2, 20])

  let titles = ("$k_e = 0.2$", "$k_e = 2$", "$k_e = 20$")
  for pi in range(3) {
    let x0 = 52 + pi * 275
    let x1 = x0 + 230
    let y0 = 205
    let y1 = 55
    let sx(t) = x0 + t / 72 * (x1 - x0)
    let sy(v) = y0 - v / 0.065 * (y0 - y1)
    draw.line(P(x0, y0), P(x1, y0), stroke: (paint: black, thickness: 0.7pt))
    draw.line(P(x0, y0), P(x0, y1), stroke: (paint: black, thickness: 0.7pt))
    for t in (0, 20, 40, 60) {
      let x = sx(t)
      draw.line(P(x, y0), P(x, y0 + 5), stroke: (paint: black, thickness: 0.5pt))
      draw.content(P(x, y0 + 16), text(size: fs(18))[#t])
    }
    for v in (0, 0.02, 0.04, 0.06) {
      let y = sy(v)
      draw.line(P(x0 - 4, y), P(x0, y), stroke: (paint: black, thickness: 0.5pt))
      if pi == 0 { draw.content(P(x0 - 8, y), anchor: "east", text(size: fs(17))[#(if v == 0 { "0" } else { str(v) })]) }
    }
    draw.content(P(x0 + 115, 34), text(size: fs(20))[#titles.at(pi)])
    // 四条 t_ep 曲线（实线）
    for ci in range(4) {
      let pk = 0.05 + ci * 0.004
      let pts = ()
      for k in range(0, 41) { let t = k / 40 * 72; pts.push(P(sx(t), sy(conc(t, pk * (0.9 + pi * 0.06), lam: 0.04)))) }
      draw.line(..pts, stroke: (paint: cols.at(ci), thickness: 1.0pt))
    }
    // SC1（虚线）与 SC2（点划线）
    let sc1 = ()
    let sc2 = ()
    for k in range(0, 41) {
      let t = k / 40 * 72
      sc1.push(P(sx(t), sy(conc(t, 0.056 * (1.0 - pi * 0.03), lam: 0.06))))
      sc2.push(P(sx(t), sy(conc(t, 0.060 * (1.0 - pi * 0.04), lam: 0.032))))
    }
    draw.line(..sc1, stroke: (paint: black, thickness: 1.0pt, dash: (4pt, 3pt)))
    draw.line(..sc2, stroke: (paint: black, thickness: 1.0pt, dash: "dash-dotted"))
  }

  // 图例（右侧）
  let leg = (("t_ep", cols.at(0)), ("t_ep", cols.at(1)), ("t_ep", cols.at(2)), ("t_ep", cols.at(3)),
             ("SC1", black), ("SC2", black))
  for (i, (s, c)) in leg.enumerate() {
    let y = 65 + i * 28
    if i < 4 {
      draw.line(P(885, y), P(925, y), stroke: (paint: c, thickness: 1.2pt))
    } else if i == 4 {
      draw.line(P(885, y), P(925, y), stroke: (paint: c, thickness: 1.1pt, dash: (4pt, 3pt)))
    } else {
      draw.line(P(885, y), P(925, y), stroke: (paint: c, thickness: 1.1pt, dash: "dash-dotted"))
    }
    draw.content(P(935, y), anchor: "west", text(size: fs(18))[#s])
  }
  content(P(420, 240), text(size: fs(20))[Time (h)])
})
