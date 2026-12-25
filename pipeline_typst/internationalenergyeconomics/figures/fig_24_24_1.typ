// =====================================================================
// 图 24.1 —— 批发价格（柱，左轴 EUR/MWh）与零售价格（线，右轴 EUR/kWh）
// 原图：fig_24_24_1.png（879×256 px）
// 年份 2012–2019；左轴 25–45 EUR/MWh，右轴 0.25–0.35 EUR/kWh。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 879
#let H0 = 256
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

// 绘图区：x=64..835；左轴 y=12（45）到 y=198（25）；右轴 0.35 对应 y=12，0.25 对应 y=198
#let xl = 64
#let xr = 820
#let ytop = 12
#let ybot = 198
#let yl(v) = ybot - (v - 25) * (ybot - ytop) / 20
#let yr(v) = ybot - (v - 0.25) * (ybot - ytop) / 0.10

#let years = ("2012", "2013", "2014", "2015", "2016", "2017", "2018", "2019")
#let wholesale = (43.0, 38.0, 32.0, 32.0, 29.3, 33.8, 44.5, 38.0)
#let retail = (0.276, 0.300, 0.305, 0.302, 0.304, 0.311, 0.304, 0.313)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 水平网格线
  for k in range(5) {
    let yv = ytop + k * (ybot - ytop) / 4
    draw.line(P(xl, yv), P(xr, yv), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
  }
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(80), thickness: 0.7pt))

  // 左轴刻度 45..25
  for k in range(5) {
    let v = 45 - k * 5
    txt(48, ytop + k * (ybot - ytop) / 4, str(v), size: 8.5pt, anchor: "east")
  }
  // 右轴刻度 0.35..0.25（步长 0.02）
  for k in range(6) {
    let v = 0.35 - k * 0.02
    txt(830, ytop + k * (ybot - ytop) / 5, "0." + str(35 - k * 2), size: 8.5pt, anchor: "west")
  }

  // 柱与年份
  let slot = (xr - xl) / 8
  for (i, v) in wholesale.enumerate() {
    let cx = xl + (i + 0.5) * slot
    draw.rect(P(cx - 28, yl(v)), P(cx + 28, ybot), fill: rgb("#BFBFBF"), stroke: none)
    txt(cx, 222, years.at(i), size: 8.5pt)
  }

  // 零售价格折线（蓝色）
  let pts = ()
  for (i, v) in retail.enumerate() {
    let cx = xl + (i + 0.5) * slot
    pts.push(P(cx, yr(v)))
  }
  draw.line(..pts, stroke: (paint: rgb("#1F6FB2"), thickness: 1.8pt))

  // 轴标题
  vtxt(16, 105, "欧元/兆瓦时", size: 8.5pt)
  vtxt(866, 105, "欧元/千瓦时", size: 8.5pt)

  // 底部图例
  draw.rect(P(290, 238), P(322, 248), fill: rgb("#BFBFBF"), stroke: none)
  txt(330, 243, "批发电价", size: 8.5pt, anchor: "west")
  draw.line(P(470, 243), P(502, 243), stroke: (paint: rgb("#1F6FB2"), thickness: 1.8pt))
  txt(510, 243, "零售电价", size: 8.5pt, anchor: "west")
})
