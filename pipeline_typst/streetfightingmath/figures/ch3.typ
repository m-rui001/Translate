// ============================================================
//  第 3 章插图：归并、积分、导数与单摆
//  全部用 CeTZ 0.5.3 重绘
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#let ink = luma(38)
#let soft = luma(120)
#let accent = rgb("#1f4e79")
#let shade = rgb("#dfe9f4")
#let bg = rgb("#f2f6fa")

// 带箭头的直角坐标轴
#let xy-axes(xmax, ymax, xticks: (), yticks: (), xlabel: none, ylabel: none) = {
  set-style(stroke: (paint: ink, thickness: 0.7pt))
  line((0, 0), (xmax + 0.28, 0), mark: (end: ">"))
  line((0, 0), (0, ymax + 0.28), mark: (end: ">"))
  set-style(stroke: (paint: soft, thickness: 0.45pt))
  for (x, lab) in xticks {
    line((x, 0), (x, -0.08))
    set-style(stroke: none)
    content((x, -0.24), lab)
    set-style(stroke: (paint: soft, thickness: 0.45pt))
  }
  for (y, lab) in yticks {
    line((-0.08, y), (0, y))
    set-style(stroke: none)
    content((-0.18, y), lab, anchor: "east")
    set-style(stroke: (paint: soft, thickness: 0.45pt))
  }
  set-style(stroke: none)
  if xlabel != none { content((xmax + 0.3, -0.08), xlabel, anchor: "west") }
  if ylabel != none { content((0.08, ymax + 0.2), ylabel, anchor: "south-west") }
}

// 采样函数曲线
#let plot-fn(f, a, b, n: 80) = {
  let pts = range(0, n + 1).map(i => {
    let x = a + (b - a) * i / n
    (x, f(x))
  })
  line(..pts)
}

// ---------- 3.1 人口曲线 ----------
// 坐标换算：横轴年龄按 0.095 cm/岁，纵轴人口按 0.72 cm/百万；避免画布自然宽度超出页面
#let census-fig() = canvas(length: 1cm, {
  let sx = 0.095
  let sy = 0.72
  let tx(t) = t * sx
  let ty(v) = v * sy
  let f(t) = calc.max(1.25, 3.88 - 2.35 / (1 + calc.exp(-(t - 34) / 6.5)) + 0.16 * calc.sin(t * 0.85) + 0.09 * calc.sin(t * 2.05 + 0.7))
  set-style(stroke: (paint: ink, thickness: 0.7pt))
  line((0, 0), (tx(58), 0), mark: (end: ">"))
  line((0, 0), (0, ty(5.1)), mark: (end: ">"))
  set-style(stroke: (paint: soft, thickness: 0.45pt))
  for x in (0, 50) {
    line((tx(x), 0), (tx(x), -0.08))
    set-style(stroke: none)
    content((tx(x), -0.26), [$#x$])
    set-style(stroke: (paint: soft, thickness: 0.45pt))
  }
  for y in (4,) {
    line((-0.08, ty(y)), (0, ty(y)))
    set-style(stroke: none)
    content((-0.16, ty(y)), [$#y$], anchor: "east")
    set-style(stroke: (paint: soft, thickness: 0.45pt))
  }
  set-style(stroke: (paint: accent, thickness: 1.05pt))
  let pts = range(0, 111).map(i => {
    let t = 55 * i / 110
    (tx(t), ty(f(t)))
  })
  line(..pts)
  set-style(stroke: none)
  content((tx(35), ty(4.55)), [$N(t)$])
  content((tx(58) + 0.10, -0.06), [$t$（岁）], anchor: "west")
  content((-0.36, ty(2.3)), [×$10^6$/年], anchor: "east", angle: 90deg)
})

// ---------- 3.1 归并人口 ----------
#let lumped-population-fig() = canvas(length: 1cm, {
  let sx = 0.08
  let sy = 0.72
  let tx(t) = t * sx
  let ty(v) = v * sy
  let f(t) = calc.max(1.2, 3.85 - 2.35 / (1 + calc.exp(-(t - 36) / 7)) + 0.14 * calc.sin(t * 0.80 + 0.4) + 0.08 * calc.sin(t * 1.9 + 1.0))
  set-style(stroke: (paint: ink, thickness: 0.7pt))
  line((0, 0), (tx(80), 0), mark: (end: ">"))
  line((0, 0), (0, ty(5.1)), mark: (end: ">"))
  set-style(stroke: (paint: soft, thickness: 0.45pt))
  for x in (0, 50) {
    line((tx(x), 0), (tx(x), -0.08))
    set-style(stroke: none)
    content((tx(x), -0.26), [$#x$])
    set-style(stroke: (paint: soft, thickness: 0.45pt))
  }
  for y in (4,) {
    line((-0.08, ty(y)), (0, ty(y)))
    set-style(stroke: none)
    content((-0.16, ty(y)), [$#y$], anchor: "east")
    set-style(stroke: (paint: soft, thickness: 0.45pt))
  }
  // 原始普查曲线（灰色）
  set-style(stroke: (paint: soft, thickness: 0.8pt))
  line(..range(0, 121).map(i => {
    let t = 75 * i / 120
    (tx(t), ty(f(t)))
  }))
  // 归并矩形
  set-style(stroke: (paint: accent, thickness: 0.85pt), fill: shade.transparentize(25%))
  rect((0, 0), (tx(75), ty(4)))
  // 婴儿区间 0--2 岁
  set-style(fill: accent.transparentize(45%), stroke: none)
  rect((0, 0), (tx(2.2), ty(4)))
  set-style(stroke: none)
  content((tx(40), ty(4.55)), [归并矩形])
  content((tx(38), ty(2.0)), text(fill: luma(80), [普查数据]))
  content((tx(2.2), ty(4.22)), [婴儿], anchor: "south-west")
  content((tx(80) + 0.08, -0.06), [年龄（岁）], anchor: "west")
  content((-0.36, ty(2.3)), [×$10^6$/年], anchor: "east", angle: 90deg)
})

// ---------- 3.2.1 指数衰减 ----------
#let exp-plot() = canvas(length: 1cm, {
  xy-axes(3.6, 1.25, xticks: ((1, [$1$]),), yticks: ((1, [$1$]),), xlabel: [$t$])
  set-style(stroke: (paint: accent, thickness: 1.05pt))
  plot-fn(x => calc.exp(-x), 0, 3.45, n: 90)
  set-style(stroke: (paint: soft, thickness: 0.55pt, dash: (2.5pt, 2pt)))
  line((1, 0), (1, calc.exp(-1)))
  line((0, calc.exp(-1)), (1, calc.exp(-1)))
  set-style(stroke: none)
  content((1.55, 0.72), [$e^(-t)$])
  content((1.13, 0.16), [$1/e$], anchor: "west")
})

// ---------- 3.2.1 高斯归并 ----------
#let gauss-lump-fig() = canvas(length: 1cm, {
  xy-axes(2.05, 1.3, xticks: ((-1, [$-1$]), (1, [$1$])), yticks: ((1, [$1$]),), xlabel: [$x$])
  // 归并矩形
  set-style(stroke: (paint: accent, thickness: 0.75pt), fill: shade.transparentize(20%))
  rect((-1, 0), (1, 1))
  set-style(stroke: (paint: accent, thickness: 1.0pt), fill: none)
  plot-fn(x => calc.exp(-x * x), -1.95, 1.95, n: 100)
  set-style(stroke: none)
  content((-0.82, 0.16), [归并], anchor: "west")
  content((1.12, 0.62), [$e^(-x^2)$], anchor: "west")
})

// ---------- 3.2.2 FWHM ----------
#let fwhm-gauss() = canvas(length: 1cm, {
  let xh = calc.sqrt(calc.ln(2))
  xy-axes(2.05, 1.3, xticks: ((1, [$1$]),), yticks: ((1, [$1$]),), xlabel: [$x$])
  set-style(stroke: (paint: accent, thickness: 1.05pt))
  plot-fn(x => calc.exp(-x * x), -1.95, 1.95, n: 100)
  set-style(stroke: (paint: soft, thickness: 0.6pt, dash: (2.5pt, 2pt)))
  line((-1.7, 0.5), (1.7, 0.5))
  line((-xh, 0), (-xh, 0.5))
  line((xh, 0), (xh, 0.5))
  set-style(stroke: (paint: ink, thickness: 0.65pt))
  line((-xh, -0.15), (xh, -0.15), mark: (start: ">", end: ">"))
  set-style(stroke: none)
  content((0, -0.42), [半高全宽 $= 2 sqrt(ln 2)$])
  content((-xh - 0.05, 0.72), [$e^(-x^2)$], anchor: "east")
})

// ---------- 3.2.3 斯特林被积函数族 ----------
#let stirling-curves() = canvas(length: 1cm, {
  xy-axes(8.6, 1.75, xticks: ((1, [$1$]), (2, [$2$]), (3, [$3$])), xlabel: [$t$])
  set-style(stroke: (paint: luma(110), thickness: 0.75pt))
  plot-fn(t => t * calc.exp(-t) * 4, 0, 7.5, n: 80)
  set-style(stroke: (paint: accent, thickness: 0.9pt))
  plot-fn(t => t * t * calc.exp(-t) * 4, 0, 7.5, n: 80)
  set-style(stroke: (paint: ink, thickness: 1.0pt))
  plot-fn(t => t * t * t * calc.exp(-t) * 4 / 2, 0, 8.2, n: 100)
  set-style(stroke: none)
  content((4.2, 0.52), [$t e^(-t)$])
  content((5.1, 1.02), [$t^2 e^(-t)$])
  content((5.0, 1.63), [$t^3 e^(-t)$])
  // 峰位置辅助线
  set-style(stroke: (paint: soft, thickness: 0.45pt, dash: ("dot", 1.8pt)))
  line((1, 0), (1, 0.76))
  line((2, 0), (2, 1.05))
  line((3, 0), (3, 1.55))
})

// ---------- 3.2.3 归并矩形 ----------
#let stirling-rect() = canvas(length: 1cm, {
  // 曲线 t^n e^-t（取 n=3，缩放显示）
  let f(t) = (t / 3) * (t / 3) * (t / 3) * calc.exp(3 - t)
  xy-axes(6.2, 1.55, xticks: ((3, [$n$]),), yticks: ((1, [$n^n/e^n$]),), xlabel: [$t$])
  set-style(stroke: (paint: accent, thickness: 1.05pt))
  plot-fn(f, 0, 6.0, n: 100)
  // 矩形：宽 2Δt，高 1
  let dt = 0.55
  set-style(stroke: (paint: ink, thickness: 0.7pt), fill: shade.transparentize(30%))
  rect((3 - dt, 0), (3 + dt, 1))
  set-style(stroke: (paint: ink, thickness: 0.6pt))
  line((3 - dt, -0.16), (3 + dt, -0.16), mark: (start: ">", end: ">"))
  set-style(stroke: none)
  content((3, -0.48), [$2 Delta t$])
  content((3 + dt + 0.1, 0.68), [$t^n e^(-t)$], anchor: "west")
})

// ---------- 3.3.1 割线近似 ----------
#let secant-fig() = canvas(length: 1cm, {
  let f(x) = x * x
  xy-axes(2.25, 2.4, xticks: ((1, [$x$]),), xlabel: [$x$])
  set-style(stroke: (paint: luma(60), thickness: 0.9pt))
  plot-fn(f, 0, 1.52, n: 60)
  // 原点割线 (0,0) -> (1,1)
  set-style(stroke: (paint: accent, thickness: 0.9pt))
  line((0, 0), (1, 1))
  // 切线：经过 (1,1)，斜率 2
  set-style(stroke: (paint: ink, thickness: 0.9pt, dash: (3pt, 2pt)))
  line((0.35, 0.7), (1.48, 2.96 - 0.7))
  set-style(fill: ink, stroke: none)
  circle((1, 1), radius: 0.045)
  content((0.33, 0.68), [割线], anchor: "east")
  content((1.42, 1.62), [切线], anchor: "west")
  content((1.15, 1.38), [$x^2$], anchor: "west")
})

// ---------- 3.3.2 平移与割线 ----------
#let parabola-shift() = canvas(length: 1cm, {
  let f(x) = x * x + 0.35
  xy-axes(2.3, 2.55, xticks: ((1, [$x$]),), xlabel: [$x$])
  set-style(stroke: (paint: accent, thickness: 1.0pt))
  plot-fn(f, 0, 1.48, n: 60)
  // x=0 割线：从 (0,f(0)) 到 (1.2,f(1.2))
  set-style(stroke: (paint: luma(100), thickness: 0.85pt))
  line((0, f(0)), (1.18, f(1.18)))
  // 在 x=1 处的切线（与原图一样，割线与切线平行）
  let m = 2 * 1.15
  set-style(stroke: (paint: ink, thickness: 0.85pt))
  line((0.65, f(1.15) - m * 0.5), (1.62, f(1.15) + m * 0.47))
  set-style(fill: ink, stroke: none)
  circle((0, f(0)), radius: 0.045)
  circle((1.15, f(1.15)), radius: 0.045)
  content((1.28, 2.48), [$x^2 + C$], anchor: "west")
  content((1.42, 1.72), [切线], anchor: "west")
  content((1.3, 1.38), [$x = 0$ 割线], anchor: "west")
})

// ---------- 3.3.3 余弦的割线 ----------
#let cos-secants() = canvas(length: 1cm, {
  let f(x) = calc.cos(x)
  xy-axes(6.9, 1.25, xticks: ((calc.pi, [$pi$]), (2 * calc.pi, [$2 pi$])), yticks: ((1, [$1$]), (-1, [$-1$])), xlabel: [$x$])
  set-style(stroke: (paint: accent, thickness: 1.0pt))
  plot-fn(f, 0, 6.6, n: 120)
  // 原点割线：从 (0,0) 到 (3π/2,0)，即 x 轴本身
  set-style(stroke: (paint: ink, thickness: 0.75pt))
  line((0, 0), (4.9, 0))
  // x=0 割线：从 (0,1) 到 (3π/2,0)
  set-style(stroke: (paint: luma(80), thickness: 0.8pt))
  line((0, 1), (1.5 * calc.pi, 0))
  set-style(fill: ink, stroke: none)
  circle((0, 1), radius: 0.05)
  circle((2 * calc.pi, 1), radius: 0.05)
  circle((1.5 * calc.pi, 0), radius: 0.05)
  content((-0.15, 1.05), [$(0,1)$], anchor: "east")
  content((2 * calc.pi + 0.1, 1.06), [$(2 pi, 1)$], anchor: "west")
  content((1.5 * calc.pi - 0.12, -0.22), [$(3 pi\/2, 0)$], anchor: "north-east")
  content((4.68, 0.14), [$x$ 轴 = 原点割线], anchor: "north-west")
  content((1.3, 0.55), [$x = 0$ 割线])
  content((5.45, 0.68), [$cos x$])
})

// ---------- 3.3.3 余弦显著变化 ----------
#let cos-points() = canvas(length: 1cm, {
  let x0 = 1.5 * calc.pi
  let f(x) = calc.cos(x)
  // 以 x0 为原点的局部坐标轴
  translate((-x0, 0))
  let xa = x0
  set-style(stroke: (paint: ink, thickness: 0.7pt))
  line((xa - 0.25, 0), (xa + 0.95, 0), mark: (end: ">"))
  line((xa, 0), (xa, 1.25), mark: (end: ">"))
  set-style(stroke: (paint: accent, thickness: 1.05pt))
  plot-fn(f, x0 - 0.25, x0 + 0.9, n: 70)
  set-style(stroke: (paint: ink, thickness: 0.8pt))
  line((x0, 0), (x0 + calc.pi / 6, 0.5))
  // 点与坐标标签
  set-style(fill: ink, stroke: none)
  circle((x0, 0), radius: 0.048)
  circle((x0 + calc.pi / 6, 0.5), radius: 0.048)
  circle((2 * calc.pi, 1), radius: 0.048)
  content((x0 + 0.05, -0.2), [$(3 pi\/2, 0)$], anchor: "north-west")
  content((x0 + calc.pi / 6 + 0.05, 0.43), [$(5 pi\/3, 1\/2)$], anchor: "north-west")
  content((2 * calc.pi + 0.04, 0.9), [$(2 pi, 1)$], anchor: "west")
  content((x0 + 0.62, 0.68), [$cos x$])
  // 标注 Δx 与 Δf
  set-style(stroke: (paint: soft, thickness: 0.5pt, dash: ("dot", 1.8pt)))
  line((x0 + calc.pi / 6, 0), (x0 + calc.pi / 6, 0.5))
  line((x0, 0.5), (x0 + calc.pi / 6, 0.5))
  set-style(stroke: none)
  content((x0 + 0.27, 0.42), [$Delta x = pi\/6$], anchor: "south")
  content((x0 - 0.04, 0.27), [$Delta f = 1\/2$], anchor: "east")
})

// ---------- 3.4.1 弹簧–质量系统 ----------
#let spring-mass() = canvas(length: 1cm, {
  // 墙
  set-style(stroke: (paint: ink, thickness: 1.0pt))
  line((-2.4, -0.58), (-2.4, 0.58))
  set-style(stroke: (paint: soft, thickness: 0.6pt))
  for y in range(0, 8) {
    let yy = -0.58 + y * 0.16
    line((-2.4, yy + 0.08), (-2.56, yy))
  }
  // 弹簧（折线）
  set-style(stroke: (paint: ink, thickness: 0.85pt))
  let n = 7
  let pts = ((-2.4, 0),)
  for i in range(0, n) {
    let x = -2.5 + (i + 0.5) * (1.45 / n)
    let y = if calc.rem(i, 2) == 0 { 0.22 } else { -0.22 }
    pts.push((x, y))
  }
  pts.push((-0.98, 0))
  line(..pts)
  // 物块
  set-style(stroke: (paint: ink, thickness: 0.95pt), fill: bg)
  rect((-0.98, -0.38), (0.0, 0.38))
  set-style(stroke: none)
  content((-0.49, 0.0), [$m$])
  content((-1.68, 0.38), [$k$])
  // 初始位移 x0
  set-style(stroke: (paint: accent, thickness: 0.8pt))
  line((0.18, 0), (1.25, 0), mark: (end: ">"))
  set-style(stroke: (paint: soft, thickness: 0.5pt, dash: ("dot", 2pt)))
  line((0, -0.58), (0, 0.62))
  set-style(stroke: none)
  content((0.62, 0.18), [$x_0$])
  content((0, -0.76), [$x = 0$])
})

// ---------- 3.5 单位圆 ----------
#let unit-circle-sin() = canvas(length: 2.1cm, {
  set-style(stroke: (paint: ink, thickness: 0.85pt))
  arc((0, 0), start: 0deg, stop: 90deg, radius: 1.0, anchor: "origin")
  line((0, 0), (1.0, 0))
  set-style(stroke: (paint: soft, thickness: 0.5pt))
  line((0, 0), (0, 1.05))
  // 角度 theta
  let th = 52deg
  set-style(stroke: (paint: ink, thickness: 0.85pt))
  line((0, 0), (calc.cos(th), calc.sin(th)))
  set-style(stroke: (paint: accent, thickness: 0.9pt))
  line((calc.cos(th), 0), (calc.cos(th), calc.sin(th)))
  set-style(stroke: (paint: luma(70), thickness: 0.6pt))
  arc((0, 0), start: 0deg, stop: th, radius: 0.48, anchor: "origin")
  set-style(stroke: none)
  content((0.36, 0.14), [$theta$])
  content((calc.cos(th) + 0.08, calc.sin(th) / 2), [$sin theta$], anchor: "west")
  content((0.30, 0.58), [$1$], anchor: "east")
  content((0.05, 1.20), [单位圆], anchor: "west")
})

// ---------- 3.5 单摆 ----------
#let pendulum-fig() = canvas(length: 1cm, {
  // 天花板与支点
  set-style(stroke: (paint: ink, thickness: 0.9pt))
  line((-0.8, 1.55), (0.8, 1.55))
  set-style(stroke: (paint: soft, thickness: 0.5pt))
  for x in range(0, 5) { line((-0.8 + x * 0.4, 1.55), (-0.9 + x * 0.4, 1.68)) }
  set-style(fill: ink, stroke: none)
  circle((0, 1.5), radius: 0.05)
  // 竖直参考线
  set-style(stroke: (paint: soft, thickness: 0.55pt, dash: (2.5pt, 2pt)))
  line((0, 1.5), (0, 0.0))
  // 摆线与摆锤
  let th = 31deg
  let L = 1.55
  let bx = L * calc.sin(th)
  let by = 1.5 - L * calc.cos(th)
  set-style(stroke: (paint: ink, thickness: 0.9pt))
  line((0, 1.5), (bx, by))
  set-style(fill: accent, stroke: none)
  circle((bx, by), radius: 0.13)
  content((bx + 0.18, by - 0.02), [$m$], anchor: "west")
  // 角度弧
  set-style(stroke: (paint: luma(70), thickness: 0.6pt))
  arc((0, 1.5), start: 270deg, stop: 270deg + th, radius: 0.6, anchor: "origin")
  set-style(stroke: none)
  content((0.17, 0.62), [$theta$])
  content((0.22, 1.28), [$l$])
})

// ---------- 3.5.1 圆锥摆 ----------
#let conical-pendulum() = canvas(length: 1cm, {
  set-style(stroke: (paint: ink, thickness: 0.9pt))
  line((-0.8, 1.55), (0.8, 1.55))
  set-style(fill: ink, stroke: none)
  circle((0, 1.5), radius: 0.055)
  // 竖直轴与旋转半径
  set-style(stroke: (paint: soft, thickness: 0.55pt, dash: (2.5pt, 2pt)))
  line((0, 1.5), (0, 0.35))
  let r = 0.72
  let yb = 0.35
  set-style(stroke: (paint: accent, thickness: 0.8pt))
  line((0, 1.5), (r, yb))
  // 水平圆（透视椭圆）
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: none)
  circle((0, yb), radius: (r, 0.2))
  set-style(fill: accent, stroke: none)
  circle((r, yb), radius: 0.09)
  content((r + 0.12, yb - 0.02), [$m$], anchor: "west")
  content((0.42, 1.12), [$l$], anchor: "west")
  // 夹角弧
  set-style(stroke: (paint: luma(70), thickness: 0.6pt))
  arc((0, 1.5), start: 270deg, stop: 270deg + calc.atan2(r, 1.5 - yb), radius: 0.55, anchor: "origin")
  set-style(stroke: none)
  content((0.14, 0.75), [$theta$])
})

// ---------- 3.5.3 h(theta0) 单调增长猜想 ----------
#let h-small-angle() = canvas(length: 1cm, {
  xy-axes(3.5, 2.65, xticks: ((calc.pi, [$pi$]),), yticks: ((1, [$1$]),), xlabel: [$theta_0$], ylabel: [$h$])
  set-style(stroke: (paint: accent, thickness: 1.0pt))
  let pts = range(0, 101).map(i => {
    let th = (calc.pi - 0.035) * i / 100
    let h = 1 / (1 + 0.12 * th * th + 0.012 * th * th * th * th)
    (th, h)
  })
  line(..pts)
  set-style(stroke: (paint: soft, thickness: 0.5pt, dash: ("dot", 2pt)))
  line((calc.pi, 0), (calc.pi, 2.7))
  set-style(stroke: none)
  content((1.9, 1.85), [$h(theta_0)$])
})

// ---------- 3.5.3 零振幅处斜率 A/B ----------
#let h-slope() = canvas(length: 1cm, {
  xy-axes(2.1, 1.9, xticks: ((0, [$0$]),), yticks: ((1, [$1$]),), xlabel: [$theta_0$], ylabel: [$h$])
  set-style(stroke: (paint: ink, thickness: 0.85pt))
  plot-fn(th => 1 + 0.05 * th * th, 0, 1.75, n: 50)
  set-style(stroke: (paint: accent, thickness: 0.95pt))
  plot-fn(th => 1 + 0.3 * th, 0, 1.6, n: 50)
  set-style(stroke: none)
  content((1.64, 1.22), [$A$], anchor: "west")
  content((1.45, 1.64), [$B$], anchor: "west")
})

// ---------- 3.5.4 f(theta) 与两种极端归并 ----------
#let f-nonlinear() = canvas(length: 1cm, {
  xy-axes(3.4, 1.25, xticks: ((calc.pi, [$theta_0$]),), yticks: ((1, [$1$]),), xlabel: [$theta$], ylabel: [$f(theta)$])
  set-style(stroke: (paint: accent, thickness: 1.0pt))
  plot-fn(th => if th == 0 { 1 } else { calc.sin(th) / th }, 0, calc.pi, n: 100)
  set-style(stroke: none)
  content((2.45, 0.68), [$sin theta \/ theta$])
})

#let f-lumped() = canvas(length: 1cm, {
  // 上图：以 f(0) 代替
  let draw-panel(yoff, level, label) = group({
    translate((0, yoff))
    set-style(stroke: (paint: ink, thickness: 0.7pt))
    line((0, 0), (3.4, 0), mark: (end: ">"))
    line((0, 0), (0, 1.3))
    set-style(stroke: (paint: accent, thickness: 0.95pt))
    plot-fn(th => if th == 0 { 1 } else { calc.sin(th) / th }, 0, calc.pi, n: 100)
    set-style(stroke: (paint: luma(80), thickness: 0.8pt, dash: (2.5pt, 2pt)))
    line((0, level), (calc.pi + 0.15, level))
    set-style(stroke: none)
    content((calc.pi + 0.22, level), label, anchor: "west")
    content((-0.18, 1), [$1$], anchor: "east")
    content((-0.18, 0), [$0$], anchor: "east")
    content((calc.pi, -0.24), [$theta_0$])
  })
  draw-panel(2.1, 1.0, [$f(0)$])
  // 下图：以 f(theta0) 代替
  draw-panel(0.0, 0.78, [$f(theta_0)$])
})

// ---------- 3.5.4 精确 h 与归并近似 ----------
#let exact-h(th) = {
  let c = calc.cos(th / 2)
  let (a, b) = range(6).fold((1.0, c), (s, _) => ((s.at(0) + s.at(1)) / 2, calc.sqrt(s.at(0) * s.at(1))))
  1 / a
}

#let h-comparison() = canvas(length: 1cm, {
  let thmax = calc.pi - 0.10
  xy-axes(3.55, 2.75, xticks: ((calc.pi, [$pi$]),), yticks: ((1, [$1$]),), xlabel: [$theta_0$], ylabel: [$h$])
  // 精确曲线
  set-style(stroke: (paint: ink, thickness: 1.15pt))
  plot-fn(exact-h, 0, thmax, n: 130)
  // 归并近似 f^{-1/2}
  set-style(stroke: (paint: accent, thickness: 1.0pt))
  plot-fn(th => if th == 0 { 1.0 } else { calc.sqrt(th / calc.sin(th)) }, 0, calc.pi - 0.55, n: 100)
  set-style(stroke: (paint: soft, thickness: 0.55pt, dash: ("dot", 2pt)))
  line((calc.pi, 0), (calc.pi, 2.8))
  set-style(stroke: none)
  content((2.18, 2.28), [$h$（精确）], anchor: "west")
  content((1.92, 2.68), [$f^(-1\/2)$], anchor: "west")
})
