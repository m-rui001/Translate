// =====================================================================
// 图 27.6 —— 各类化石能源/电力补贴构成（US$ 亿元/十亿美元，名义值）
// 原图：fig_27_27_6.png（880×584 px）
// 堆叠柱：All Products、Coal、Petrol、Natural Gas、Electricity；
// 构成（自下而上）：Pre-tax Subsidies、Global Warming、Local Air Pollution、
//                   Other Local Factors、Forgone consumption tax revenue。
// 数值按原图柱高逐段量取（US$ Billions, nominal）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 880
#let H0 = 584
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}
#let vtxt(x, y, s, size: 9pt) = {
  draw.content(P(x, y), rotate(-90deg, reflow: true, text(size: size, fill: luma(30))[#s]), anchor: "center")
}

#let c-pre = rgb("#B52B27")
#let c-gw = rgb("#4C7A34")
#let c-local = rgb("#8FB569")
#let c-other = rgb("#DCE8D5")
#let c-forg = rgb("#D0D0D0")
#let cols = (c-pre, c-gw, c-local, c-other, c-forg)

// 绘图区：x=95..850，y=18（5000）..438（0）
#let xl = 95
#let xr = 850
#let ytop = 18
#let ybot = 438
#let yy(v) = ybot - v * (ybot - ytop) / 5000

#let data = (
  ("全部产品", (330, 1120, 2230, 680, 340)),
  ("煤炭", (70, 560, 1440, 8, 12)),
  ("汽油", (140, 195, 700, 530, 355)),
  ("天然气", (90, 400, 15, 0, 10)),
  ("电力", (10, 125, 20, 5, 15)),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度 0..5000
  for k in range(11) {
    let v = k * 500
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    let lab = str(v)
    txt(82, yy(v), lab, size: 9.5pt, anchor: "east")
  }
  draw.line(P(xl, ytop - 8), P(xl, ybot), stroke: (paint: luma(80), thickness: 0.8pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(80), thickness: 0.8pt))

  // 纵轴标题
  vtxt(22, 228, "十亿美元（名义值）", size: 9.5pt)

  // 堆叠柱
  let slot = (xr - xl) / 5
  let bw = 78
  for (i, (name, vals)) in data.enumerate() {
    let cx = xl + (i + 0.5) * slot
    let acc = 0
    for (j, v) in vals.enumerate() {
      if v > 0 {
        let y0 = yy(acc)
        let y1 = yy(acc + v)
        draw.rect(P(cx - bw / 2, y0), P(cx + bw / 2, y1), fill: cols.at(j), stroke: (paint: black, thickness: 0.5pt))
      }
      acc += v
    }
    txt(cx, 463, name, size: 9.5pt)
  }

  // 底部图例（两行）
  let leg = (
    ("税前补贴", c-pre, 88, 502),
    ("全球变暖", c-gw, 385, 502),
    ("局部空气污染", c-local, 678, 502),
    ("其他局部因素", c-other, 88, 530),
    ("放弃的消费税收入", c-forg, 385, 530),
  )
  for (name, col, lx, ly) in leg {
    draw.rect(P(lx, ly - 7), P(lx + 14, ly + 7), fill: col, stroke: (paint: luma(80), thickness: 0.5pt))
    txt(lx + 20, ly, name, size: 9pt, anchor: "west")
  }
})
