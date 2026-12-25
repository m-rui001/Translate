// =====================================================================
// 图 29.2 —— 炊事燃料结构变化（1990/2000/2018，%）
// 原图：fig_29_29_2.png（883×471 px）
// 三根 100% 堆叠柱：Oil（红）、Renewable fuels（黄）、Electricity（绿）。
// 柱内标注 Oil 份额；柱顶标注可再生燃料与电力份额。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 883
#let H0 = 471
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-oil = rgb("#D6455A")
#let c-ren = rgb("#F5C518")
#let c-elec = rgb("#2E8B57")

// 绘图区：y=15（100%）..385（0%）；柱底在 y=385
#let ytop = 15
#let ybot = 385
#let yy(v) = ybot - v * (ybot - ytop) / 100

#let data = (
  (1990, 97.9, 0.0, 2.1),
  (2000, 97.4, 0.4, 2.2),
  (2018, 94.0, 4.2, 1.6),
)
#let centers = (155, 430, 730)
#let bw = 130

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  for (i, (yr, oil, ren, elec)) in data.enumerate() {
    let cx = centers.at(i)
    let acc = 0
    // Oil
    draw.rect(P(cx - bw / 2, yy(oil)), P(cx + bw / 2, ybot), fill: c-oil, stroke: none)
    txt(cx, (yy(oil) + ybot) / 2, if i == 2 { "94.0%" } else { str(oil) + "%" }, size: 12pt, fill: white)
    acc += oil
    // Renewable fuels
    if ren > 0 {
      draw.rect(P(cx - bw / 2, yy(acc + ren)), P(cx + bw / 2, yy(acc)), fill: c-ren, stroke: none)
    }
    acc += ren
    // Electricity
    draw.rect(P(cx - bw / 2, yy(acc + elec)), P(cx + bw / 2, yy(acc)), fill: c-elec, stroke: none)
    txt(cx, 410, str(yr), size: 12pt)

    // 柱顶标注
    if i == 0 {
      txt(40, 22, "2.1%", size: 11pt)
      draw.line(P(75, 26), P(96, 24), P(cx - bw / 2, yy(100)), stroke: (paint: luma(120), thickness: 0.7pt))
    } else if i == 1 {
      txt(330, 22, "2.1%", size: 11pt)
      draw.line(P(365, 26), P(385, 24), P(cx - bw / 2, yy(100)), stroke: (paint: luma(120), thickness: 0.7pt))
      txt(542, 42, "0.4%", size: 10pt, fill: luma(60))
      draw.line(P(524, 42), P(506, 42), P(cx + bw / 2, yy(98.4)), stroke: (paint: luma(120), thickness: 0.7pt))
    } else {
      txt(645, 22, "1.6%", size: 11pt)
      draw.line(P(680, 26), P(695, 24), P(cx - bw / 2, yy(100)), stroke: (paint: luma(120), thickness: 0.7pt))
      txt(838, 55, "4.2%", size: 10pt, fill: luma(60))
      draw.line(P(820, 55), P(808, 55), P(cx + bw / 2, yy(95.8)), stroke: (paint: luma(120), thickness: 0.7pt))
    }
  }

  // 基线与图例
  draw.line(P(60, ybot), P(855, ybot), stroke: (paint: rgb("#D9D9D9"), thickness: 1pt))
  let leg = (("石油", c-oil, 250), ("可再生燃料", c-ren, 320), ("电力", c-elec, 545))
  for (name, col, lx) in leg {
    draw.rect(P(lx, 445), P(lx + 14, 457), fill: col, stroke: none)
    txt(lx + 20, 451, name, size: 12pt, anchor: "west")
  }
})
