// =====================================================================
// 图 29.4 —— 全球终端能源消费结构（1990/2000/2018，%）
// 原图：fig_29_29_4.png（879×515 px）
// 100% 堆叠柱（自下而上）：Coal、Oil、Gas、Electricity、Other、
// Renewable fuels（heat/fuel）。柱内为原图百分比标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 879
#let H0 = 515
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

#let txt(x, y, s, size: 10pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-coal = rgb("#3B3B3B")
#let c-oil = rgb("#D6455A")
#let c-gas = rgb("#2E2F6E")
#let c-elec = rgb("#1E8E5A")
#let c-other = rgb("#4472C4")
#let c-ren = rgb("#F5C518")
#let cols = (c-coal, c-oil, c-gas, c-elec, c-other, c-ren)

// 绘图区：y=12（100%）..410（0%）
#let ytop = 12
#let ybot = 410
#let yy(v) = ybot - v * (ybot - ytop) / 100

// 三根柱的数值（自下而上：Coal, Oil, Gas, Electricity, Other, Renewables）
#let data = (
  (1990, (16.3, 31.1, 26.6, 17.7, 6.7, 1.6)),
  (2000, (1.9, 30.1, 38.1, 18.2, 5.1, 6.6)),
  (2018, (0.9, 18.3, 38.7, 20.3, 7.8, 14.0)),
)
#let centers = (152, 440, 721)
#let bw = 138

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 底部基线
  draw.line(P(8, ybot), P(870, ybot), stroke: (paint: rgb("#D0D0D0"), thickness: 0.8pt))

  for (i, (yr, vals)) in data.enumerate() {
    let cx = centers.at(i)
    let acc = 0
    for (j, v) in vals.enumerate() {
      let y0 = yy(acc)
      let y1 = yy(acc + v)
      draw.rect(P(cx - bw / 2, y0), P(cx + bw / 2, y1), fill: cols.at(j), stroke: (paint: white, thickness: 1pt))
      if v >= 5 {
        txt(cx, (y0 + y1) / 2, if yr == 2018 and j == 5 { "14.0%" } else { str(v) + "%" }, size: 13pt, fill: white)
      }
      acc += v
    }
    txt(cx, 445, str(yr), size: 14pt)
  }

  // 小份额引线标注
  // 1990 Renewables 1.6%
  txt(310, 20, "1.6%", size: 12pt)
  draw.line(P(240, 20), P(260, 24), P(228, 15), stroke: (paint: luma(120), thickness: 0.8pt))
  // 2000 Coal 1.9%
  txt(540, 392, "1.9%", size: 12pt)
  draw.line(P(515, 392), P(500, 385), P(492, 404), stroke: (paint: luma(120), thickness: 0.8pt))
  // 2018 Coal 0.9%
  txt(842, 392, "0.9%", size: 12pt)
  draw.line(P(800, 392), P(786, 386), P(784, 405), stroke: (paint: luma(120), thickness: 0.8pt))

  // 底部图例
  let leg = (
    ("煤炭", c-coal, 55), ("石油", c-oil, 130), ("天然气", c-gas, 195),
    ("电力", c-elec, 270), ("其他", c-other, 420), ("可再生能源（热/燃料）", c-ren, 520),
  )
  for (name, col, lx) in leg {
    draw.rect(P(lx, 489), P(lx + 12, 499), fill: col, stroke: none)
    txt(lx + 17, 494, name, size: 9pt, anchor: "west")
  }
})
