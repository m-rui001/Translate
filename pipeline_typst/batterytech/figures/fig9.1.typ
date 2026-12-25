// =====================================================================
// 图 9.1 —— LIB 的相对重量百分比（CeTZ 手工重绘）
// 原图：figures/fig9.1.png（1384×700 px）
// 7 种正极化学体系的 100% 堆叠柱状图（各组分质量占比）。
// 颜色与分界点均按原图像素量取；坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1384
#let H = 700
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, fill: rgb("#222222"), lang: "en")
#let P(x, y) = (x * u, -y * u)

// 8 种组分的颜色（取自原图，自下而上）
#let c-cathode = rgb("#496fb6")
#let c-graphite = rgb("#ee7e32")
#let c-carbon = rgb("#a5a5a5")
#let c-binder = rgb("#ffc000")
#let c-copper = rgb("#6199cc")
#let c-alu = rgb("#6fb145")
#let c-electrolyte = rgb("#30497f")
#let c-plastic = rgb("#9e480e")
// 自上而下的颜色顺序
#let top-colors = (c-plastic, c-electrolyte, c-alu, c-copper, c-binder, c-carbon, c-graphite, c-cathode)

// 坐标轴：0% 在 y=435，100% 在 y=18
#let y0 = 435
#let y1 = 18
#let y-of(pct) = y0 - (y0 - y1) * pct / 100

// 各化学体系：名称、柱左边界 x、8 条分层边界 y（自上而下）
#let series = (
  ([NMC(111)], 202, (18, 26, 87, 121, 188, 200, 209, 291, 435)),
  ([NMC(622)], 378, (18, 26, 88, 123, 191, 203, 211, 300, 435)),
  ([NMC(811)], 554, (18, 26, 98, 131, 197, 212, 220, 306, 435)),
  ([LCO], 730, (18, 26, 86, 120, 188, 200, 210, 288, 435)),
  ([NCA], 906, (18, 27, 89, 125, 195, 207, 216, 308, 435)),
  ([LMO], 1082, (18, 26, 86, 119, 181, 195, 206, 265, 435)),
  ([LFP], 1259, (18, 25, 119, 150, 208, 220, 229, 299, 435)),
)
#let bar-w = 70.5

// 图例项：颜色、文字
#let legend = (
  (c-cathode, [正极材料]), (c-graphite, [石墨]), (c-carbon, [炭黑]), (c-binder, [粘结剂：PVDF]),
  (c-copper, [铜]), (c-alu, [铝]), (c-electrolyte, [电解液]), (c-plastic, [塑料]),
)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平网格线与纵轴百分比标签
  for k in range(11) {
    let pct = k * 10
    let y = y-of(pct)
    draw.line(P(150, y), P(1365, y), stroke: 0.9pt + rgb("#e2e4e3"))
    draw.content(P(142, y), text(size: 10pt)[#pct%], anchor: "east")
  }

  // 堆叠柱
  for s in series {
    let (name, x, b) = s
    for i in range(8) {
      draw.rect(P(x, b.at(i)), P(x + bar-w, b.at(i + 1)), fill: top-colors.at(i), stroke: none)
    }
    draw.content(P(x + bar-w / 2, 478), text(size: 11pt, name), anchor: "center")
  }

  // 坐标轴标题
  draw.content(P(20, 225), text(size: 12pt, weight: "bold", rotate(-90deg, reflow: true)[组分质量占比（%）]), anchor: "center")
  draw.content(P(742, 530), text(size: 13pt)[正极化学体系], anchor: "center")

  // 图例：两行四列
  let xs = (160, 460, 730, 990)
  let ys = (598, 648)
  for i in range(8) {
    let row = calc.quo(i, 4)
    let col = calc.rem(i, 4)
    let x = xs.at(col)
    let y = ys.at(row)
    let (color, label) = legend.at(i)
    draw.rect(P(x, y), P(x + 22, y + 22), fill: color, stroke: none)
    draw.content(P(x + 28, y + 11), text(size: 10pt, label), anchor: "west")
  }
})
