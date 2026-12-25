// =====================================================================
// 图 28.5 —— 全球电力投资（1994–2013，US$ 百万）
// 原图：fig_28_28_5.png（880×533 px）
// 5 条折线：Sum of IPP investments、Sum of China flows (private & public)、
// Arab (private & public)、ODA (OECD)、DFIs (multilateral)。
// 数据为按原图曲线逐点读取的近似值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 880
#let H0 = 533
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

// 配色
#let c-ipp = rgb("#8FAADC")
#let c-cn = rgb("#C55A11")
#let c-ar = rgb("#A6A6A6")
#let c-oda = rgb("#FFD966")
#let c-dfi = rgb("#2F5597")

// 绘图区：x=95..865，y=18（2000）..455（0）
#let xl = 95
#let xr = 865
#let ytop = 18
#let ybot = 455
#let yy(v) = ybot - v * (ybot - ytop) / 2000
// 年份 1994..2013
#let xyear(i) = xl + i * (xr - xl) / 19

#let s-ipp = (80, 85, 90, 175, 160, 260, 255, 350, 345, 330, 245, 295, 235, 330, 535, 665, 695, 735, 600, 700)
#let s-cn = (10, 5, 5, 10, 15, 5, 10, 55, 195, 195, 190, 240, 200, 55, 55, 390, 850, 1080, 1400, 1850)
#let s-ar = (0, 0, 0, 10, 15, 10, 10, 10, 0, 0, 0, 125, 110, 40, 50, 140, 95, 70, 65, 70)
#let s-oda = (40, 25, 10, 20, 10, 10, 15, 5, 0, 0, 30, 70, 75, 90, 45, 40, 20, 15, 10, 35)
#let s-dfi = (80, 80, 75, 95, 90, 95, 80, 75, 20, 0, 10, 120, 125, 115, 90, 75, 60, 50, 45, 35)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度 0..2000
  for k in range(11) {
    let v = k * 200
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(82, yy(v), str(v), size: 9pt, anchor: "east")
  }
  draw.line(P(xl, ytop - 8), P(xl, ybot), stroke: (paint: luma(80), thickness: 0.8pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(80), thickness: 0.8pt))

  // 轴标题
  vtxt(22, 240, "投资额（百万美元）", size: 9.5pt)
  txt(480, 512, "年份", size: 9.5pt)

  // 折线
  let plot(series, col) = {
    let pts = ()
    for (i, v) in series.enumerate() {
      pts.push(P(xyear(i), yy(v)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 1.2pt))
  }
  plot(s-oda, c-oda)
  plot(s-dfi, c-dfi)
  plot(s-ar, c-ar)
  plot(s-cn, c-cn)
  plot(s-ipp, c-ipp)

  // x 轴年份（旋转 45°）
  for i in range(20) {
    let x = xyear(i)
    draw.content(P(x, 468), rotate(-45deg, reflow: true, text(size: 8pt)[#str(1994 + i)]), anchor: "north-east")
  }

  // 左上角图例
  let leg = (
    ("IPP投资合计", c-ipp), ("中国资金合计（私人及公共）", c-cn),
    ("阿拉伯国家（私人及公共）", c-ar), ("官方发展援助（OECD）", c-oda),
    ("开发性金融机构（多边）", c-dfi),
  )
  for (i, (name, col)) in leg.enumerate() {
    let ly = 26 + i * 19
    draw.line(P(116, ly), P(140, ly), stroke: (paint: col, thickness: 1.4pt))
    txt(146, ly, name, size: 8pt, anchor: "west")
  }
})
