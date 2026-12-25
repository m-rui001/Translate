// =====================================================================
// 图 29.6 —— 终端电力消费（Mtoe）及各部门构成与电力占比（1973–2017）
// 原图：fig_29_29_6.png（878×570 px）
// 左轴：Mtoe（0–1000）；右轴：%（0–25%）；
// 面积：Industry（灰）、Residential & Commercial（蓝）、Transport（黄）；
// 红线：TFC of electricity；蓝线：Share of electricity in TFC (rhs)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 878
#let H0 = 570
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}
#let vtxt(x, y, s, size: 8.5pt) = {
  draw.content(P(x, y), rotate(-90deg, reflow: true, text(size: size, fill: luma(30))[#s]), anchor: "center")
}

#let c-ind = rgb("#BFBFBF")
#let c-res = rgb("#4472C4")
#let c-tra = rgb("#F5C518")
#let c-tfc = rgb("#D62728")
#let c-share = rgb("#5B9BD5")

// 绘图区：x=95..885，y=28（1000）..438（0）
#let xl = 95
#let xr = 830
#let ytop = 28
#let ybot = 438
#let yy(v) = ybot - v * (ybot - ytop) / 1000
// 右侧百分比：0..25%
#let yyp(v) = ybot - v * (ybot - ytop) / 25

// 年份锚点与数据（1973..2017，13 个节点）
#let yrs = (1973, 1977, 1981, 1985, 1989, 1993, 1997, 2001, 2005, 2009, 2013, 2017)
#let xof(yr) = xl + (yr - 1973) * (xr - xl) / (2017 - 1973)

#let ind = (160, 185, 200, 210, 235, 250, 265, 280, 275, 260, 260, 265)
#let total = (320, 380, 430, 495, 565, 630, 700, 760, 795, 815, 810, 825)
#let share = (11.6, 13.4, 15.2, 17.2, 18.7, 19.3, 20.6, 21.3, 22.1, 22.5, 22.2, 22.4)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与左轴刻度（0–1000，步长 100）
  for k in range(11) {
    let v = k * 100
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(80, yy(v), str(v), size: 9.5pt, anchor: "east")
  }
  // 右轴刻度（0–25%，步长 5%）
  for k in range(6) {
    let v = k * 5
    txt(844, yyp(v), str(v) + "%", size: 8.6pt, anchor: "west")
  }
  // 轴标题
  vtxt(24, 230, "百万吨油当量", size: 10pt)

  // 面积：Industry（基准 0 到 ind）
  let poly-area(bottom, top, fill) = {
    let pts = ()
    for (i, yr) in yrs.enumerate() { pts.push(P(xof(yr), yy(bottom.at(i)))) }
    for (i, yr) in yrs.enumerate().rev() { pts.push(P(xof(yr), yy(top.at(i)))) }
    draw.line(..pts, close: true, fill: fill, stroke: none)
  }
  poly-area(ind.map(v => 0 * v), ind, c-ind)

  // Residential & Commercial：从 ind 到 total
  let res-poly = ()
  for (i, yr) in yrs.enumerate() { res-poly.push(P(xof(yr), yy(ind.at(i)))) }
  for (i, yr) in yrs.enumerate().rev() { res-poly.push(P(xof(yr), yy(total.at(i)))) }
  draw.line(..res-poly, close: true, fill: c-res, stroke: none)

  // Transport：total 上方约 3 Mtoe 的黄色薄带
  let tra-poly = ()
  for (i, yr) in yrs.enumerate() { tra-poly.push(P(xof(yr), yy(total.at(i)))) }
  for (i, yr) in yrs.enumerate().rev() { tra-poly.push(P(xof(yr), yy(total.at(i) + 3))) }
  draw.line(..tra-poly, close: true, fill: c-tra, stroke: none)

  // TFC of electricity 红线（沿 total 上沿，略微上移）
  let tfc-pts = ()
  for (i, yr) in yrs.enumerate() { tfc-pts.push(P(xof(yr), yy(total.at(i) + 2))) }
  draw.line(..tfc-pts, stroke: (paint: c-tfc, thickness: 2.2pt))

  // 电力占比蓝线（右轴，放在面积上方，按原图位置）
  let sh-pts = ()
  for (i, yr) in yrs.enumerate() { sh-pts.push(P(xof(yr), yyp(share.at(i)))) }
  draw.line(..sh-pts, stroke: (paint: c-share, thickness: 2.2pt))

  // x 轴年份（原图标 1973..2014）
  let xlabs = (1973, 1977, 1981, 1985, 1989, 1993, 1997, 2001, 2005, 2009, 2014)
  for yr in xlabs {
    txt(xof(yr), 460, str(yr), size: 9.5pt)
  }

  // 底部图例（两行）
  draw.rect(P(20, 512), P(70, 524), fill: c-ind, stroke: none)
  txt(78, 518, "工业", size: 9.5pt, anchor: "west")
  draw.rect(P(280, 512), P(330, 524), fill: c-res, stroke: none)
  txt(338, 518, "住宅与商业", size: 9.5pt, anchor: "west")
  draw.rect(P(590, 512), P(640, 524), fill: c-tra, stroke: none)
  txt(648, 518, "交通", size: 9.5pt, anchor: "west")

  draw.line(P(20, 548), P(70, 548), stroke: (paint: c-tfc, thickness: 2.2pt))
  txt(78, 548, "电力终端消费", size: 9.5pt, anchor: "west")
  draw.line(P(280, 548), P(330, 548), stroke: (paint: c-share, thickness: 2.2pt))
  txt(338, 548, "电力占终端消费比重（右轴）", size: 9.5pt, anchor: "west")
})
