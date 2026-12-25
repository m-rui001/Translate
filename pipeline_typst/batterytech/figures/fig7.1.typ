// =====================================================================
// 图 7.1 —— 全球锂离子电池市场 2015–2050 年情景预测与敏感性分析
// 原图：figures/fig7.1.png（1382×760 px）
// 左图：不同市场发展情景（GWh/年）的区间、现实情景带与最可能路径；
// 右图：对最可能路径产生影响的正向/负向因素。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 760
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 绘图区几何（原图像素）
#let x0 = 73
#let x1 = 710
#let yt = 128
#let yb = 720
#let yr0 = 2015
#let yr1 = 2050
#let vmax = 12000
// 年份/数值 -> 像素
#let XX(yr) = x0 + (yr - yr0) / (yr1 - yr0) * (x1 - x0)
#let YY(v) = yb - v / vmax * (yb - yt)

// 颜色
#let c-navy = rgb("#1f3864")
#let c-dark = rgb("#1c6b2a")
#let c-band-out = rgb("#d7ecd0")
#let c-band-in = rgb("#bfe0b3")
#let c-scen = rgb("#7cbf6a")

// 平滑曲线：pts 为 (年份, 数值) 数据点
#let curve(pts, stroke-style) = {
  let pp = pts.map(((yr, v)) => P(XX(yr), YY(v)))
  draw.catmull(..pp, fill: none, stroke: stroke-style)
}

// 阴影带：上边界与下边界数据点，闭合成填充区域
#let band(upper, lower, col) = {
  let up = upper.map(((yr, v)) => P(XX(yr), YY(v)))
  let lo = lower.map(((yr, v)) => P(XX(yr), YY(v))).rev()
  draw.line(..up, ..lo, close: true, fill: col, stroke: none)
}

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  draw.content(P(370, 18), text(size: 9.8pt, fill: c-navy, weight: "bold")[全球锂离子电池市场 2015—2050 年], anchor: "center")
  draw.content(P(73, 48), text(size: 7.2pt, fill: rgb("#666666"))[各市场发展情景比较（吉瓦时/年）], anchor: "west")

  // ---------------- 坐标轴框与刻度 ----------------
  draw.rect(P(x0, yt), P(x1, yb), fill: none, stroke: 0.8pt + rgb("#999999"))
  // y 轴刻度 0–12000，步长 2000
  for v in range(0, 12001, step: 2000) {
    let yy = YY(v)
    draw.line(P(x0 - 4, yy), P(x0, yy), stroke: 0.8pt)
    draw.content(P(x0 - 9, yy), text(size: 6.4pt, fill: rgb("#444444"), str(v)), anchor: "east")
  }
  // x 轴刻度 2015–2050，步长 5
  for yr in range(2015, 2051, step: 5) {
    let xx = XX(yr)
    draw.line(P(xx, yb), P(xx, yb + 4), stroke: 0.8pt)
    draw.content(P(xx, yb + 14), text(size: 6.4pt, fill: rgb("#444444"), str(yr)), anchor: "north")
  }

  // ---------------- 情景阴影带 ----------------
  let max-pts = ((2015, 20), (2020, 420), (2025, 2250), (2030, 5650), (2035, 8050), (2040, 9550), (2045, 10500), (2050, 11000))
  let min-pts = ((2015, 10), (2020, 180), (2025, 620), (2030, 1250), (2035, 2450), (2040, 4000), (2045, 5500), (2050, 7200))
  let rmax = ((2015, 20), (2020, 350), (2025, 1700), (2030, 4250), (2035, 6300), (2040, 8000), (2045, 9200), (2050, 10250))
  let rmin = ((2015, 10), (2020, 240), (2025, 850), (2030, 1850), (2035, 3250), (2040, 4700), (2045, 6200), (2050, 7700))
  band(max-pts, min-pts, c-band-out)
  band(rmax, rmin, c-band-in)

  // ---------------- 多条散点情景曲线（绿色，带圆点） ----------------
  // 每个情景为若干年份的市场规模（GWh/年）
  let scen = (
    ((2015, 15), (2020, 350), (2025, 1450), (2030, 3150), (2035, 4900), (2040, 6450), (2045, 7750), (2050, 8900)),
    ((2015, 15), (2020, 380), (2025, 1950), (2030, 4400), (2035, 6600), (2040, 8300), (2045, 9500), (2050, 10300)),
    ((2015, 10), (2020, 300), (2025, 1200), (2030, 2700), (2035, 4300), (2040, 5900), (2045, 7300), (2050, 8600)),
    ((2015, 10), (2020, 250), (2025, 900), (2030, 2100), (2035, 3700), (2040, 5400), (2045, 6900), (2050, 8300)),
    ((2015, 10), (2020, 200), (2025, 700), (2030, 1600), (2035, 2900), (2040, 4300), (2045, 5800), (2050, 7500)),
    ((2015, 10), (2020, 220), (2025, 780), (2030, 1900), (2035, 3400), (2040, 5000), (2045, 6600), (2050, 8100)),
    ((2015, 10), (2020, 160), (2025, 550), (2030, 1250), (2035, 2400), (2040, 4000), (2045, 5500), (2050, 7200)),
  )
  let cols = (rgb("#8cc47c"), rgb("#79bd67"), rgb("#6bb45a"), rgb("#9bcf8c"), rgb("#5aa84b"), rgb("#84c273"), rgb("#a3d496"))
  for (k, sc) in scen.enumerate() {
    curve(sc, 1.8pt + cols.at(k))
    for (yr, v) in sc {
      if yr >= 2020 {
        draw.circle(P(XX(yr), YY(v)), radius: 3.6 * u * 1cm, fill: cols.at(k), stroke: none)
      }
    }
  }

  // ---------------- 最可能路径（深绿粗线） ----------------
  let likely = ((2015, 12), (2020, 330), (2025, 1350), (2030, 3000), (2035, 4800), (2040, 6500), (2045, 7800), (2050, 8900))
  curve(likely, 3.6pt + c-dark)

  // ---------------- 右侧标注（区间端点与图例） ----------------
  // 最大情景端点
  draw.circle(P(710, 183), radius: 5 * u * 1cm, fill: c-dark, stroke: none)
  draw.content(P(735, 183), text(size: 6.8pt, fill: rgb("#555555"))[最大情景], anchor: "west")
  // 现实情景（浅绿色竖条图例）
  draw.rect(P(736, 250), P(749, 292), fill: c-band-out, stroke: none)
  draw.content(P(760, 258), text(size: 6.8pt, fill: rgb("#555555"))[现实情景], anchor: "west")
  draw.rect(P(749, 276), P(759, 285), fill: c-dark, stroke: none)
  draw.content(P(760, 281), text(size: 6.8pt, fill: rgb("#333333"))[最可能路径], anchor: "west")
  // 最小情景端点
  draw.rect(P(737, 455), P(748, 480), fill: c-band-in, stroke: none)
  draw.content(P(760, 466), text(size: 6.8pt, fill: rgb("#555555"))[最小情景], anchor: "west")

  // ---------------- CAGR 标注 ----------------
  // 26% CAGR（2015–2030 段）
  draw.line(P(170, 568), P(225, 568), stroke: 1.2pt + c-navy)
  draw.line(P(170, 568), P(170, 740), stroke: 1.2pt + c-navy)
  draw.line(P(316, 553), P(345, 553), stroke: 1.2pt + c-navy, mark: (end: (symbol: ">", fill: c-navy, scale: 0.8)))
  let ell1 = range(0, 64).map(i => {
    let a = 2 * calc.pi * i / 64
    P(257 + 56 * calc.cos(a), 548 + 29 * calc.sin(a))
  })
  draw.line(..ell1, close: true, fill: white, stroke: 1.2pt + c-navy)
  draw.content(P(257, 548), text(size: 7.4pt, fill: c-navy)[26% \ 年复合增长率], anchor: "center")

  // 9% CAGR（2030–2050 段）
  draw.line(P(343, 470), P(343, 375), stroke: 1.2pt + c-navy)
  draw.line(P(343, 375), P(378, 375), stroke: 1.2pt + c-navy)
  draw.line(P(488, 375), P(520, 372), stroke: 1.2pt + c-navy, mark: (end: (symbol: ">", fill: c-navy, scale: 0.8)))
  let ell2 = range(0, 64).map(i => {
    let a = 2 * calc.pi * i / 64
    P(433 + 55 * calc.cos(a), 375 + 28 * calc.sin(a))
  })
  draw.line(..ell2, close: true, fill: white, stroke: 1.2pt + c-navy)
  draw.content(P(433, 375), text(size: 7.4pt, fill: c-navy)[9% \ 年复合增长率], anchor: "center")

  // ---------------- 右侧：Sensitivities ----------------
  draw.content(P(1128, 18), text(size: 9.8pt, fill: c-navy, weight: "bold")[敏感性因素], anchor: "center")
  draw.content(P(1128, 52), text(size: 7.2pt, fill: rgb("#666666"))[影响因素及其对], anchor: "center")
  draw.content(P(1128, 76), text(size: 7.2pt, fill: rgb("#666666"))[最可能路径的作用], anchor: "center")

  // 向上箭头（浅绿色填充、深灰描边）
  draw.line(P(988, 230), P(988, 168), P(966, 168), P(1000, 132), P(1034, 168), P(1012, 168), P(1012, 230), close: true,
    fill: rgb("#d7ecd0"), stroke: 1.2pt + rgb("#666666"))

  draw.content(P(1043, 152), text(size: 7.2pt, fill: c-navy, weight: "bold")[正面：], anchor: "west")
  let pos = (
    [所有已公布项目均落地],
    [需求加速增长],
    [电池成本更快下降],
    [政策支持措施],
  )
  for (k, t) in pos.enumerate() {
    draw.content(P(1043, 178 + 24 * k), text(size: 6.3pt, fill: rgb("#555555"))[• #t], anchor: "west")
  }

  // 中间深绿色横线
  draw.line(P(966, 311), P(1025, 311), stroke: 3pt + c-dark)

  // 向下箭头
  draw.line(P(988, 340), P(988, 376), P(966, 376), P(1000, 438), P(1034, 376), P(1012, 376), P(1012, 340), close: true,
    fill: rgb("#d7ecd0"), stroke: 1.2pt + rgb("#666666"))

  draw.content(P(1043, 312), text(size: 7.2pt, fill: c-navy, weight: "bold")[负面：], anchor: "west")
  let neg = (
    [上游供应瓶颈],
    [（贸易）冲突],
    [技术工人短缺],
    [经济放缓],
  )
  for (k, t) in neg.enumerate() {
    draw.content(P(1043, 338 + 24 * k), text(size: 6.3pt, fill: rgb("#555555"))[• #t], anchor: "west")
  }
})
