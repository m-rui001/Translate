// =====================================================================
// 图 3.3 —— 2021–2050 年电池占可调度容量份额与可变可再生能源份额
// 原图：figures/fig3.3.png（1384×646 px）
// 四个地区（印度、美国、欧盟、中国）在 STEPS（实线）与 APS（虚线）
// 两种情景下的演化轨迹，圆点大小表示年份（2021 / 2030 / 2050）。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1384
#let H = 646
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 四个地区配色（取自原图）
#let c-india = rgb("#ed7d31")
#let c-us = rgb("#5b9bd5")
#let c-eu = rgb("#92d050")
#let c-china = rgb("#c00000")

// 数据坐标 → 像素坐标：x 为风光份额 %，y 为电池占可调度容量份额 %
#let X(p) = 195 + p * (1240 - 195) / 80
#let Y(p) = 525 - p * (525 - 18) / 50

// 画一个年份圆环（空心圆）：size = small / medium / large
#let ring(px, py, size, color) = {
  let r = if size == "small" { 7.5 } else if size == "medium" { 11 } else { 14 }
  if size == "large" {
    draw.circle(P(X(px), Y(py)), radius: r * u, fill: white, stroke: (paint: color, thickness: 2.6pt, dash: (3.2pt, 2pt)))
  } else {
    draw.circle(P(X(px), Y(py)), radius: r * u, fill: white, stroke: 2.6pt + color)
  }
}

// 画一条情景轨迹：pts 为 (x%, y%) 数组，dotted 指定实线/点线
// 中间年份是否画圆环由 mids 指定
#let traj(pts, color, dotted: false, mids: true) = {
  let st = if dotted {
    (paint: color, thickness: 2.6pt, dash: (1.6pt, 2.4pt))
  } else {
    stroke(paint: color, thickness: 2.6pt)
  }
  draw.line(..pts.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: st, join: "round")
  ring(pts.at(0).at(0), pts.at(0).at(1), "small", color)
  if mids and pts.len() == 3 { ring(pts.at(1).at(0), pts.at(1).at(1), "medium", color) }
  ring(pts.at(pts.len() - 1).at(0), pts.at(pts.len() - 1).at(1), "large", color)
}

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平虚线网格与纵轴百分比标签
  for k in range(1, 6) {
    let pct = k * 10
    let y = Y(pct)
    draw.line(P(195, y), P(1240, y), stroke: (paint: rgb("#999999"), thickness: 1pt, dash: (1.2pt, 2.6pt)))
    draw.content(P(150, y), text(size: 10pt, weight: "bold")[#pct%], anchor: "east")
  }
  // 横轴基线
  draw.line(P(195, 525), P(1240, 525), stroke: 1.2pt + black)

  // 横轴百分比标签（0–80%，步长 10%）
  for k in range(9) {
    let pct = k * 10
    draw.content(P(X(pct), 556), text(size: 10pt)[#pct%], anchor: "center")
  }

  // 坐标轴标题
  draw.content(P(26, 270), text(size: 10.5pt, rotate(-90deg, reflow: true)[电池占可调度总装机容量比例]), anchor: "center")
  draw.content(P(770, 618), text(size: 10.5pt)[风能与光伏占比], anchor: "center")

  // ---------- 四条 STEPS 实线轨迹 ----------
  traj(((9.5, 1.0), (26, 8.0), (62, 36.0)), c-india)
  traj(((12, 2.0), (35.5, 12.5), (68, 34.5)), c-us)
  traj(((19, 2.5), (42, 4.5), (57, 19.5)), c-eu)
  traj(((10, 1.0), (27.5, 4.5), (50, 8.5)), c-china)

  // ---------- 四条 APS 点线轨迹 ----------
  traj(((9.5, 1.0), (23, 7.0), (73, 45.0)), c-india, dotted: true)
  traj(((12, 2.0), (43, 15.0), (73, 36.5)), c-us, dotted: true)
  traj(((19, 2.5), (45, 8.0), (68, 30.5)), c-eu, dotted: true, mids: false)
  traj(((10, 1.0), (29, 6.5), (60, 22.0)), c-china, dotted: true)

  // 地区名称标注
  draw.content(P(1035, 48), text(size: 10.5pt, weight: "bold", fill: c-india)[印度], anchor: "west")
  draw.content(P(1130, 180), text(size: 10.5pt, weight: "bold", fill: c-us)[美国], anchor: "west")
  draw.content(P(1130, 212), text(size: 10.5pt, weight: "bold", fill: c-us)[], anchor: "west")
  draw.content(P(960, 348), text(size: 10.5pt, weight: "bold", fill: c-eu)[欧盟], anchor: "west")
  draw.content(P(885, 448), text(size: 10.5pt, weight: "bold", fill: c-china)[中国], anchor: "west")

  // ---------- 右侧图例 ----------
  // STEPS（实线 + 三个年份圆环）
  draw.content(P(1272, 36), text(size: 10.5pt, weight: "bold")[STEPS], anchor: "west")
  draw.line(P(1300, 75), P(1300, 225), stroke: 1.6pt + rgb("#999999"))
  draw.circle(P(1300, 82), radius: 14 * u, fill: white, stroke: 2pt + rgb("#999999"))
  draw.circle(P(1300, 152), radius: 11 * u, fill: white, stroke: 2pt + rgb("#999999"))
  draw.circle(P(1300, 214), radius: 7 * u, fill: white, stroke: 1.8pt + rgb("#999999"))
  draw.content(P(1322, 80), text(size: 9.5pt)[2050], anchor: "west")
  draw.content(P(1322, 150), text(size: 9.5pt)[2030], anchor: "west")
  draw.content(P(1322, 212), text(size: 9.5pt)[2021], anchor: "west")

  // APS（点线 + 三个年份圆环）
  draw.content(P(1272, 318), text(size: 10.5pt, weight: "bold")[APS], anchor: "west")
  draw.line(P(1300, 352), P(1300, 510), stroke: (paint: rgb("#999999"), thickness: 1.6pt, dash: (1.6pt, 3pt)))
  draw.circle(P(1300, 366), radius: 14 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 2pt, dash: (3.2pt, 2pt)))
  draw.circle(P(1300, 438), radius: 11 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 2pt, dash: (3.2pt, 2pt)))
  draw.circle(P(1300, 500), radius: 7 * u, fill: white, stroke: (paint: rgb("#999999"), thickness: 1.8pt, dash: (2.6pt, 2pt)))
  draw.content(P(1322, 364), text(size: 9.5pt)[2050], anchor: "west")
  draw.content(P(1322, 436), text(size: 9.5pt)[2030], anchor: "west")
  draw.content(P(1322, 498), text(size: 9.5pt)[2021], anchor: "west")
})
