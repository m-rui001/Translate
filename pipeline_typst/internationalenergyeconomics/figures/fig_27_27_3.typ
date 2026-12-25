// =====================================================================
// 图 27.3 —— 化石燃料与电力补贴（2009–2016）及 IEA 原油进口均价
// 原图：fig_27_27_3.png（880×376 px）
// 左轴：十亿美元（2016 年价）；右轴：美元/桶（2016 年价）；
// 堆叠柱（自下而上）：Oil、Gas、Coal、Electricity；
// 黄色点线为 IEA average crude-oil import price（右轴）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 880
#let H0 = 376
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}
#let vtxt(x, y, s, size: 8pt) = {
  draw.content(P(x, y), rotate(-90deg, reflow: true, text(size: size, fill: luma(30))[#s]), anchor: "center")
}

#let c-oil = rgb("#D7191C")
#let c-gas = rgb("#9E8FB2")
#let c-coal = rgb("#7B3F00")
#let c-elec = rgb("#7EC8E3")
#let c-price = rgb("#FFC000")

// 绘图区：x=75..648，y=14（600）..318（0）；右轴 0..120
#let xl = 75
#let xr = 648
#let ytop = 14
#let ybot = 318
#let yy(v) = ybot - v * (ybot - ytop) / 600
#let yr(v) = ybot - v * (ybot - ytop) / 120

#let years = ("2009", "2010", "2011", "2012", "2013", "2014", "2015", "2016")
#let oil = (148, 187, 243, 258, 263, 243, 141, 100)
#let gas = (95, 105, 103, 108, 105, 97, 69, 62)
#let coal = (5, 5, 4, 4, 4, 4, 3, 2)
#let elec = (122, 133, 130, 138, 128, 112, 92, 102)
#let price = (68, 86, 118, 117, 113, 105, 54, 43)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 左轴网格与刻度（0–600，步长 100）
  for k in range(7) {
    let v = k * 100
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt, dash: "dotted"))
    txt(62, yy(v), str(v), size: 8pt, anchor: "east")
  }
  // 右轴刻度（0–120，步长 20）
  for k in range(7) {
    let v = k * 20
    txt(662, yr(v), str(v), size: 8pt, anchor: "west")
  }
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(80), thickness: 0.7pt))
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: luma(80), thickness: 0.7pt))

  // 轴标题
  vtxt(18, 165, "十亿美元（2016年）", size: 8.5pt)
  vtxt(696, 165, "美元/桶（2016年）", size: 8.5pt)

  // 堆叠柱
  let slot = (xr - xl) / 8
  let bw = 34
  let price-pts = ()
  for (i, yr-l) in years.enumerate() {
    let cx = xl + (i + 0.5) * slot
    let vals = (oil.at(i), gas.at(i), coal.at(i), elec.at(i))
    let cols = (c-oil, c-gas, c-coal, c-elec)
    let acc = 0
    for (j, v) in vals.enumerate() {
      let y0 = yy(acc)
      let y1 = yy(acc + v)
      draw.rect(P(cx - bw / 2, y0), P(cx + bw / 2, y1), fill: cols.at(j), stroke: (paint: white, thickness: 0.3pt))
      acc += v
    }
    txt(cx, 342, yr-l, size: 8.5pt)
    price-pts.push(P(cx, yr(price.at(i))))
  }

  // 原油价格点线（黄色，圆点标记）
  draw.line(..price-pts, stroke: (paint: c-price, thickness: 1.6pt, dash: "dotted"))
  for p in price-pts {
    draw.circle(p, radius: 3.6 * u * 1cm, fill: c-price, stroke: (paint: luma(120), thickness: 0.5pt))
  }

  // 右侧图例
  let ly = 38
  let leg = (("电力", c-elec), ("煤炭", c-coal), ("天然气", c-gas), ("石油", c-oil))
  for (name, col) in leg {
    draw.rect(P(752, ly - 9), P(790, ly + 9), fill: col, stroke: none)
    txt(798, ly, name, size: 8.5pt, anchor: "west")
    ly += 43
  }
  // 价格图例（点线）
  draw.line(P(746, ly + 96), P(781, ly + 96), stroke: (paint: c-price, thickness: 1.6pt, dash: "dotted"))
  for k in range(3) {
    draw.circle(P(754 + k * 10, ly + 96), radius: 2.6 * u * 1cm, fill: c-price, stroke: none)
  }
  txt(874, ly + 88, "IEA平均", size: 8.5pt, anchor: "east")
  txt(874, ly + 105, "原油", size: 8.5pt, anchor: "east")
  txt(874, ly + 122, "进口价格", size: 8.5pt, anchor: "east")
  txt(874, ly + 139, "（右轴）", size: 8.5pt, anchor: "east")
})
