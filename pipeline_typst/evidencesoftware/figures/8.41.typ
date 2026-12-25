// =====================================================================
// 图 8.41 —— 数据中的预期模式（“怎么回事，博士？”——由 y1–y7 方程画出的兔子）
// 原图：figures/8.41.png（2074×918，取左侧 749×560 的曲线图部分）
// 左侧坐标 -4..4 × -3..3 上的棕色曲线，由正文中 y1–y7 方程解析计算得到。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 749
#let H = 560
#let wcm = 10.0
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let BR = rgb("#8B5A2B")

// 数据范围与像素映射（x∈[-4.5,4.5]，y∈[-3.3,3.3]）
#let xmin = -4.5
#let xmax = 4.5
#let ymin = -3.3
#let ymax = 3.3
#let X(x) = 68 + (x - xmin) / (xmax - xmin) * (690 - 68)
#let Y(y) = 500 - (y - ymin) / (ymax - ymin) * (500 - 36)

// 逐段绘制；越出绘图区间的点自动断开（避免 tan 渐近线拉飞）
#let plot-poly(xs, ys) = {
  let prev = none
  for i in range(xs.len()) {
    let yy = ys.at(i)
    let cur = if yy > ymin and yy < ymax { (X(xs.at(i)), Y(yy)) } else { none }
    if cur != none and prev != none {
      draw.line(P(prev.at(0), prev.at(1)), P(cur.at(0), cur.at(1)), stroke: 1.2pt + BR)
    }
    prev = cur
  }
}

// 在 [a,b] 上均匀取 n+1 个点
#let linspace(a, b, n) = range(n + 1).map(i => a + (b - a) * i / n)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = X(xmin)
  let x1 = X(xmax)
  let y0 = Y(ymin)
  let y1 = Y(ymax)

  // y1 = c(1,-0.7,0.5) sqrt(c(1.3,2,0.3)^2 - x^2) - c(0.6,1.5,1.75)
  let a1 = (1.0, -0.7, 0.5)
  let b1 = (1.3, 2.0, 0.3)
  let d1 = (0.6, 1.5, 1.75)
  for k in range(3) {
    let xs = linspace(-b1.at(k), b1.at(k), 160)
    let ys = xs.map(x => a1.at(k) * calc.sqrt(calc.max(0, b1.at(k) * b1.at(k) - x * x)) - d1.at(k))
    plot-poly(xs, ys)
  }

  // y2 = (0.6 sqrt(4 - x^2) - 1.5) / (1.3 <= |x|)
  for s in (-1, 1) {
    let xs = linspace(1.3, 2.0, 60).map(v => s * v)
    let ys = xs.map(x => 0.6 * calc.sqrt(calc.max(0, 4 - x * x)) - 1.5)
    plot-poly(xs, ys)
  }

  // y3 = c(1,-1,1,-1,-1) sqrt(c(0.4,0.4,0.1,0.1,0.8)^2 - (|x| - c(0.5,0.5,0.4,0.4,0.3))^2) - c(0.6,0.6,0.6,0.6,1.5)
  let a3 = (1.0, -1.0, 1.0, -1.0, -1.0)
  let b3 = (0.4, 0.4, 0.1, 0.1, 0.8)
  let e3 = (0.5, 0.5, 0.4, 0.4, 0.3)
  let f3 = (0.6, 0.6, 0.6, 0.6, 1.5)
  for k in range(5) {
    let lo = calc.max(0, e3.at(k) - b3.at(k))
    let hi = e3.at(k) + b3.at(k)
    for s in (-1, 1) {
      let xs = linspace(lo, hi, 80).map(v => s * v)
      let ys = xs.map(x => a3.at(k) * calc.sqrt(calc.max(0, b3.at(k) * b3.at(k) - (calc.abs(x) - e3.at(k)) * (calc.abs(x) - e3.at(k)))) - f3.at(k))
      plot-poly(xs, ys)
    }
  }

  // y4 = [c(0.5,0.5,1,0.75) tan((pi/c(4,5,4,5))(|x| - c(1.2,3,1.2,3))) + c(-0.1,3.05,0,2.6)]
  //      / [c(1.2,0.8,1.2,1) <= |x| <= c(3,3,2.7,2.7)]
  let a4 = (0.5, 0.5, 1.0, 0.75)
  let div4 = (4.0, 5.0, 4.0, 5.0)
  let sh4 = (1.2, 3.0, 1.2, 3.0)
  let off4 = (-0.1, 3.05, 0.0, 2.6)
  let lo4 = (1.2, 0.8, 1.2, 1.0)
  let hi4 = (3.0, 3.0, 2.7, 2.7)
  for k in range(4) {
    for s in (-1, 1) {
      let xs = linspace(lo4.at(k), hi4.at(k), 200).map(v => s * v)
      let ys = xs.map(x => a4.at(k) * calc.tan((calc.pi / div4.at(k)) * (calc.abs(x) - sh4.at(k))) + off4.at(k))
      plot-poly(xs, ys)
    }
  }

  // y5 = (1.5 sqrt(x^2 + 0.04) + x^2 - 2.4) / (|x| <= 0.3)
  let xs5 = linspace(-0.3, 0.3, 80)
  plot-poly(xs5, xs5.map(x => 1.5 * calc.sqrt(x * x + 0.04) + x * x - 2.4))

  // y6 = (2||x| - 0.1| + 2||x| - 0.3| - 3.1) / (|x| <= 0.4)
  let xs6 = linspace(-0.4, 0.4, 80)
  plot-poly(xs6, xs6.map(x => 2 * calc.abs(calc.abs(x) - 0.1) + 2 * calc.abs(calc.abs(x) - 0.3) - 3.1))

  // y7 = (-0.3(|x| - c(1.6,1,0.4))^2 - c(1.6,1.9,2.1)) / [c(0.9,0.7,0.6) <= |x| <= c(2.6,2.3,2)]
  let e7 = (1.6, 1.0, 0.4)
  let f7 = (1.6, 1.9, 2.1)
  let lo7 = (0.9, 0.7, 0.6)
  let hi7 = (2.6, 2.3, 2.0)
  for k in range(3) {
    for s in (-1, 1) {
      let xs = linspace(lo7.at(k), hi7.at(k), 80).map(v => s * v)
      let ys = xs.map(x => -0.3 * (calc.abs(x) - e7.at(k)) * (calc.abs(x) - e7.at(k)) - f7.at(k))
      plot-poly(xs, ys)
    }
  }

  // 坐标轴与刻度
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.8pt + K)
  draw.line(P(x0, y0), P(x1, y0), stroke: 0.8pt + K)
  for i in range(-4, 5) {
    let xx = X(i)
    draw.line(P(xx, y0), P(xx, y0 - 5), stroke: 0.6pt + K)
    draw.content(P(xx, y0 + 15), text(size: 7pt)[#i])
  }
  for i in range(-3, 4) {
    let yy = Y(i)
    draw.line(P(x0, yy), P(x0 + 5, yy), stroke: 0.6pt + K)
    draw.content(P(x0 - 6, yy), anchor: "east", text(size: 7pt)[#i])
  }
})
