// 图 8.09：K-中心点（K = 3）解的二维聚类图（经典多维缩放）
// 原图 852×636：三个簇（leaders / coordinators / isolates）及各自椭圆包络。
#set page(width: 14.0cm, height: 14.0cm * 636 / 852, margin: 0pt, fill: white)
#set text(font: "Arial", size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 852.0
#let H = 636.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

// 数据坐标 → 原图像素坐标
#let DX(x) = 272.0 + 32.5 * x
#let DY(y) = 358.0 - 49.5 * y
#let DP(x, y) = (DX(x), DY(y))

#let blue = rgb("#2f7fc1")
#let green = rgb("#3aa84a")
#let red = rgb("#d9534f")

// 小空心三角形（蓝色）
#let tri(x, y, s: 6.5) = {
  let (px, py) = DP(x, y)
  draw.line((px * u, -(py - s) * u), ((px - s * 1.05) * u, -(py + s * 0.72) * u), ((px + s * 1.05) * u, -(py + s * 0.72) * u),
    close: true, stroke: 0.65pt + blue, fill: none)
}
// 小空心圆（绿色）
#let dotc(x, y, s: 5.2) = {
  let (px, py) = DP(x, y)
  draw.circle((px * u, -py * u), radius: s * u, stroke: 0.65pt + green, fill: none)
}
// 红色加号
#let plus(x, y, s: 6.5) = {
  let (px, py) = DP(x, y)
  draw.line(((px - s) * u, -py * u), ((px + s) * u, -py * u), stroke: 0.65pt + red)
  draw.line((px * u, -(py - s) * u), (px * u, -(py + s) * u), stroke: 0.65pt + red)
}

// 旋转椭圆（由参数方程采样成闭合折线）
#let ell(cx, cy, a, b, ang) = {
  let pts = ()
  for i in range(72) {
    let t = 2 * calc.pi * i / 72
    let ex = a * calc.cos(t)
    let ey = b * calc.sin(t)
    let rx = ex * calc.cos(ang) - ey * calc.sin(ang)
    let ry = ex * calc.sin(ang) + ey * calc.cos(ang)
    let (px, py) = DP(cx + rx, cy + ry)
    pts.push((px * u, -py * u))
  }
  draw.line(..pts, close: true, stroke: 1.05pt + rgb("#111111"))
}

#let q(i, m, k) = calc.rem(i * k + 17, m) / (m - 1.0)
#let gauss(i, m, k) = {
  // 两个均匀分布求和近似正态
  let a = calc.rem(i * k + 5, m) / (m - 1.0)
  let b = calc.rem(i * (k + 37) + 11, m + 13) / (m + 12.0)
  (a + b) / 2.0
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 坐标框 =====
  draw.rect(P(120, 15), P(840, 510), fill: none, stroke: 1.0pt + rgb("#111111"))
  // x 轴刻度与标签
  for (t, x) in ((0, 0), (5, 5), (10, 10), (15, 15)) {
    let px = DX(x)
    draw.line((px * u, -510 * u), (px * u, -519 * u), stroke: 0.8pt + rgb("#111111"))
    draw.content((px * u, -532 * u), anchor: "center", text(size: 9.5pt, fill: rgb("#111111"), str(t)))
  }
  // y 轴刻度与旋转标签
  for t in (-1, 0, 1, 2, 3, 4) {
    let py = DY(t)
    draw.line((111 * u, -py * u), (120 * u, -py * u), stroke: 0.8pt + rgb("#111111"))
    draw.content((97 * u, -py * u), anchor: "center", rotate(-90deg, reflow: true, text(size: 9.5pt, fill: rgb("#111111"), str(t))))
  }
  draw.content((480 * u, -612 * u), anchor: "center", text(size: 11.5pt, fill: rgb("#111111"))[Component 1])
  draw.content((18 * u, -262 * u), anchor: "center", rotate(-90deg, reflow: true, text(size: 11.5pt, fill: rgb("#111111"))[Component 2]))

  // ===== 三个簇的椭圆包络 =====
  ell(8.6, 1.45, 9.9, 1.95, 0.33)   // leaders 的大椭圆
  ell(-0.05, -0.62, 1.25, 0.72, -0.12) // isolates（蓝）椭圆
  ell(-1.62, 1.28, 0.52, 1.25, 0.10)   // coordinators（绿）椭圆

  // ===== 蓝色三角簇（isolates） =====
  for i in range(72) {
    let r1 = gauss(i, 61, 23) - 0.5
    let r2 = gauss(i, 67, 41) - 0.5
    let x = -0.18 + r1 * 1.0
    let y = -0.83 + r2 * 0.48
    tri(x, y)
  }
  for i in range(24) {
    let r1 = gauss(i, 53, 19) - 0.5
    let r2 = gauss(i, 59, 31) - 0.5
    let x = -0.32 + r1 * 1.05
    let y = 0.36 + r2 * 0.62
    tri(x, y)
  }
  for (x, y) in ((0.72, 1.08), (0.35, 0.72), (-0.72, 0.55), (0.42, -1.28), (0.22, -1.38)) { tri(x, y) }

  // ===== 绿色圆圈簇（coordinators） =====
  for i in range(58) {
    let r1 = gauss(i, 67, 29) - 0.5
    let r2 = gauss(i, 71, 47) - 0.5
    let x = -1.70 + r1 * 0.72
    let y = 1.18 + r2 * 1.05
    dotc(x, y)
  }
  for (x, y) in ((-1.92, 2.32), (-1.52, 2.10), (-1.42, 2.02), (-1.88, 2.14), (-1.50, 1.55), (-0.92, 1.20), (-0.82, 0.86)) { dotc(x, y) }

  // ===== 红色加号簇（leaders） =====
  for i in range(64) {
    let r1 = q(i, 97, 41)
    let x = 1.15 + 15.9 * calc.pow(r1, 1.35)
    let r2 = gauss(i, 89, 53) - 0.5
    let y = -0.95 + 0.305 * (x - 1.4) + r2 * (0.30 + x * 0.075)
    plus(x, y)
  }
  for (x, y) in ((11.4, 2.22), (12.0, 1.92), (11.8, 2.12), (17.1, 4.30), (17.2, 4.34), (2.35, 1.5), (3.05, 1.25)) { plus(x, y) }

  // ===== 簇标签（斜体加粗） =====
  draw.content((DX(15.7) * u, -DY(4.52) * u), anchor: "center", text(size: 13pt, style: "italic", weight: "bold", fill: rgb("#111111"))[leaders])
  draw.content((DX(-2.55) * u, -DY(2.54) * u), anchor: "center", text(size: 13pt, style: "italic", weight: "bold", fill: rgb("#111111"))[coordinators])
  draw.content((DX(-0.82) * u, -DY(1.12) * u), anchor: "center", text(size: 13pt, style: "italic", weight: "bold", fill: rgb("#111111"))[isolates])
})
