// 随机森林年龄预测的诊断图：左为 OOB 预测年龄 vs 观测年龄（R²=0.85），右为残差 vs 观测年龄。原图 2112×960。
#set page(width: 16cm, height: 7.273cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 16.0 / 2112
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))

// 两个面板的框线像素坐标（按原图 2112×960 量取）
#let L-x0 = 280
#let L-x1 = 1540
#let L-y0 = 290
#let L-y1 = 1400
// 注意：原图高度 960，下面统一用 960 坐标系——重新映射为紧凑坐标
// 以 960 高为基准：上边框 150，下边框 720
#let ytop = 150
#let ybot = 720
#let lx0 = 363
#let lx1 = 1056
#let rx0 = 1265
#let rx1 = 1848
#let lpx(v) = lx0 + v / 85 * (lx1 - lx0)
#let lpy(v) = ybot - v / 65 * (ybot - ytop)
#let rpx(v) = rx0 + v / 85 * (rx1 - rx0)
#let rpy(v) = ybot - (v + 40) / 60 * (ybot - ytop)

// 观测年龄（0~85）与预测值散点（左侧）
#let age-pts = range(70).map(i => {
  let x = 0.5 + 83 * calc.pow(rnd(i, 21), 1.15)
  let y = 0.95 * x + (rnd(i, 22) - 0.5) * 12
  if i < 6 { y = 0.5 + i * 0.6 }
  (x, calc.max(0, calc.min(64, y)))
})
// 残差（右侧，按原图分布的确定性构造）
#let res-pts = range(70).map(i => {
  let x = 0.5 + 83 * calc.pow(rnd(i, 21), 1.15)
  let r = -0.42 * x + (1 - calc.pow(rnd(i, 23), 1.4)) * 17 - 3
  if rnd(i, 24) > 0.8 { r = r + (rnd(i, 25) - 0.5) * 20 }
  (x, calc.max(-38, calc.min(22, r)))
})

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(2112, 960), fill: white, stroke: none)

  // ===== 左面板 =====
  draw.content(P((lx0 + lx1) / 2, 130), text(size: 10pt)[R² = 0.85], anchor: "center")
  draw.line(P(lx0, ytop), P(lx1, ytop), P(lx1, ybot), P(lx0, ybot), P(lx0, ytop), stroke: 1.3pt + black)
  for v in (0, 10, 20, 30, 40, 50, 60) {
    draw.line(P(lx0 - 8, lpy(v)), P(lx0, lpy(v)), stroke: 1.3pt + black)
    draw.content(P(lx0 - 16, lpy(v)), text(size: 7.5pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  for v in (0, 20, 40, 60, 80) {
    draw.line(P(lpx(v), ybot), P(lpx(v), ybot + 8), stroke: 1.3pt + black)
    draw.content(P(lpx(v), ybot + 30), text(size: 7.5pt)[#v], anchor: "center")
  }
  for (x, y) in age-pts {
    draw.circle(P(lpx(x), lpy(y)), radius: 8 * u, fill: black, stroke: none)
  }
  draw.content(P((lx0 + lx1) / 2, 880), text(size: 10pt)[观测年龄], anchor: "center")
  draw.content(P(300, (ytop + ybot) / 2), text(size: 9pt, rot(-90deg, reflow: true)[OOB 预测年龄]), anchor: "center")

  // ===== 右面板 =====
  draw.line(P(rx0, ytop), P(rx1, ytop), P(rx1, ybot), P(rx0, ybot), P(rx0, ytop), stroke: 1.3pt + black)
  // 红色虚线 y=0
  let yzero = rpy(0)
  for k in range(40) {
    draw.line(P(rx0 + k * 9.5, yzero), P(rx0 + k * 9.5 + 5, yzero), stroke: 1.6pt + rgb("#c00000"))
  }
  for v in (20, 10, 0, -10, -20, -30, -40) {
    draw.line(P(rx0 - 8, rpy(v)), P(rx0, rpy(v)), stroke: 1.3pt + black)
    draw.content(P(rx0 - 16, rpy(v)), text(size: 7.5pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  for v in (0, 20, 40, 60, 80) {
    draw.line(P(rpx(v), ybot), P(rpx(v), ybot + 8), stroke: 1.3pt + black)
    draw.content(P(rpx(v), ybot + 30), text(size: 7.5pt)[#v], anchor: "center")
  }
  for (x, y) in res-pts {
    // 蓝色小菱形由旋转正方形近似
    let cx = rpx(x)
    let cy = rpy(y)
    let d = 10.0
    draw.line(P(cx, cy - d), P(cx + d, cy), P(cx, cy + d), P(cx - d, cy), close: true, fill: rgb("#2a6fdb"), stroke: 0.4pt + rgb("#1a4fa0"))
  }
  draw.content(P((rx0 + rx1) / 2, 880), text(size: 10pt)[观测年龄], anchor: "center")
  draw.content(P(1175, (ytop + ybot) / 2), text(size: 9pt, rot(-90deg, reflow: true)[残差（预测−观测）]), anchor: "center")
})
