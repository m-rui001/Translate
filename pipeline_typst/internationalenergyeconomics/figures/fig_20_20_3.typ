// =====================================================================
// 图 20.3 —— GOG/BIM/OPE 结构：数量（左面板）与百分比（右面板）
// 原图：fig_20_20_3.png（884×533 px）
// 左：0–100 数量堆叠柱；右：0–100% 份额堆叠柱；两面板各有完整图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 884
#let H0 = 533
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let c-gog = rgb("#4472C4")
#let c-bim = rgb("#ED7D31")
#let c-net = rgb("#A5A5A5")
#let c-rcs = rgb("#FFC000")
#let c-rsp = rgb("#5B9BD5")
#let c-rbc = rgb("#70AD47")
#let c-np  = rgb("#264478")
#let c-ope = rgb("#9E480E")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let left-data = (
  (2015, (52, 10, 38)),
  (2016, (57, 8, 35)),
  (2017, (61, 8, 31)),
  (2018, (61, 9, 30)),
)
#let right-data = (
  (2015, (31, 69)),
  (2016, (24, 76)),
  (2017, (28, 72)),
  (2018, (34, 66)),
)

// 单侧面板：x0..x1 为面板边框，ytop/ybot 为 100/0 高度
#let draw-panel(x0, x1, ytop, ybot, data, pct: false) = {
  // 面板外框
  draw.rect(P(x0, 6), P(x1, 512), fill: none, stroke: (paint: rgb("#D0D0D0"), thickness: 0.8pt))
  let yyd(v) = ybot - v * (ybot - ytop) / 100
  let cats-l = if pct { (("GOG", c-gog), ("OPE", c-ope)) } else { (("GOG", c-gog), ("BIM", c-bim), ("OPE", c-ope)) }
  let centers = (x0 + 100, x0 + 200, x0 + 300, x0 + 400)
  let bw = 58
  for k in range(11) {
    let v = k * 10
    let yv = yyd(v)
    draw.line(P(x0 + 35, yv), P(x1 - 8, yv), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(x0 + 28, yv, if pct { str(v) + "%" } else { str(v) }, size: 8pt, anchor: "east")
  }
  for (i, (yr, vals)) in data.enumerate() {
    let cx = centers.at(i)
    let acc = 0
    for (j, (name, col)) in cats-l.enumerate() {
      let v = vals.at(j)
      let y0 = yyd(acc)
      let y1 = yyd(acc + v)
      draw.rect(P(cx - bw / 2, y0), P(cx + bw / 2, y1), fill: col, stroke: (paint: white, thickness: 0.6pt))
      if v >= 6 {
        txt(cx, (y0 + y1) / 2, str(v), size: 8pt)
      }
      acc += v
    }
    txt(cx, 474, str(yr), size: 8pt)
  }
  // 面板底部完整图例（8 项）
  let leg = (
    ("GOG", c-gog), ("BIM", c-bim), ("NET", c-net), ("RCS", c-rcs),
    ("RSP", c-rsp), ("RBC", c-rbc), ("NP", c-np), ("OPE", c-ope),
  )
  for (k, (name, col)) in leg.enumerate() {
    let lx = x0 + 8 + k * 52
    draw.rect(P(lx, 492), P(lx + 10, 502), fill: col, stroke: none)
    txt(lx + 13, 497, name, size: 7pt, anchor: "west")
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)
  draw-panel(10, 440, 30, 442, left-data, pct: false)
  draw-panel(455, 880, 30, 442, right-data, pct: true)
})
