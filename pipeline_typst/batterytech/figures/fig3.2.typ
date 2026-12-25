// =====================================================================
// 图 3.2 —— 2020–2050 年不同情景下全球已装机的固定式电池储能容量
// 原图：figures/fig3.2.png（1829×763 px）
// 三条曲线：STEPS（蓝）、APS（黄）、NZE（绿），单位 GW。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1829
#let H = 763
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 颜色取自原图
#let c-blue = rgb("#4eaec7")
#let c-yellow = rgb("#f8c117")
#let c-green = rgb("#94d253")

// 网格几何：y=609 为 0 GW，每 500 GW 对应 65 px
#let y0 = 609
#let y-of(gw) = y0 - gw / 500 * 65
// 年份横坐标：2020 在 x=200，2050 在 x=1788
#let x-of(yr) = 200 + (yr - 2020) * (1788 - 200) / 30

// Catmull-Rom 样条加密：把少量控制点插值为平滑折线
#let dense(pts, steps: 14) = {
  let out = ()
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, n - 1))
    for s in range(steps) {
      let t = s / steps
      let t2 = t * t
      let t3 = t2 * t
      let fx(a0, a1, a2, a3) = 0.5 * (2 * a1 + (-a0 + a2) * t + (2 * a0 - 5 * a1 + 4 * a2 - a3) * t2 + (-a0 + 3 * a1 - 3 * a2 + a3) * t3)
      out.push((fx(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), fx(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out.push(pts.at(n - 1))
  out
}

// 三条情景曲线的控制点（原图像素坐标，每 5 年一个）
#let steps-pts = ((200, 606), (464, 600), (729, 574), (994, 543), (1258, 508), (1523, 472), (1788, 440))
#let aps-pts = ((200, 607), (464, 597), (729, 554), (994, 503), (1258, 446), (1523, 381), (1788, 312))
#let nze-pts = ((200, 606), (464, 590), (729, 508), (994, 408), (1258, 308), (1523, 202), (1788, 106))

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平虚线网格与纵轴刻度（0–4500，步长 500）
  for k in range(10) {
    let v = k * 500
    let y = y-of(v)
    draw.line(P(230, y), P(1790, y), stroke: (paint: rgb("#999999"), thickness: 1.1pt, dash: (1pt, 3pt)))
    draw.content(P(155, y), text(size: 9.5pt)[#v], anchor: "east")
  }
  // 横轴基线
  draw.line(P(200, y0), P(1790, y0), stroke: 1.2pt + black)

  // 年份刻度标签
  for yr in (2020, 2025, 2030, 2035, 2040, 2045, 2050) {
    draw.content(P(x-of(yr), 636), text(size: 9.5pt)[#yr], anchor: "north")
  }

  // 纵轴标题
  draw.content(P(22, 300), text(size: 11pt, rotate(-90deg, reflow: true)[装机容量（GW）]), anchor: "center")

  // 三条情景曲线
  draw.line(..dense(steps-pts).map(p => P(p.at(0), p.at(1))), stroke: 2.6pt + c-blue, join: "round")
  draw.line(..dense(aps-pts).map(p => P(p.at(0), p.at(1))), stroke: 2.6pt + c-yellow, join: "round")
  draw.line(..dense(nze-pts).map(p => P(p.at(0), p.at(1))), stroke: 2.6pt + c-green, join: "round")

  // 图例
  let ly = 728
  draw.line(P(616, ly), P(692, ly), stroke: 4pt + c-blue)
  draw.content(P(704, ly), text(size: 12pt)[STEPS], anchor: "west")
  draw.line(P(884, ly), P(960, ly), stroke: 4pt + c-yellow)
  draw.content(P(972, ly), text(size: 12pt)[APS], anchor: "west")
  draw.line(P(1152, ly), P(1228, ly), stroke: 4pt + c-green)
  draw.content(P(1240, ly), text(size: 12pt)[NZE], anchor: "west")
})
