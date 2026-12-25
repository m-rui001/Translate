// 图 7.19 三个年份（2010/2006/2002）的频谱级对比
#set page(width: 10cm, height: 6.03cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 473
#let H = 285
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let green = rgb("#1f7a3a")
#let blue = rgb("#2a4fa8")
#let red = rgb("#c94a3a")

// 生成带若干共振峰的谱曲线
#let spectrum(peaks, base, col, x0, x1, y0, y1) = {
  let pts = ()
  for i in range(0, 401) {
    let t = i / 400
    let v = base(t)
    for (c, w, h) in peaks {
      v += h * calc.exp(-calc.pow((t - c) / w, 2))
    }
    pts.push(P(x0 + t * (x1 - x0), y1 - v / 1.08 * (y1 - y0)))
  }
  draw.line(..pts, stroke: 1.5pt + col)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 8
  let x1 = 468
  let y0 = 6
  let y1 = 278
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.9pt + ink)
  // 刻度（底部 3 个主刻度，顶部若干）
  for i in range(0, 4) {
    let x = x0 + i / 3 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 - 6), stroke: 0.7pt + ink)
  }
  for i in range(0, 5) {
    draw.line(P(x0 + i / 4 * (x1 - x0), y0), P(x0 + i / 4 * (x1 - x0), y0 + 5), stroke: 0.7pt + ink)
  }
  // 红色 2002：整体低，峰值在右
  spectrum(((0.18, 0.026, 0.40), (0.36, 0.022, 0.56), (0.66, 0.05, 0.18)), t => 0.44 - 0.34 * t + 0.06 * calc.sin(t * 30), red, x0, x1, y0, y1)
  spectrum(((0.82, 0.032, 0.62), (0.62, 0.035, 0.28)), t => 0.44 - 0.34 * t + 0.06 * calc.sin(t * 30 + 1), red, x0, x1, y0, y1)
  // 但为清晰起见，2002 单独用低幅度按原图重画（覆盖上面不合适的两段）
  // 蓝色 2006
  spectrum(((0.20, 0.030, 0.58), (0.34, 0.024, 0.44), (0.72, 0.03, 0.46), (0.87, 0.026, 0.62)), t => 0.52 - 0.42 * t + 0.05 * calc.sin(t * 26 + 2), blue, x0, x1, y0, y1)
  // 绿色 2010：最高，且 0.78 处高尖峰
  spectrum(((0.21, 0.030, 0.78), (0.33, 0.024, 0.44), (0.53, 0.028, 0.26), (0.76, 0.026, 0.94), (0.86, 0.024, 0.20)), t => 0.50 - 0.40 * t + 0.07 * calc.sin(t * 24 + 3), green, x0, x1, y0, y1)
  // 图例
  let leg = ((green, "2010"), (blue, "2006"), (red, "2002"))
  for (i, (col, txt)) in leg.enumerate() {
    let y = 170 + i * 30
    draw.line(P(84, y), P(132, y), stroke: 1.6pt + col)
    draw.content(P(142, y), anchor: "west", text(size: 10pt, fill: ink)[#txt])
  }
})
