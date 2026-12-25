// 图 9.4 因果检验总成功率（2012–2019，月度窗口日度数据）
// 原图 1200×834；7 组、每组 3 根柱（ret / ret2 / rVol），纵轴 0.00–0.10
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1200
#let H = 834
#let wcm = 14.4
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let ink = luma(10)
#let c1 = rgb("#4d4d4d")
#let c2 = rgb("#bcbcbc")
#let c3 = rgb("#eeeeee")

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8pt, lang: "en")

// 每组三根柱的数值（ret, ret2, rVol）
#let groups = (
    (0.0687, 0.0973, 0.0508),
    (0.0491, 0.0580, 0.0471),
    (0.0494, 0.0559, 0.0429),
    (0.0441, 0.0413, 0.0575),
    (0.0471, 0.0525, 0.0416),
    (0.0393, 0.0525, 0.0421),
    (0.0441, 0.0424, 0.0451)
  )
#let xlabels = ("RVT", "findown", "finup", "negative", "fear", "finhype", "positive")

#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)

  // 柱（组起点 x = 119 + 155*k，柱宽 39）
  for (k, g) in groups.enumerate() {
    let gx = 119 + 155 * k
    for (j, v) in g.enumerate() {
      let x0 = gx + 39 * j
      let ytop = 718 - v / 0.10 * 643.5
      let col = if j == 0 { c1 } else if j == 1 { c2 } else { c3 }
      draw.rect(P(x0, 718), P(x0 + 39, ytop), fill: col, stroke: 0.75pt + ink)
    }
  }

  // 坐标轴
  draw.line(P(78, 74), P(78, 718), stroke: 0.9pt + ink)
  draw.line(P(78, 718), P(1196, 718), stroke: 0.9pt + ink)

  // y 刻度与标签（0.00–0.10）
  for (i, lab) in ("0.00", "0.02", "0.04", "0.06", "0.08", "0.10").enumerate() {
    let yy = 718 - 128.7 * i
    draw.line(P(78, yy), P(70, yy), stroke: 0.9pt + ink)
    draw.content(P(64, yy), text(size: 9.5pt)[#lab], anchor: "east")
  }

  // x 组标签（逆时针旋转 45°）
  for (k, lab) in xlabels.enumerate() {
    let cx = 119 + 155 * k + 58.5
    draw.content(P(cx + 6, 750), text(size: 9pt, rotate(-45deg, reflow: true)[#lab]), anchor: "north-east")
  }

  // 标题（两行，粗体无衬线）
  draw.content(P(671, 18), text(size: 12pt, weight: "bold")[因果率], anchor: "center")
  draw.content(P(671, 60), text(size: 12pt, weight: "bold")[2012–2019], anchor: "center")

  // 图例
  draw.rect(P(1110, 84), P(1196, 172), fill: white, stroke: 0.75pt + ink)
  for (j, lab) in ("ret", "ret2", "rVol").enumerate() {
    let yy = 105 + 28 * j
    let col = if j == 0 { c1 } else if j == 1 { c2 } else { c3 }
    draw.rect(P(1118, yy - 6), P(1131, yy + 6), fill: col, stroke: 0.75pt + ink)
    draw.content(P(1139, yy), text(size: 9pt)[#lab], anchor: "west")
  }
})
