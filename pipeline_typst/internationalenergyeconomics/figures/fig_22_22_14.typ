// =====================================================================
// 图 22.14 —— 交易量（Volume in TWh）年度柱状图（2009–2018）
// 原图：fig_22_22_14.png（882×468 px）
// 说明：9 根柱，横轴只标 2011/2013/2015/2017，首尾对应 2010 与 2018；
//       柱高按原图像素量取（单位 TWh）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 882
#let H0 = 468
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

// 绘图区：y=38 对应 45 TWh，y=418 对应 0
#let ytop = 38
#let ymid = 418
#let ymax = 45
#let yy(v) = ymid - v * (ymid - ytop) / ymax

// 9 根柱的数值（TWh）：2010–2018
#let vals = (4.0, 16.1, 16.0, 19.5, 26.0, 32.8, 34.3, 39.4, 43.5)
#let years = ("2010", "2011", "2012", "2013", "2014", "2015", "2016", "2017", "2018")

// 绘图区 x=62..872，9 个槽位
#let xl = 62
#let xr = 872
#let slot = (xr - xl) / 9
#let bw = 62

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度（0,10,20,30,40）
  for k in range(5) {
    let v = k * 10
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#E0E0E0"), thickness: 0.5pt))
    txt(48, yy(v), str(v), size: 9pt, anchor: "east")
  }
  // 左边框
  draw.line(P(xl, ytop), P(xl, ymid), stroke: (paint: rgb("#BFBFBF"), thickness: 0.7pt))
  draw.line(P(xl, ymid), P(xr, ymid), stroke: (paint: rgb("#BFBFBF"), thickness: 0.7pt))

  // 柱
  for (i, v) in vals.enumerate() {
    let cx = xl + (i + 0.5) * slot
    draw.rect(P(cx - bw / 2, yy(v)), P(cx + bw / 2, ymid), fill: rgb("#3F3E3C"), stroke: none)
    // 仅标注奇数年份（与原图一致：2011、2013、2015、2017）
    if i == 1 or i == 3 or i == 5 or i == 7 {
      txt(cx, 441, years.at(i), size: 9pt)
    }
  }

  // 轴标题
  vtxt(18, 230, "发电量（太瓦时）", size: 9pt)
  txt(465, 461, "年份", size: 9pt)
})
