// =====================================================================
// 图 4.3 —— 实测/仿真随机变量的相对频率直方图与正态密度拟合
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-03.png（955×431 px）
// (a) 幅值 |V100|（dB）的两个工况分布：V100,(d)（左峰）与 V100,(c)（右峰）；
// (b) 角频率 ω15（1/s）的两个工况分布：ω15,(d)（左峰）与 ω15,(c)（右峰）。
// 每个分布为灰底黑边的直方图柱 + 平滑正态密度曲线。
// 坐标轴位置、刻度与柱高均由原图逐像素量取；正态曲线用解析高斯函数离散采样绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 955
#set page(width: 14cm, height: 431 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-bar-fill = rgb("#d0d0d0")
#let c-bar-stroke = rgb("#666666")

// 轴几何：y=299 为 0 频率基线；y=17 为 0.4；x 轴映射见各面板
#let y0 = 299
#let ytop = 17

// 数值 → 画布 y（密度匹配）
#let dens-y(d) = y0 - d / 0.4 * (y0 - ytop)

// 高斯密度
#let gauss(x, mu, sigma, peak) = {
  let t = (x - mu) / sigma
  peak * calc.exp(-0.5 * t * t)
}

// 画一个直方图分布：x 为各柱中心，height 为柱高（密度值）
#let histo(x-centers, heights, bar-width: 6.4) = {
  for (i, xc) in x-centers.enumerate() {
    let h = heights.at(i)
    if h > 0.001 {
      let x0 = xc - bar-width / 2
      let x1 = xc + bar-width / 2
      draw.rect(
        P(x0, dens-y(h)),
        P(x1, y0),
        fill: c-bar-fill,
        stroke: 0.5pt + c-bar-stroke,
      )
    }
  }
}

// 画高斯密度曲线（以中点为轴分布，采样 61 点）
#let density-curve(mu, sigma, peak, step: 3.0, span: 3.2) = {
  let pts = ()
  let n = 60
  for i in range(n + 1) {
    let x = mu - span * sigma + 2 * span * sigma * i / n
    pts.push((x, dens-y(gauss(x, mu, sigma, peak))))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + c-ink)
}

// 通用面板坐标轴：vertical-x 为纵轴 x，tick-y 为 (值, y) 列表
#let y-axis(vx) = {
  draw.line(P(vx, y0), P(vx, 16), stroke: 1.0pt + c-ink)
  for (val, yy) in ((0.4, 17), (0.2, 158), (0, 299)) {
    draw.line(P(vx - 6, yy), P(vx, yy), stroke: 0.9pt + c-ink)
    draw.content(P(vx - 10, yy), text(size: 8pt)[#val], anchor: "east")
  }
}

#canvas({
  draw.rect(P(0, 0), P(955, 431), fill: white, stroke: none)

  // =================== 面板 (a)：幅值 |V100|（dB）===================
  let ax = 125
  let ay = y0
  y-axis(ax)
  // 横轴（-22..-10 dB，x 125..446）
  draw.line(P(119, ay), P(450, ay), stroke: 1.0pt + c-ink)
  for (val, xx) in ((-22, 140), (-16, 286), (-10, 446)) {
    draw.line(P(xx, ay), P(xx, ay - 6), stroke: 0.9pt + c-ink)
    draw.content(P(xx, ay + 14), text(size: 8pt)[#val], anchor: "center")
  }

  // 分布 1：V100,(d)（中心 197.5，σ=10.5，峰 0.31）
  let c1 = range(9).map(i => 174 + i * 6.6)
  histo(c1, c1.map(xc => gauss(xc, 197.5, 10.5, 0.31)))
  density-curve(197.5, 10.5, 0.31)
  // 分布 2：V100,(c)（中心 372，σ=12，峰 0.225）
  let c2 = range(10).map(i => 344 + i * 6.5)
  histo(c2, c2.map(xc => gauss(xc, 372, 12, 0.225)))
  density-curve(372, 12, 0.225)

  // 标注
  draw.content(P(185, 327), text(size: 8.5pt)[$V_("100,(d)")$], anchor: "center")
  draw.content(P(365, 327), text(size: 8.5pt)[$V_("100,(c)")$], anchor: "center")
  draw.content(P(285, 352), text(size: 9pt)[幅值 $|V_100|$（dB）], anchor: "center")
  draw.content(P(285, 400), text(size: 9pt)[(a)], anchor: "center")
  // 纵轴标题（旋转 -90°，两行）
  draw.content(P(26, 158), text(size: 8.5pt, rotate(-90deg, reflow: true)[相对频率]), anchor: "center")
  draw.content(P(50, 158), text(size: 8.5pt, rotate(-90deg, reflow: true)[$M_"nb" (V_100) \/ N$]), anchor: "center")

  // =================== 面板 (b)：角频率 ω15（1/s）===================
  let bx = 600
  y-axis(bx)
  draw.line(P(594, ay), P(928, ay), stroke: 1.0pt + c-ink)
  for (val, xx) in ((70, 603), (100, 741), (140, 925)) {
    draw.line(P(xx, ay), P(xx, ay - 6), stroke: 0.9pt + c-ink)
    draw.content(P(xx, ay + 14), text(size: 8pt)[#val], anchor: "center")
  }

  // 分布 1：ω15,(d)（中心 652，σ=9，峰 0.35）
  let c3 = range(8).map(i => 632 + i * 6.4)
  histo(c3, c3.map(xc => gauss(xc, 652, 9, 0.35)))
  density-curve(652, 9, 0.35)
  // 分布 2：ω15,(c)（中心 848，σ=25，峰 0.096）
  let c4 = range(11).map(i => 823 + i * 6.4)
  histo(c4, c4.map(xc => gauss(xc, 848, 25, 0.096)))
  density-curve(848, 25, 0.096)

  // 标注
  draw.content(P(663, 327), text(size: 8.5pt)[$omega_("15,(d)")$], anchor: "center")
  draw.content(P(845, 327), text(size: 8.5pt)[$omega_("15,(c)")$], anchor: "center")
  draw.content(P(760, 352), text(size: 9pt)[角频率 $omega_15$（1/s）], anchor: "center")
  draw.content(P(760, 400), text(size: 9pt)[(b)], anchor: "center")
  // 纵轴标题（旋转 -90°，两行）
  draw.content(P(502, 158), text(size: 8.5pt, rotate(-90deg, reflow: true)[相对频率]), anchor: "center")
  draw.content(P(526, 158), text(size: 8.5pt, rotate(-90deg, reflow: true)[$M_"nb" (omega_15) \/ N$]), anchor: "center")
})
