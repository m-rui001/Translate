// =====================================================================
// 图 33.6 —— 拥有电力可及人口（百万）及可及率（%）2010–2017
// 原图：fig_33_33_6.png（869×320 px）
// 左轴：Population (million) 0–450；右轴：Share of population with
// access to electricity（86–93%）。柱：有电/无电人口；灰线为可及率。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 878
#let H0 = 371
#let u = W / W0
#let P(x, y) = (x * u, -y * u * 1.088)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}
#let vtxt(x, y, s, size: 8pt) = {
  draw.content(P(x, y), rotate(-90deg, reflow: true, text(size: size, fill: luma(30))[#s]), anchor: "center")
}

#let c-blue = rgb("#4472C4")
#let c-orange = rgb("#ED7D31")
#let c-line = rgb("#A6A6A6")

// 绘图区：x=82..785，y=10（450）..278（0）
#let xl = 82
#let xr = 785
#let ytop = 10
#let ybot = 278
#let yy(v) = ybot - v * (ybot - ytop) / 450
// 右轴 86..93
#let yr(v) = ybot - (v - 86) * (ybot - ytop) / 7

#let years = (2010, 2011, 2012, 2013, 2014, 2015, 2016, 2017)
#let access = (300, 307, 319, 341, 338, 350, 369, 375)
#let noaccess = (43, 41, 37, 25, 34, 28, 17, 20)
#let share = (88.0, 88.3, 89.0, 90.6, 89.7, 91.0, 92.0, 92.5)

// 右轴刻度 86..93
#let rlabels = ("86", "87", "88", "89", "90", "91", "92", "93")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与左轴刻度 0..450
  for k in range(10) {
    let v = k * 50
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(xl - 12, yy(v), str(v), size: 9.5pt, anchor: "east")
  }
  // 右轴刻度
  for k in range(8) {
    let v = 86 + k
    txt(xr + 12, yr(v), str(v), size: 9.5pt, anchor: "west")
  }
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: rgb("#BFBFBF"), thickness: 0.7pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: rgb("#BFBFBF"), thickness: 0.7pt))

  vtxt(22, 144, "人口（百万）", size: 9.5pt)

  // 柱
  let slot = (xr - xl) / 8
  let bw = 42
  let line-pts = ()
  for (i, yr0) in years.enumerate() {
    let cx = xl + (i + 0.5) * slot
    let a = access.at(i)
    let n = noaccess.at(i)
    draw.rect(P(cx - bw / 2, yy(a)), P(cx + bw / 2, ybot), fill: c-blue, stroke: none)
    draw.rect(P(cx - bw / 2, yy(a + n)), P(cx + bw / 2, yy(a)), fill: c-orange, stroke: none)
    txt(cx, 298, str(yr0), size: 9.5pt)
    line-pts.push(P(cx, yr(share.at(i))))
  }

  // 可及率折线（灰）
  draw.line(..line-pts, stroke: (paint: c-line, thickness: 2.4pt))
  for p in line-pts {
    draw.circle(p, radius: 4.5 * u * 1cm, fill: c-line, stroke: none)
  }

  // 图例（两行）
  draw.rect(P(128, 308), P(150, 319), fill: c-blue, stroke: none)
  txt(156, 314, "获得电力的人口", size: 8.5pt, anchor: "west")
  draw.rect(P(468, 308), P(490, 319), fill: c-orange, stroke: none)
  txt(496, 314, "未获得电力的人口", size: 8.5pt, anchor: "west")

  draw.line(P(128, 330), P(160, 330), stroke: (paint: c-line, thickness: 2.4pt))
  draw.circle(P(144, 330), radius: 4 * u * 1cm, fill: c-line, stroke: none)
  txt(166, 330, "获得电力人口比例", size: 8.5pt, anchor: "west")
})
