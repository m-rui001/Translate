// =====================================================================
// 图 26.8 —— 各国客运/货运构成百分比（Cars&moto / Buses / Trucks）
// 原图：fig_26_26_8.png（608×351 px）
// 六个国家/地区：USA、EU、Japan、China、Brazil、Malaysia；
// 100% 堆叠柱， категории：Cars&moto（蓝）、Buses（橙）、Trucks（灰）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 608
#let H0 = 351
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-car = rgb("#4472C4")
#let c-bus = rgb("#ED7D31")
#let c-truck = rgb("#BFBFBF")

// 斜线纹理
#let hatch(x0, y0, x1, y1, step: 10) = {
  let n = int((x1 - x0 + y1 - y0) / step)
  for i in range(n) {
    let c = y0 + i * step
    let xa = calc.max(x0, c - y1 + x0)
    let ya = c - (xa - x0)
    let xb = calc.min(x1, c - y0 + x0)
    let yb = c - (xb - x0)
    if xa < xb {
      draw.line(P(xa, ya), P(xb, yb), stroke: (paint: rgb("#E6E6E6"), thickness: 0.5pt))
    }
  }
}

// 绘图区：x=48..585，y=18..282
#let xl = 48
#let xr = 585
#let ytop = 18
#let ybot = 282
#let yy(v) = ybot - v * (ybot - ytop) / 100

#let data = (
  ("美国", (73.5, 0.8, 25.7)),
  ("欧盟", (59.0, 2.6, 38.4)),
  ("日本", (52.5, 1.6, 45.9)),
  ("中国", (46.0, 11.0, 43.0)),
  ("巴西", (44.0, 5.0, 51.0)),
  ("马来西亚", (64.0, 9.0, 27.0)),
)
#let cols = (c-car, c-bus, c-truck)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  hatch(xl, ytop, xr, ybot)
  for k in range(6) {
    let v = k * 20
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(34, yy(v), str(v) + "%", size: 8.5pt, anchor: "east")
  }
  draw.rect(P(xl, ytop), P(xr, ybot), fill: none, stroke: (paint: rgb("#B0B0B0"), thickness: 0.6pt))

  let slot = (xr - xl) / 6
  let bw = 48
  for (i, (name, vals)) in data.enumerate() {
    let cx = xl + (i + 0.5) * slot
    let acc = 0
    for (j, v) in vals.enumerate() {
      let y0 = yy(acc)
      let y1 = yy(acc + v)
      draw.rect(P(cx - bw / 2, y0), P(cx + bw / 2, y1), fill: cols.at(j), stroke: none)
      acc += v
    }
    txt(cx, 301, name, size: 9pt)
  }

  // 底部图例
  let leg = (("汽车与摩托", c-car, 150), ("公共汽车", c-bus, 270), ("货车", c-truck, 350))
  for (name, col, lx) in leg {
    draw.rect(P(lx, 326), P(lx + 12, 338), fill: col, stroke: none)
    txt(lx + 17, 332, name, size: 9pt, anchor: "west")
  }
})
