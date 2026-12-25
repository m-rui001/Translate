// =====================================================================
// 图 26.10 —— 货运与客运单位能耗（克油当量/吨公里、克油当量/人公里）
// 原图：fig_26_26_10.png（880×453 px）
// 上：Waterways / Freight Rail / Trucks；下：Passengers rail / Buses / Cars；
// 每个类别并排三根柱：Japan（灰）、Canada（橙）、EU（蓝）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 880
#let H0 = 453
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-jp = rgb("#BFBFBF")
#let c-ca = rgb("#ED7D31")
#let c-eu = rgb("#4472C4")

// 绘图区：x=160（0）..855（140）
#let x0 = 160
#let x1 = 855
#let xx(v) = x0 + v * (x1 - x0) / 140

// 每项：标签、三根柱的中心 y、Japan/Canada/EU 数值
#let items = (
  ("水运",     72, 18, 7, 35),
  ("货运铁路",  123, 21, 4, 7),
  ("货车",        174, 133, 53, 62),
  ("客运铁路", 238, 6, 3, 5),
  ("公共汽车",         292, 20, 17, 20),
  ("小汽车",          343, 37, 50, 35),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 两个小标题
  txt(430, 18, "货运单位能耗（克油当量/吨公里）", size: 10pt)
  txt(420, 222, "客运单位能耗（克油当量/人公里）", size: 10pt)

  // 竖直网格线与 x 轴刻度（0–140，步长 20）
  for k in range(8) {
    let v = k * 20
    draw.line(P(xx(v), 32), P(xx(v), 375), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(xx(v), 398, str(v), size: 9pt)
  }

  // 各类别柱与纵轴标签
  for (name, cy, jp, ca, eu) in items {
    txt(150, cy, name, size: 9pt, anchor: "east")
    let h = 11
    draw.rect(P(x0, cy - 1.5 * h), P(xx(jp), cy - 0.5 * h), fill: c-jp, stroke: none)
    draw.rect(P(x0, cy - 0.5 * h), P(xx(ca), cy + 0.5 * h), fill: c-ca, stroke: none)
    draw.rect(P(x0, cy + 0.5 * h), P(xx(eu), cy + 1.5 * h), fill: c-eu, stroke: none)
  }

  // 底部图例
  let leg = (("日本", c-jp, 300), ("加拿大", c-ca, 380), ("欧盟", c-eu, 472))
  for (name, col, lx) in leg {
    draw.rect(P(lx, 430), P(lx + 12, 442), fill: col, stroke: none)
    txt(lx + 17, 436, name, size: 9pt, anchor: "west")
  }
})
