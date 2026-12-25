// 图 8.8  由 MRI 导出的数据与双区室/单区室模型仿真的全脑、灰质与白质总示踪剂含量
#set page(width: 14cm, height: 3.43cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PXW = 1040
#let PXH = 255
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let conc(t, peak, tp: 18, lam: 0.045) = { if t <= tp { peak * t / tp } else { peak * calc.exp(-lam * (t - tp)) } }

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  let titles = ("全脑", "灰质", "白质")
  let peaks = (0.066, 0.046, 0.025)
  let data = (((4, 0.024), (24, 0.060), (48, 0.038), (68, 0.031)),
              ((4, 0.018), (24, 0.044), (48, 0.021), (68, 0.015)),
              ((4, 0.008), (24, 0.019), (48, 0.014), (68, 0.012)))

  for pi in range(3) {
    let x0 = 62 + pi * 275
    let x1 = x0 + 230
    let y0 = 200
    let y1 = 42
    let sx(t) = x0 + t / 72 * (x1 - x0)
    let sy(v) = y0 - v / 0.08 * (y0 - y1)
    draw.line(P(x0, y0), P(x1, y0), stroke: (paint: black, thickness: 0.7pt))
    draw.line(P(x0, y0), P(x0, y1), stroke: (paint: black, thickness: 0.7pt))
    for t in (0, 20, 40, 60) {
      let x = sx(t)
      draw.line(P(x, y0), P(x, y0 + 5), stroke: (paint: black, thickness: 0.5pt))
      draw.content(P(x, y0 + 15), text(size: fs(18))[#t])
    }
    for v in (0, 0.02, 0.04, 0.06, 0.08) {
      let y = sy(v)
      draw.line(P(x0 - 4, y), P(x0, y), stroke: (paint: black, thickness: 0.5pt))
      if pi == 0 { draw.content(P(x0 - 8, y), anchor: "east", text(size: fs(17))[#(if v == 0 { "0" } else { str(v) })]) }
    }
    draw.content(P(x0 + 115, 30), text(size: fs(19))[#titles.at(pi)])
    // TC（蓝）、SC1（橙）、SC2（绿）
    for (ci, (fac, lam)) in ((1.0, 0.04), (0.55, 0.045), (0.25, 0.05)).enumerate() {
      let pts = ()
      for k in range(0, 41) { let t = k / 40 * 72; pts.push(P(sx(t), sy(conc(t, peaks.at(pi) * fac, lam: lam)))) }
      let c = (rgb(40, 95, 185), rgb(235, 125, 35), rgb(50, 165, 75)).at(ci)
      draw.line(..pts, stroke: (paint: c, thickness: 1.1pt))
    }
    // 数据（黑色 x 标记）
    for (t, v) in data.at(pi) {
      let x = sx(t)
      let y = sy(v)
      draw.line(P(x - 5, y - 5), P(x + 5, y + 5), stroke: (paint: black, thickness: 1.1pt))
      draw.line(P(x - 5, y + 5), P(x + 5, y - 5), stroke: (paint: black, thickness: 1.1pt))
    }
    if pi == 0 {
      // 图例
      let leg = (("TC", rgb(40, 95, 185)), ("SC1", rgb(235, 125, 35)), ("SC2", rgb(50, 165, 75)))
      for (i, (s, c)) in leg.enumerate() {
        let lx = 90 + i * 58
        draw.line(P(lx, 55), P(lx + 24, 55), stroke: (paint: c, thickness: 1.2pt))
        draw.content(P(lx + 29, 55), anchor: "west", text(size: fs(16))[#s])
      }
      // 数据图例
      draw.line(P(90, 82), P(98, 74), stroke: (paint: black, thickness: 1.0pt))
      draw.line(P(90, 74), P(98, 82), stroke: (paint: black, thickness: 1.0pt))
      draw.content(P(104, 78), anchor: "west", text(size: fs(16))[Data])
    }
  }
  content(P(215, 238), text(size: fs(19))[Time (h)])
  content(P(490, 238), text(size: fs(19))[Time (h)])
  content(P(765, 238), text(size: fs(19))[Time (h)])
})
