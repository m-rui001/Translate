// =====================================================================
// 图 26.17 —— 欧盟与法国能源强度/人均指标对比（1990–2017）
// 原图：fig_26_26_17.png（647×351 px）
// 分组柱：EU（蓝）与 France（橙），年份 1990、2000、2010、2017。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 647
#let H0 = 351
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-eu = rgb("#4472C4")
#let c-fr = rgb("#ED7D31")

// 绘图区：x=52..640，y=14（1.6）..280（0）
#let xl = 52
#let xr = 640
#let ytop = 14
#let ybot = 280
#let yy(v) = ybot - v * (ybot - ytop) / 1.6

#let years = ("1990", "2000", "2010", "2017")
#let eu = (1.20, 1.16, 0.96, 0.90)
#let fr = (1.46, 1.36, 1.05, 0.97)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  for k in range(9) {
    let v = k * 0.2
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(40, yy(v), if k == 0 { "0" } else { str(calc.round(v * 10) / 10) }, size: 8.5pt, anchor: "east")
  }
  draw.rect(P(xl, ytop), P(xr, ybot), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))

  let slot = (xr - xl) / 4
  let bw = 26
  for (i, yr) in years.enumerate() {
    let gx = xl + (i + 0.5) * slot
    draw.rect(P(gx - bw - 2, yy(eu.at(i))), P(gx - 2, ybot), fill: c-eu, stroke: none)
    draw.rect(P(gx + 2, yy(fr.at(i))), P(gx + bw + 2, ybot), fill: c-fr, stroke: none)
    txt(gx, 303, yr, size: 8.5pt)
  }

  // 底部图例
  draw.rect(P(251, 330), P(264, 342), fill: c-eu, stroke: none)
  txt(269, 336, "欧盟", size: 8.5pt, anchor: "west")
  draw.rect(P(311, 330), P(324, 342), fill: c-fr, stroke: none)
  txt(329, 336, "法国", size: 8.5pt, anchor: "west")
})
