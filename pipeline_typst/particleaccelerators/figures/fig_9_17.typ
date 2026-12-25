// 图 9.14  接近第三个整数共振的水平相空间（X', X）：三角形分界线与静电隔膜引出
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 8.14cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt)
#let W = 887
#let H = 555
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2222b0")
// 绘图区
#let x0 = 98
#let x1 = 878
#let y0 = 5
#let y1 = 532
#let X(xv) = x0 + (xv + 0.045) / 0.10 * (x1 - x0) // X: -0.045..0.055
#let Y(yv) = y1 - (yv + 0.003) / 0.007 * (y1 - y0)  // X': -0.003..0.004
// 折线（数据点显式列出）
#let curve(pts, dash: "dashed", th: 0.7pt) = draw.line(..pts.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: (paint: blue, thickness: th, dash: dash))
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  // 坐标轴（X'=0 水平线、X=0 垂直线）
  let yz = Y(0)
  let xz = X(0)
  draw.line(P(x0, yz), P(x1, yz), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(xz, y0), P(xz, y1), stroke: (paint: black, thickness: 0.8pt))
  // 刻度
  for v in (-0.02, 0.0, 0.02, 0.04) {
    draw.line(P(X(v), y1), P(X(v), y1 + 7), stroke: 0.6pt)
    draw.content(P(X(v), y1 + 22), anchor: "center", text(9pt)[#v])
  }
  for v in (-0.002, -0.001, 0.0, 0.001, 0.002, 0.003) {
    draw.line(P(x0, Y(v)), P(x0 - 6, Y(v)), stroke: 0.6pt)
    draw.content(P(x0 - 10, Y(v)), anchor: "east", text(8.5pt)[#v])
  }
  // 小刻度
  for k in range(14) {
    let xv = -0.04 + k * 0.005
    draw.line(P(X(xv), y1), P(X(xv), y1 - 4), stroke: 0.4pt)
  }
  for k in range(14) {
    let yv = -0.0028 + k * 0.0005
    draw.line(P(x0, Y(yv)), P(x0 + 4, Y(yv)), stroke: 0.4pt)
  }
  // 轴标题
  draw.content(P(40, 132), anchor: "center", text(11pt, weight: "bold")[$X'$])
  draw.content(P(10, 160), anchor: "west", text(10pt, weight: "bold")[(rad)])
  draw.content(P(815, 482), anchor: "center", text(11pt, weight: "bold")[$X$])
  draw.content(P(845, 482), anchor: "center", text(10.5pt, weight: "bold")[(m)])
  // 隔膜竖线（X≈0.034）
  draw.line(P(X(0.034), y0), P(X(0.034), y1), stroke: (paint: black, thickness: 0.8pt))
  // SEPARATUM 竖排文字
  for (k, ch) in ("SEPARATUM").clusters().enumerate() {
    draw.content(P(810, 30 + k * 26), anchor: "center", text(10pt, weight: "bold")[#ch])
  }
  // 注释文字
  draw.content(P(80, 190), anchor: "west", text(10pt, weight: "bold")[分界线])
  draw.line(P(198, 168), P(272, 228), stroke: (paint: black, thickness: 0.6pt))
  draw.content(P(750, 196), anchor: "east", text(9.5pt, weight: "bold")[Electric\
    磁场\
    区域,\
    通道\
    入口])
  // ---- 轨道族（三阶共振分界线：三角形及其外卷绕分支）----
  // 外边界大环（从左上绕到右下）
  curve(((-0.045, 0.0034), (-0.036, 0.0032), (-0.026, 0.0027), (-0.018, 0.0021), (-0.010, 0.0015),
    (-0.003, 0.0009), (0.004, 0.00055), (0.012, 0.00035), (0.022, 0.00022), (0.034, 0.00012),
    (0.050, -0.00015), (0.058, -0.00035)), dash: "dashed")
  curve(((-0.045, 0.0031), (-0.035, 0.0029), (-0.024, 0.0024), (-0.014, 0.0018), (-0.006, 0.0011),
    (-0.001, 0.00055), (0.004, 0.0002), (0.012, 0.00005), (0.024, -0.00008), (0.040, -0.00025),
    (0.058, -0.0009)), dash: "dashed")
  // 内侧闭合三角形分界线（顶点约 (-0.020,0.002) / (0.004,0.0014) / (-0.005,-0.0005)?）
  curve(((-0.020, 0.0019), (-0.014, 0.0012), (-0.008, 0.0005), (-0.002, 0.00015), (0.004, 0.0007),
    (0.001, 0.0011), (-0.006, 0.0010), (-0.011, 0.0005), (-0.013, -0.0004), (-0.014, -0.0013),
    (-0.012, -0.0020), (-0.007, -0.0023), (-0.003, -0.0020), (0.000, -0.0014), (0.003, -0.0007),
    (0.007, -0.0003), (0.014, -0.00025), (0.030, -0.00028), (0.050, -0.0005)), dash: "dashed")
  // 第二支：从左上到右上的弓形轨道
  curve(((-0.030, 0.0020), (-0.022, 0.0015), (-0.014, 0.0011), (-0.006, 0.0007), (0.002, 0.00035),
    (0.012, 0.00004), (0.024, -0.00015), (0.040, -0.00035), (0.058, -0.0006)), dash: "dashed")
  // 中心附近的闭合小环（稳定区）
  curve(((-0.012, 0.0016), (-0.008, 0.0010), (-0.003, 0.0004), (0.002, 0.0002), (0.007, 0.0005),
    (0.004, 0.0010), (-0.002, 0.0012), (-0.012, 0.0016)), dash: "solid")
  // 大振幅轨道（右侧大回环）
  curve(((0.004, 0.0008), (0.001, 0.0002), (0.001, -0.0005), (0.006, -0.0010), (0.020, -0.0011),
    (0.040, -0.0011), (0.056, -0.0010), (0.056, -0.0008), (0.030, -0.0007), (0.012, -0.0006),
    (0.004, -0.0003), (0.004, 0.0002)), dash: "solid")
})
