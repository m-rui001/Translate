// =====================================================================
// 图 33.3 —— 各地区清洁炊事/能源可及率（%，2016 或最近年份）
// 原图：fig_33_33_3.png（882×352 px）
// 柱状图：Sub-Saharan Africa、South Asia、Latin America & Caribbean、
// Europe & Central Asia、North America、East Asia & Pacific、Arab Region。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 882
#let H0 = 352
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-blue = rgb("#4472C4")
#let c-red = rgb("#C00000")

// 绘图区：x=58..862，y=8（100）..308（0）
#let xl = 58
#let xr = 862
#let ytop = 8
#let ybot = 308
#let yy(v) = ybot - v * (ybot - ytop) / 100

#let data = (
  ("撒哈拉以南
非洲", 39.5),
  ("南亚", 70.5),
  ("拉丁美洲与
加勒比", 73.5),
  ("欧洲与
中亚", 78.0),
  ("北美", 82.0),
  ("东亚与
太平洋", 86.5),
  ("阿拉伯
地区", 97.0),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  for k in range(11) {
    let v = k * 10
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(xl - 10, yy(v), str(v), size: 9.5pt, anchor: "east")
  }
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: rgb("#BFBFBF"), thickness: 0.7pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: rgb("#BFBFBF"), thickness: 0.7pt))

  let slot = (xr - xl) / 7
  let bw = 62
  for (i, (name, v)) in data.enumerate() {
    let cx = xl + (i + 0.5) * slot
    let col = if i == 6 { c-red } else { c-blue }
    draw.rect(P(cx - bw / 2, yy(v)), P(cx + bw / 2, ybot), fill: col, stroke: none)
    let lines = name.split("\n")
    for (li, line) in lines.enumerate() {
      txt(cx, 326 + li * 15, line, size: 8.4pt)
    }
  }
})
