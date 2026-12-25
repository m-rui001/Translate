// =====================================================================
// 图 27.5 —— 税前与税后能源补贴占全球 GDP 比例（2013/2015/2017）
// 原图：fig_27_27_5.png（879×429 px）
// 左：Pre-tax（左轴 0–0.8%）；右：Post-tax（右轴 0–7%）；
// 堆叠类别（自下而上）：Coal、Petroleum、Natural gas、Electricity。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 879
#let H0 = 429
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}
#let vtxt(x, y, s, size: 8.5pt) = {
  draw.content(P(x, y), rotate(-90deg, reflow: true, text(size: size, fill: luma(30))[#s]), anchor: "center")
}

#let c-coal = rgb("#000000")
#let c-pet = rgb("#ED5A1C")
#let c-gas = rgb("#F2DC4B")
#let c-elec = rgb("#C5D9B5")
#let cols = (c-coal, c-pet, c-gas, c-elec)

#let ytop = 22
#let ybot = 350

// 税前与税后两组数据（自下而上）
#let pre = (
  ("2013", (0.012, 0.34, 0.15, 0.19)),
  ("2015", (0.012, 0.13, 0.12, 0.17)),
  ("2017", (0.010, 0.12, 0.085, 0.165)),
)
#let post = (
  ("2013", (3.10, 2.65, 0.55, 0.32)),
  ("2015", (3.10, 3.10, 0.55, 0.32)),
  ("2017", (3.15, 3.25, 0.50, 0.35)),
)

// 左面板绘图区：x=70..425；右面板：x=505..810
#let Lx0 = 70
#let Lx1 = 425
#let Rx0 = 505
#let Rx1 = 810
#let Lyy(v) = ybot - v * (ybot - ytop) / 0.8
#let Ryy(v) = ybot - v * (ybot - ytop) / 7

#let panel(x0, x1, data, yfn, vmax, maxv, left-axis: true) = {
  // 网格与纵轴刻度
  for k in range(5) {
    let v = if left-axis { k * 0.2 } else { k * 1.0 }
    let yv = ybot - k * (ybot - ytop) / 4
    draw.line(P(x0, yv), P(x1, yv), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    let lab = if left-axis { if k == 0 { "0" } else { str(calc.round(v * 10) / 10) } } else { str(k * 2) }
    if left-axis {
      txt(x0 - 8, yv, lab, size: 9pt, anchor: "east")
    } else {
      txt(x1 + 10, yv, lab, size: 9pt, anchor: "west")
    }
  }
  draw.line(P(x0, ytop), P(x0, ybot), stroke: (paint: luma(80), thickness: 0.8pt))
  draw.line(P(x0, ybot), P(x1, ybot), stroke: (paint: luma(80), thickness: 0.8pt))

  let slot = (x1 - x0) / 3
  let bw = 76
  for (i, (yr, vals)) in data.enumerate() {
    let cx = x0 + (i + 0.5) * slot
    let acc = 0
    for (j, v) in vals.enumerate() {
      let y0 = yfn(acc)
      let y1 = yfn(acc + v)
      draw.rect(P(cx - bw / 2, y0), P(cx + bw / 2, y1), fill: cols.at(j), stroke: (paint: black, thickness: 0.6pt))
      acc += v
    }
    txt(cx, 373, yr, size: 9pt)
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 左右两面板
  panel(Lx0, Lx1, pre, Lyy, 0.8, 0.8, left-axis: true)
  panel(Rx0, Rx1, post, Ryy, 7, 7, left-axis: false)

  // 轴标题
  vtxt(20, 186, "占全球GDP比例", size: 9pt)
  vtxt(852, 186, "占全球GDP比例", size: 9pt)

  // 面板标题
  txt((Lx0 + Lx1) / 2, 398, "税前", size: 10pt)
  txt((Rx0 + Rx1) / 2, 398, "税后", size: 10pt)

  // 底部图例
  let leg = (("煤炭", c-coal, 130), ("石油", c-pet, 225), ("天然气", c-gas, 400), ("电力", c-elec, 570))
  for (name, col, lx) in leg {
    draw.rect(P(lx, 414), P(lx + 16, 426), fill: col, stroke: (paint: black, thickness: 0.6pt))
    txt(lx + 22, 420, name, size: 9pt, anchor: "west")
  }
})
