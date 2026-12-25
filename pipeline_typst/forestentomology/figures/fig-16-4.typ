// 图 16.4 球果受侵率与可用种子球果数的关系（(a)(b) 两面板散点图 + 拟合曲线）
// 原图 1376×574 px；散点为定性示意，位置按原图分布
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 574
#let W = 14.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H + 0.05cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

// ---- 面板 (a) 数据 ----
// 黑色实心点：(x, y)
#let aBlack = (
  (0, 0.94), (0, 0.56), (0, 0.34), (0, 0.0), (1500, 0.0),
  (7350, 0.50), (8250, 0.17), (8600, 0.14), (13600, 0.05),
  (15300, 0.39), (19000, 0.03), (24600, 0.06), (25900, 0.11),
  (26700, 0.05),
)
// 空心/灰点（近似）
#let aOpen = (
  (0, 0.80), (0, 0.56), (600, 0.36), (700, 0.46), (900, 0.42),
  (1000, 0.52), (1200, 0.41), (1500, 0.21), (2100, 0.40), (2400, 0.40),
  (2500, 0.26), (2600, 0.32), (2700, 0.42), (2900, 0.28), (3600, 0.21),
  (4000, 0.90), (4400, 0.80),
)

// ---- 面板 (b) 数据：用确定性伪随机生成密集点云 ----
#let bPts = {
  let arr = ()
  // 密集区：x 0–1500，y 低值偏多（确定性伪随机）
  for i in range(95) {
    let t = i * 12.9898
    let rx = calc.abs(calc.sin(t * 0.37))
    let ry = calc.abs(calc.sin(t * 1.13 + 0.4)) * 0.55
    let x = 0 + rx * rx * 1600
    let y = if calc.rem(i, 5) == 0 { ry + 0.35 } else { ry * 0.55 }
    arr.push((x, calc.min(0.98, y)))
  }
  arr
}
// 稀疏高端点（空心）
#let bOpen = (
  (150, 1.0), (250, 0.98), (300, 0.92), (350, 0.86), (500, 0.83),
  (600, 0.78), (700, 0.75), (800, 0.62), (1200, 0.60), (1350, 0.40),
  (1650, 0.49), (2300, 0.39),
)
// 稀疏外点（实心）
#let bBlack = (
  (1800, 0.20), (2000, 0.18), (2400, 0.18), (2600, 0.08),
  (3100, 0.14), (3400, 0.06), (4000, 0.08), (5150, 0.04),
  (5300, 0.04), (5350, 0.02),
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ===== 面板 (a) =====
  let ax0 = 225
  let ax1 = 730
  let ay0 = 80
  let ay1 = 490
  // 轴
  draw.line(P(ax0, ay0), P(ax0, ay1), stroke: 1.4pt + rgb("#111111"))
  draw.line(P(ax0, ay1), P(ax1, ay1), stroke: 1.4pt + rgb("#111111"))
  // y 刻度 0.0–1.0
  for k in range(0, 6) {
    let v = k / 5
    let y = ay1 - (ay1 - ay0) * v
    draw.line(P(ax0, y), P(ax0 - 10, y), stroke: 1pt)
    draw.content(P(ax0 - 18, y), anchor: "east", text(size: 9pt)[#("0." + if k == 0 { "0" } else { str(k * 2) })])
  }
  // x 刻度 0–30000（每 5000）
  for k in range(0, 7) {
    let v = k * 5000
    let x = ax0 + (ax1 - ax0) * v / 30000
    draw.line(P(x, ay1), P(x, ay1 + 10), stroke: 1pt)
    draw.content(P(x, ay1 + 18), anchor: "north",
      text(size: 9pt)[#if v == 0 { "0" } else { str(v).clusters().rev().chunks(3).map(c => c.rev().join()).join(" ") }])
  }
  // 两条竖直虚线
  for v in (5800, 12600) {
    let x = ax0 + (ax1 - ax0) * v / 30000
    draw.line(P(x, ay0), P(x, ay1), stroke: (paint: rgb("#555555"), thickness: 1pt, dash: "dashed"))
  }
  // 拟合曲线：y = 0.45 * exp(-x/21000) + 0.02（近似原图走势）
  let curve = ()
  for k in range(60) {
    let v = k * 30000 / 59
    let yv = 0.45 * calc.exp(-v / 21000) + 0.02
    let x = ax0 + (ax1 - ax0) * v / 30000
    let y = ay1 - (ay1 - ay0) * yv
    curve.push(P(x, y))
  }
  draw.line(..curve, stroke: 1.6pt + rgb("#111111"))
  // 散点
  for (x, y) in aOpen {
    let px = ax0 + (ax1 - ax0) * x / 30000
    let py = ay1 - (ay1 - ay0) * y
    draw.circle(P(px, py), radius: 11 * u, fill: white, stroke: 1.4pt + rgb("#555555"))
  }
  for (x, y) in aBlack {
    let px = ax0 + (ax1 - ax0) * x / 30000
    let py = ay1 - (ay1 - ay0) * y
    draw.circle(P(px, py), radius: 11 * u, fill: rgb("#111111"), stroke: none)
  }
  // 面板标号与轴标题
  draw.content(P(110, 76), anchor: "west", text(size: 15pt)[(a)])
  draw.content(P(42, (ay0 + ay1) / 2), anchor: "center",
    text(size: 13pt)[#rotate(-90deg, reflow: true)[受侵球果比例]])
  draw.content(P((ax0 + ax1) / 2, 532), anchor: "center", text(size: 11pt)[可用种子球果])
  // 原图 x 轴文字带浅灰底（示意）
  draw.rect(P(338, 510), P(553, 552), fill: rgb("#ECECEC"), stroke: none)
  draw.content(P((ax0 + ax1) / 2, 532), anchor: "center", text(size: 11pt)[可用种子球果])

  // ===== 面板 (b) =====
  let bx0 = 830
  let bx1 = 1330
  let by0 = 80
  let by1 = 490
  draw.line(P(bx0, by0), P(bx0, by1), stroke: 1.4pt + rgb("#111111"))
  draw.line(P(bx0, by1), P(bx1, by1), stroke: 1.4pt + rgb("#111111"))
  for k in range(0, 6) {
    let v = k / 5
    let y = by1 - (by1 - by0) * v
    draw.line(P(bx0, y), P(bx0 - 10, y), stroke: 1pt)
    draw.content(P(bx0 - 18, y), anchor: "east",
      text(size: 9pt)[#("0." + if k == 0 { "0" } else { str(k * 2) })])
  }
  for k in range(0, 7) {
    let v = k * 1000
    let x = bx0 + (bx1 - bx0) * v / 6000
    draw.line(P(x, by1), P(x, by1 + 10), stroke: 1pt)
    draw.content(P(x, by1 + 18), anchor: "north", text(size: 9pt)[#v])
  }
  // 拟合曲线：y = 0.25 / (1 + x/900) + 0.05
  let curve2 = ()
  for k in range(60) {
    let v = k * 6000 / 59
    let yv = 0.23 / (1 + v / 700) + 0.16 * calc.exp(-v / 350) + 0.02
    let x = bx0 + (bx1 - bx0) * v / 6000
    let y = by1 - (by1 - by0) * yv
    curve2.push(P(x, y))
  }
  draw.line(..curve2, stroke: 1.6pt + rgb("#111111"))
  // 密集点
  for (x, y) in bPts {
    let px = bx0 + (bx1 - bx0) * x / 6000
    let py = by1 - (by1 - by0) * y
    draw.circle(P(px, py), radius: 8 * u, fill: rgb("#111111"), stroke: none)
  }
  for (x, y) in bOpen {
    let px = bx0 + (bx1 - bx0) * x / 6000
    let py = by1 - (by1 - by0) * y
    draw.circle(P(px, py), radius: 10 * u, fill: white, stroke: 1.4pt + rgb("#555555"))
  }
  for (x, y) in bBlack {
    let px = bx0 + (bx1 - bx0) * x / 6000
    let py = by1 - (by1 - by0) * y
    draw.circle(P(px, py), radius: 10 * u, fill: rgb("#111111"), stroke: none)
  }
  draw.content(P(770, 76), anchor: "west", text(size: 15pt)[(b)])
  draw.content(P((bx0 + bx1) / 2, 532), anchor: "center", text(size: 11pt)[可用种子球果])
})
