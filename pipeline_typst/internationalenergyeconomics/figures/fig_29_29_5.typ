// =====================================================================
// 图 29.5 —— 煤电与气电在其电力结构中的比重（2008–2018，%）
// 原图：fig_29_29_5.png（883×442 px）
// 两条折线带数据点：Coal（黑）与 Gas（橙），各点标注百分比。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 883
#let H0 = 442
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-coal = rgb("#262626")
#let c-gas = rgb("#E07B39")

// 绘图区：x=65..830，y 映射 0%→370，50%→55
#let xl = 65
#let xr = 830
#let y0 = 370
#let y50 = 55
#let yy(v) = y0 - v * (y0 - y50) / 50
#let xof(i) = xl + i * (xr - xl) / 10

#let coal = (48, 44, 45, 42, 37, 39, 39, 33, 33, 32, 28)
#let gas = (21, 23, 24, 25, 30, 28, 28, 34, 30, 30, 35)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 底部基线
  draw.line(P(10, y0), P(870, y0), stroke: (paint: rgb("#D0D0D0"), thickness: 0.8pt))

  // 折线与数据点
  let draw-series(series, col, above: true) = {
    let pts = ()
    for (i, v) in series.enumerate() {
      pts.push(P(xof(i), yy(v)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 2.4pt))
    for (i, v) in series.enumerate() {
      let x = xof(i)
      let y = yy(v)
      draw.circle(P(x, y), radius: 5.5 * u * 1cm, fill: col, stroke: none)
      // 标签：Coal 在上方，Gas 在下方（2015 处 Gas 标签避让）
      let dy = if above { -16 } else { 22 }
      if not above and i == 10 { dy = -18 }
      txt(x, y + dy, str(v) + "%", size: 11pt)
    }
  }
  draw-series(coal, c-coal, above: true)
  draw-series(gas, c-gas, above: false)

  // 年份
  for i in range(11) {
    txt(xof(i), 400, str(2008 + i), size: 10pt)
  }

  // 底部图例
  draw.line(P(360, 425), P(398, 425), stroke: (paint: c-coal, thickness: 2.4pt))
  draw.circle(P(379, 425), radius: 4.5 * u * 1cm, fill: c-coal, stroke: none)
  txt(406, 425, "煤炭", size: 10.5pt, anchor: "west")
  draw.line(P(468, 425), P(506, 425), stroke: (paint: c-gas, thickness: 2.4pt))
  draw.circle(P(487, 425), radius: 4.5 * u * 1cm, fill: c-gas, stroke: none)
  txt(514, 425, "天然气", size: 10.5pt, anchor: "west")
})
