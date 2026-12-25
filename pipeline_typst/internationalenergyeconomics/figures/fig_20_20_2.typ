// =====================================================================
// 图 20.2 —— 按类别划分的百分比结构（2015–2018，单位：%）
// 原图：fig_20_20_2.png（881×693 px）
// 结构：100% 堆叠柱（GOG/BIM/NET/RCS/RSP/RBC/NP/OPE）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 881
#let H0 = 693
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let c-gog = rgb("#4472C4")
#let c-bim = rgb("#ED7D31")
#let c-net = rgb("#A5A5A5")
#let c-rcs = rgb("#FFC000")
#let c-rsp = rgb("#5B9BD5")
#let c-rbc = rgb("#70AD47")
#let c-np  = rgb("#264478")
#let c-ope = rgb("#9E480E")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

// 绘图区：y=18 对应 100%，y=612 对应 0%
#let ytop = 18
#let ybot = 612
#let yy(v) = ybot - v * (ybot - ytop) / 100

#let cats = (
  ("GOG", c-gog), ("BIM", c-bim), ("NET", c-net), ("RCS", c-rcs),
  ("RSP", c-rsp), ("RBC", c-rbc), ("NP", c-np),  ("OPE", c-ope),
)
// 各年百分比（自下而上；NET 与 NP 为原图中的极窄色带）
#let data = (
  (2015, (45, 4, 0.5, 10, 15, 6, 0.5, 19)),
  (2016, (44, 4, 0.5, 10, 15, 6, 0.5, 20)),
  (2017, (46, 3, 0.5, 11, 14, 6, 0.5, 19)),
  (2018, (47, 3, 0.5, 10, 14, 6, 0.5, 19)),
)
#let bw = 82
#let centers = (148, 368, 588, 808)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  for k in range(11) {
    let v = k * 10
    draw.line(P(42, yy(v)), P(880, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(22, yy(v), str(v) + "%", size: 9.5pt, anchor: "east")
  }
  draw.line(P(42, ybot), P(880, ybot), stroke: (paint: rgb("#BFBFBF"), thickness: 0.8pt))

  for (i, (yr, vals)) in data.enumerate() {
    let cx = centers.at(i)
    let acc = 0
    for (j, (name, col)) in cats.enumerate() {
      let v = vals.at(j)
      let y0 = yy(acc)
      let y1 = yy(acc + v)
      draw.rect(P(cx - bw / 2, y0), P(cx + bw / 2, y1), fill: col, stroke: (paint: white, thickness: 0.8pt))
      if v >= 1.5 {
        txt(cx, (y0 + y1) / 2, str(calc.round(v)), size: 9.5pt)
      }
      acc += v
    }
    txt(cx, 640, str(yr), size: 9.5pt)
  }

  // 底部图例
  let items = (
    ("GOG", c-gog, 142), ("BIM", c-bim, 235), ("NET", c-net, 322), ("RCS", c-rcs, 397),
    ("RSP", c-rsp, 488), ("RBC", c-rbc, 573), ("NP", c-np, 652), ("OPE", c-ope, 725),
  )
  for (name, col, lx) in items {
    draw.rect(P(lx, 662), P(lx + 14, 677), fill: col, stroke: none)
    txt(lx + 21, 670, name, size: 9pt, anchor: "west")
  }
})
