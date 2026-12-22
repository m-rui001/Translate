// ============================================================
//  第 4 章插图：图像证明（奇数、AM–GM、对数、平分三角形、级数）
//  全部以 CeTZ 0.5.3 重绘
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#let ink = luma(36)
#let soft = luma(115)
#let accent = rgb("#1f4e79")
#let light = rgb("#eef3f8")
#let mid = rgb("#cfdbe8")
#let dark = rgb("#9fb6cc")
#let panel-fill = rgb("#f4f7fa")

// 基本形状：等边三角形（底边水平，中心在原点）
#let tri-pts(s) = ((-s / 2, 0), (s / 2, 0), (0, s * calc.sqrt(3) / 2))

// 画一个 L 形拼图块（n 阶，含 2n-1 个小方格）
#let l-piece(n, side, dx, dy, label, fill-color) = group({
  translate((dx, dy))
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: fill-color)
  for i in range(0, n) {
    rect((i * side, (n - 1) * side), ((i + 1) * side, n * side))
  }
  for j in range(0, n - 1) {
    rect(((n - 1) * side, j * side), (n * side, (j + 1) * side))
  }
  set-style(stroke: none)
  content((n * side / 2, -0.25), label)
})

// ---------- 4.1 奇数拼图块 ----------
#let odd-pieces() = canvas(length: 1cm, {
  let s = 0.36
  l-piece(1, s, 0.0, 0, [$1$], light)
  l-piece(2, s, 1.1, 0, [$3$], light)
  l-piece(3, s, 2.6, 0, [$5$], light)
  // 每个块下方用短横线强调“奇数”
  set-style(stroke: (paint: soft, thickness: 0.5pt))
  line((0, -0.45), (s, -0.45))
  line((1.1, -0.45), (1.1 + 2 * s, -0.45))
  line((2.6, -0.45), (2.6 + 3 * s, -0.45))
})

// 把若干块拼成 n×n 正方形
#let square-from-odds(n, side, dx, dy) = group({
  translate((dx, dy))
  // 背景网格
  set-style(stroke: (paint: luma(185), thickness: 0.45pt), fill: none)
  for i in range(0, n + 1) {
    line((i * side, 0), (i * side, n * side))
    line((0, i * side), (n * side, i * side))
  }
  // 1 放在左下角
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: rgb("#f7f1e3"))
  rect((0, 0), (side, side))
  // 3 放在 2×2 的其余位置
  if n >= 2 {
    set-style(fill: mid)
    rect((0, side), (side, 2 * side))
    rect((side, side), (2 * side, 2 * side))
    rect((side, 0), (2 * side, side))
    set-style(stroke: none)
    content((side + 0.5 * side, 1.5 * side), [$3$])
  }
  if n >= 3 {
    set-style(stroke: (paint: ink, thickness: 0.75pt), fill: dark)
    for i in range(0, 3) { rect((i * side, 2 * side), ((i + 1) * side, 3 * side)) }
    rect((2 * side, side), (3 * side, 2 * side))
    rect((2 * side, 0), (3 * side, side))
    set-style(stroke: none)
    content((1.5 * side, 2.5 * side), [$5$])
  }
  set-style(stroke: none)
  content((0.5 * side, 0.5 * side), [$1$])
})

#let odd-squares() = canvas(length: 1cm, {
  let s = 0.42
  square-from-odds(2, s, 0.0, 0.0)
  square-from-odds(3, s, 2.4, 0.0)
  // 等号
  content((1.62, 1.1), [$=$])
  // 下方注记
  content((0.42, -0.36), [$S_2 = 2^2$])
  content((3.03, -0.36), [$S_3 = 3^2$])
})

// ---------- 4.2.2 直角三角形与斜边上的高 ----------
#let right-triangle-geometry(show-circle: false, show-similar: false) = {
  // 直角顶点在上方，斜边水平放在 x 轴上
  let a = 1.35
  let b = 2.15
  let h = calc.sqrt(a * b)
  let L = a + b
  let P = (0, 0)
  let Q = (L, 0)
  let T = (a, h)
  // 斜边
  set-style(stroke: (paint: ink, thickness: 0.9pt))
  line(P, Q)
  // 大三角形浅色填充
  set-style(stroke: (paint: ink, thickness: 0.85pt), fill: light)
  line(P, Q, T, close: true)
  // 右侧小三角形（深色）
  set-style(fill: mid, stroke: none)
  line((a, 0), Q, T, close: true)
  set-style(stroke: (paint: ink, thickness: 0.85pt))
  line(P, T)
  line(Q, T)
  // 高
  line((a, 0), T)
  // 直角标记
  set-style(stroke: (paint: ink, thickness: 0.65pt))
  let sz = 0.16
  line((a - sz, 0), (a - sz, sz), (a, sz))
  // 斜边上的直角标记
  let dir = (b / L, -h / L)
  line((a, 0), (a - dir.at(1) * sz, dir.at(0) * sz))
  if show-circle {
    // 以斜边为直径的半圆
    set-style(stroke: (paint: accent, thickness: 0.95pt), fill: none)
    arc((L / 2, 0), start: 0deg, stop: 180deg, radius: L / 2)
    set-style(stroke: (paint: accent, thickness: 0.55pt, dash: ("dot", 2pt)))
    line((L / 2, 0), (a, h))
    set-style(stroke: none)
    content((L / 2 + 0.18, h / 2 + 0.05), [$R = (a+b)\/2$], anchor: "west")
  }
  set-style(stroke: none)
  content((a * 0.48, -0.25), [$a$])
  content((a + b * 0.52, -0.25), [$b$])
  content((a + 0.12, h / 2), [$x$], anchor: "west")
}

#let right-triangle-altitude() = canvas(length: 1cm, {
  right-triangle-geometry(show-circle: false)
})

#let circumscribed-semicircle() = canvas(length: 1cm, {
  right-triangle-geometry(show-circle: true)
})

// ---------- 4.2.2 相似三角形 ----------
#let similar-triangles() = canvas(length: 1cm, {
  // 左侧：大而浅的直角三角形（直角边 a 与 x）
  group({
    translate((-1.30, 0))
    set-style(stroke: (paint: ink, thickness: 0.85pt), fill: light)
    line((0, 0), (2.0, 0), (0, 1.25), close: true)
    set-style(stroke: (paint: ink, thickness: 0.8pt))
    line((0, 0), (0, 1.25))
    set-style(stroke: none)
    content((1.0, -0.25), [$a$])
    content((-0.20, 0.62), [$x$], anchor: "east")
  })
  // 右侧：旋转后的深色小三角形（直角边 x 与 b）
  group({
    translate((0.95, 0))
    set-style(stroke: (paint: ink, thickness: 0.85pt), fill: mid)
    line((0, 0), (1.25, 0), (1.25, 1.85), close: true)
    set-style(stroke: none)
    content((0.62, -0.25), [$x$])
    content((1.42, 0.92), [$b$], anchor: "west")
  })
  // 旋转提示弧
  set-style(stroke: (paint: accent, thickness: 0.7pt))
  arc((0.72, 1.30), start: 200deg, stop: 340deg, radius: 0.28, mark: (end: "stealth", scale: 0.4))
})

// ---------- 4.2.2 外接圆示例 ----------
#let tri-on-circle(angles, radius) = {
  set-style(stroke: (paint: soft, thickness: 0.6pt), fill: none)
  circle((0, 0), radius: radius)
  let pts = angles.map(a => (radius * calc.cos(a), radius * calc.sin(a)))
  set-style(stroke: (paint: ink, thickness: 0.8pt), fill: light)
  line(..pts, close: true)
  set-style(fill: ink, stroke: none)
  for p in pts { circle(p, radius: 0.04) }
}

#let circumcircles() = canvas(length: 1cm, {
  for (x, angles) in ((-2.6, (40deg, 160deg, 265deg)), (0.0, (0deg, 180deg, 90deg)), (2.6, (10deg, 130deg, 200deg))) {
    group({
      translate((x, 0))
      tri-on-circle(angles, 1.0)
    })
  }
})

// ---------- 4.2.3 矩形花园 ----------
#let garden-rect() = canvas(length: 1cm, {
  set-style(stroke: (paint: ink, thickness: 0.9pt), fill: light)
  rect((0, 0), (2.2, 1.35))
  set-style(stroke: none)
  content((1.1, 0.67), text(fill: luma(60), [花园]))
  content((1.1, -0.26), [$a$])
  content((-0.24, 0.67), [$b$], anchor: "east")
})

// ---------- 4.2.3 单位正方形剪角 ----------
#let box-cutout() = canvas(length: 1cm, {
  let S = 2.0
  let x = 0.5
  // 四个角剪去的小正方形
  set-style(stroke: none, fill: luma(175))
  rect((0, 0), (x, x))
  rect((S - x, 0), (S, x))
  rect((0, S - x), (x, S))
  rect((S - x, S - x), (S, S))
  // 外部方框与其余边
  set-style(stroke: (paint: ink, thickness: 0.9pt), fill: none)
  rect((0, 0), (S, S))
  line((0, x), (S, x))
  line((0, S - x), (S, S - x))
  line((x, 0), (x, S))
  line((S - x, 0), (S - x, S))
  // 折线（虚线）
  set-style(stroke: (paint: soft, thickness: 0.65pt, dash: (2.5pt, 2pt)))
  line((x, x), (S - x, x))
  line((x, S - x), (S - x, S - x))
  line((x, x), (x, S - x))
  line((S - x, x), (S - x, S - x))
  set-style(stroke: none)
  content((1.0, 1.0), [底面])
  content((1.0, 0.25), [折边])
  // x 标注
  content((S + 0.18, x / 2), [$x$], anchor: "west")
  content((S - x / 2, -0.25), [$x$])
})

// ---------- 4.3 对数的矩形近似 ----------
#let log-panel(mode) = canvas(length: 1cm, {
  let x = 1.15
  let X = 2.25
  let Y = 1.55
  let fx = 1 / (1 + x)
  // 坐标轴
  set-style(stroke: (paint: ink, thickness: 0.7pt))
  line((-0.1, 0), (X + 0.3, 0), mark: (end: ">"))
  line((0, -0.1), (0, Y + 0.25), mark: (end: ">"))
  // 阴影区域
  if mode == "circum" {
    set-style(stroke: (paint: accent, thickness: 0.7pt), fill: mid.transparentize(20%))
    rect((0, 0), (x, 1))
  } else if mode == "inscribed" {
    set-style(stroke: (paint: accent, thickness: 0.7pt), fill: mid.transparentize(20%))
    rect((0, 0), (x, fx))
  } else {
    set-style(stroke: (paint: accent, thickness: 0.7pt), fill: mid.transparentize(20%))
    line((0, 0), (x, 0), (x, fx), (0, 1), close: true)
  }
  // 曲线 1/(1+t)
  set-style(stroke: (paint: ink, thickness: 0.95pt), fill: none)
  let pts = range(0, 61).map(i => {
    let t = X * i / 60
    (t, 1 / (1 + t))
  })
  line(..pts)
  // 标注
  set-style(stroke: none)
  content((x, -0.25), [$x$])
  content((0.18, 1.0), [$1$])
  content((X * 0.84, 1.0), [$1\/(1+t)$], anchor: "west")
  if mode == "trapezoid" {
    set-style(stroke: (paint: accent, thickness: 0.6pt, dash: ("dot", 1.8pt)))
    line((x, -0.1), (x, fx))
    line((0, fx), (x, fx))
    set-style(stroke: none)
    content((x + 0.14, fx + 0.25), [$1\/(1+x)$], anchor: "west")
  }
})

#let log-rect-circum() = log-panel("circum")
#let log-rect-inscribed() = log-panel("inscribed")
#let log-trapezoid() = log-panel("trapezoid")

// ---------- 4.3 改写 ln 2 的积分图 ----------
#let log-rewrite() = canvas(length: 1cm, {
  let a = -1 / 3
  let b = 1 / 3
  // 坐标轴
  set-style(stroke: (paint: ink, thickness: 0.7pt))
  line((-1.15, 0), (1.38, 0), mark: (end: ">"))
  line((0, -0.12), (0, 1.95), mark: (end: ">"))
  // 阴影面积
  set-style(stroke: none, fill: mid.transparentize(15%))
  let pts = ((a, 0),)
  let n = 60
  for i in range(0, n + 1) {
    let t = a + (b - a) * i / n
    pts.push((t, 1 / (1 + t)))
  }
  pts.push((b, 0))
  line(..pts, close: true)
  // 曲线
  set-style(stroke: (paint: ink, thickness: 0.95pt), fill: none)
  let cpts = range(0, 81).map(i => {
    let t = -0.68 + 1.36 * i / 80
    (t, 1 / (1 + t))
  })
  line(..cpts)
  // y=1 水平线
  set-style(stroke: (paint: soft, thickness: 0.55pt, dash: (2.5pt, 2pt)))
  line((-0.68, 1), (0.68, 1))
  // 边界虚线
  line((a, 0), (a, 1 / (1 + a)))
  line((b, 0), (b, 1 / (1 + b)))
  set-style(stroke: none)
  content((a, -0.26), [$-1\/3$])
  content((b, -0.26), [$1\/3$])
  content((0, 1.08), [$1$], anchor: "north")
  content((0.46, 0.52), [$ln 2$])
  content((1.04, 1.45), [$1\/(1+t)$], anchor: "west")
  content((1.34, -0.05), [$t$])
})

// ---------- 4.4 平分三角形 ----------
#let triangle-altitude() = canvas(length: 1cm, {
  let s = 1.3
  let h = s * calc.sqrt(3) / 2
  set-style(stroke: (paint: ink, thickness: 0.9pt), fill: light)
  line((0, 0), (s, 0), (s / 2, h), close: true)
  set-style(stroke: (paint: accent, thickness: 1.0pt), fill: none)
  line((s / 2, 0), (s / 2, h))
  set-style(stroke: none)
  content((s * 0.25, -0.24), [$1\/2$])
  content((s * 0.75, -0.24), [$1\/2$])
  content((s / 2 + 0.12, h / 2), [$l = sqrt(3)\/2$], anchor: "west")
})

#let triangle-similar() = canvas(length: 1cm, {
  let s = 1.55
  let h = s * calc.sqrt(3) / 2
  let cut = h / calc.sqrt(2)
  let r = 1 / calc.sqrt(2)
  // 原三角形
  set-style(stroke: (paint: ink, thickness: 0.9pt), fill: none)
  line((0, 0), (s, 0), (s / 2, h), close: true)
  // 上方小三角形
  let y0 = h - cut
  set-style(stroke: (paint: ink, thickness: 0.85pt), fill: light)
  line((s / 2 - s * r / 2, y0), (s / 2 + s * r / 2, y0), (s / 2, h), close: true)
  // 平分路径
  set-style(stroke: (paint: accent, thickness: 1.15pt), fill: none)
  line((s / 2 - s * r / 2, y0), (s / 2 + s * r / 2, y0))
  set-style(stroke: none)
  content((s / 2, y0 - 0.2), [$l = 1\/sqrt(2)$])
})

#let triangle-one-segment() = canvas(length: 1cm, {
  let s = 1.9
  let h = s * calc.sqrt(3) / 2
  set-style(stroke: (paint: ink, thickness: 0.9pt), fill: none)
  line((0, 0), (s, 0), (s / 2, h), close: true)
  // 若干条穿过重心附近的直线弦（示意单段平分路径族）
  let g = (s / 2, h / 3)
  set-style(stroke: (paint: accent, thickness: 0.75pt))
  let slopes = (-0.45, -0.18, 0.0, 0.22, 0.55)
  // 手动裁剪到三角形边界：以重心为中心向两侧延伸到边
  for m in slopes {
    if m == 0 {
      // 竖直线 x = g_x 与底边、顶点相交
      line((g.at(0), 0), (g.at(0), h))
    } else {
      // 求 y = g_y + m(x - g_x) 与三边的交点
      let pts = ()
      let xb = g.at(0) - g.at(1) / m
      if xb >= 0 and xb <= s { pts.push((xb, 0)) }
      let xl = (h / s * g.at(0) - g.at(1) + m * g.at(0)) / (m - h / s)
      if xl >= 0 and xl <= s / 2 { pts.push((xl, h / s * xl)) }
      let xr = (-h + g.at(1) - m * g.at(0)) / (-h / s - m)
      if xr >= s / 2 and xr <= s { pts.push((xr, -h / s * (xr - s))) }
      if pts.len() >= 2 { line(pts.at(0), pts.at(1)) }
    }
  }
})

#let triangle-diamond() = canvas(length: 1cm, {
  let s = 1.9
  let h = s * calc.sqrt(3) / 2
  // 三角形
  set-style(stroke: (paint: ink, thickness: 0.9pt), fill: none)
  line((0, 0), (s, 0), (s / 2, h), close: true)
  // 两个角上的小三角形（边长 1/2）
  let s2 = s / 2
  set-style(stroke: (paint: ink, thickness: 0.7pt), fill: mid.transparentize(30%))
  line((0, 0), (s2, 0), (s2 / 2, s2 * calc.sqrt(3) / 2), close: true)
  line((s, 0), (s - s2, 0), (s - s2 / 2, s2 * calc.sqrt(3) / 2), close: true)
  // 两条平分路径：左腰中点 -> 底边中点 -> 右腰中点
  let lm = (s / 4, h / 2)
  let rm = (3 * s / 4, h / 2)
  let bm = (s / 2, 0)
  set-style(stroke: (paint: accent, thickness: 1.15pt))
  line(lm, bm, rm)
  set-style(stroke: none)
  content((s / 2, -0.25), [$l = 1$])
})

// 在三角形内居中放一个倒置小等边三角形（面积为原来一半）
#let triangle-closed() = canvas(length: 1cm, {
  let s = 1.6
  let h = s * calc.sqrt(3) / 2
  let tri = ((0, 0), (s, 0), (s / 2, h))
  let cx = s / 2
  let cy = h / 3
  // 左：以重心为圆心、平分面积的圆
  group({
    set-style(stroke: (paint: ink, thickness: 0.9pt), fill: none)
    line(..tri, close: true)
    let r = calc.sqrt((s * s * calc.sqrt(3) / 4) / (2 * calc.pi))
    set-style(stroke: (paint: accent, thickness: 1.0pt))
    circle((cx, cy), radius: r)
  })
  // 右：倒置小三角形
  group({
    translate((2.10, 0))
    set-style(stroke: (paint: ink, thickness: 0.9pt), fill: none)
    line(..tri, close: true)
    let side = s / calc.sqrt(2)
    let hh = side * calc.sqrt(3) / 2
    set-style(stroke: (paint: accent, thickness: 1.0pt), fill: light)
    line((cx - side / 2, cy + hh / 3), (cx + side / 2, cy + hh / 3), (cx, cy + hh / 3 - hh), close: true)
  })
})

#let triangle-arc() = canvas(length: 1cm, {
  let s = 1.8
  let h = s * calc.sqrt(3) / 2
  let r = calc.sqrt(3 * calc.sqrt(3) / (4 * calc.pi))
  // 顶点在上：将三角形竖直摆好
  let A = (0, h)
  let B = (-s / 2, 0)
  let C = (s / 2, 0)
  // 从顶点向下看的角度：-120° 到 -60°
  let a0 = -120deg
  let a1 = -60deg
  // 先填扇形区域
  set-style(stroke: none, fill: light)
  let pts = (A,)
  for i in range(0, 31) {
    let ang = a0 + (a1 - a0) * i / 30
    pts.push((A.at(0) + r * calc.cos(ang), A.at(1) + r * calc.sin(ang)))
  }
  line(..pts, close: true)
  // 三角形
  set-style(stroke: (paint: ink, thickness: 0.9pt), fill: none)
  line(A, B, C, close: true)
  // 弧
  set-style(stroke: (paint: accent, thickness: 1.1pt))
  arc(A, start: a0, stop: a1, radius: r)
  set-style(stroke: (paint: soft, thickness: 0.5pt, dash: ("dot", 1.8pt)))
  line(A, (A.at(0) + r * calc.cos(a0), A.at(1) + r * calc.sin(a0)))
  line(A, (A.at(0) + r * calc.cos(a1), A.at(1) + r * calc.sin(a1)))
})

// 六边形顶点（平顶：左右两个尖角）
#let hex-pts(R) = range(0, 6).map(i => {
  let a = 60deg * i
  (R * calc.cos(a), R * calc.sin(a))
})

#let hexagon-horizontal() = canvas(length: 1cm, {
  // 左侧：一个被水平线平分的等边三角形
  group({
    translate((-2.5, 0))
    let s = 1.2
    let h = s * calc.sqrt(3) / 2
    set-style(stroke: (paint: ink, thickness: 0.85pt), fill: none)
    line((0, 0), (s, 0), (s / 2, h), close: true)
    let y0 = h - h / calc.sqrt(2)
    set-style(stroke: (paint: accent, thickness: 0.95pt))
    line((s / 2 - s / (2 * calc.sqrt(2)), y0), (s / 2 + s / (2 * calc.sqrt(2)), y0))
  })
  // 右侧：六个三角形组成的六边形与内部六边形
  group({
    translate((1.25, 0))
    let R = 1.35
    let hex = hex-pts(R)
    let inner = hex-pts(R / calc.sqrt(2))
    // 内部六边形填色
    set-style(stroke: none, fill: light)
    line(..inner, close: true)
    // 外六边形
    set-style(stroke: (paint: ink, thickness: 0.9pt), fill: none)
    line(..hex, close: true)
    // 从中心到六个顶点
    set-style(stroke: (paint: soft, thickness: 0.55pt))
    for p in hex { line((0, 0), p) }
    // 内部六边形路径
    set-style(stroke: (paint: accent, thickness: 1.05pt), fill: none)
    line(..inner, close: true)
  })
})

#let hexagon-arc() = canvas(length: 1cm, {
  let R = 1.6
  let hex = hex-pts(R)
  let rc = calc.sqrt((3 * calc.sqrt(3) / 4) / calc.pi) * R / calc.sqrt(3 / 2)
  // 六边形面积 = 3√3/2 R²；一半 = 3√3/4 R²；圆半径 = sqrt(3√3/(4π)) R
  let r = calc.sqrt(3 * calc.sqrt(3) / (4 * calc.pi)) * R
  // 圆填色
  set-style(stroke: none, fill: light)
  circle((0, 0), radius: r)
  // 外六边形与中心射线
  set-style(stroke: (paint: ink, thickness: 0.9pt), fill: none)
  line(..hex, close: true)
  set-style(stroke: (paint: soft, thickness: 0.55pt))
  for p in hex { line((0, 0), p) }
  // 圆
  set-style(stroke: (paint: accent, thickness: 1.05pt), fill: none)
  circle((0, 0), radius: r)
})

// ---------- 4.5 对数级数图 ----------
#let ln-rectangles() = canvas(length: 1cm, {
  let N = 5
  // 坐标轴
  set-style(stroke: (paint: ink, thickness: 0.7pt))
  line((0, 0), (6.45, 0), mark: (end: ">"))
  line((1, 0), (1, 2.1))
  // 矩形 k=1..4: [k,k+1] 高 ln(k+1)
  for k in range(1, 5) {
    let h = calc.ln(k + 1)
    set-style(stroke: (paint: ink, thickness: 0.75pt), fill: mid.transparentize(25%))
    rect((k, 0), (k + 1, h))
    set-style(stroke: none)
    content((k + 0.5, h + 0.16), [$ln #(k + 1)$])
  }
  // 光滑曲线
  set-style(stroke: (paint: accent, thickness: 1.0pt), fill: none)
  let pts = range(0, 61).map(i => {
    let x = 1 + 4.3 * i / 60
    (x, calc.ln(x))
  })
  line(..pts)
  // 刻度
  set-style(stroke: (paint: soft, thickness: 0.45pt))
  for k in range(1, 6) { line((k, 0), (k, -0.08)) }
  set-style(stroke: none)
  for k in range(1, 6) { content((k, -0.27), [$#k$]) }
  content((6.4, -0.32), [$k$])
  content((5.3, 1.92), [$ln k$])
})

#let ln-protrusions() = canvas(length: 1cm, {
  // 矩形和折线
  for k in range(1, 5) {
    let h = calc.ln(k + 1)
    set-style(stroke: (paint: ink, thickness: 0.7pt), fill: mid.transparentize(35%))
    rect((k, 0), (k + 1, h))
  }
  // 三角形凸起：每个矩形左上角附近
  for k in range(1, 5) {
    let h1 = calc.ln(k)
    let h2 = calc.ln(k + 1)
    set-style(stroke: (paint: ink, thickness: 0.55pt), fill: dark)
    line((k, h2), (k + 1, h2), (k, h1), close: true)
  }
  // 平滑曲线
  set-style(stroke: (paint: accent, thickness: 0.95pt), fill: none)
  let pts = range(0, 61).map(i => {
    let x = 1 + 4.3 * i / 60
    (x, calc.ln(x))
  })
  line(..pts)
  // 坐标轴
  set-style(stroke: (paint: ink, thickness: 0.65pt))
  line((1, 0), (6.2, 0), mark: (end: ">"))
  set-style(stroke: none)
  content((1, -0.26), [$1$])
  content((4.5, -0.26), [$dots.c$])
  content((5, -0.26), [$n$])
  content((6.2, -0.32), [$k$])
  content((5.3, 1.95), [$ln k$])
})

#let ln-shift() = canvas(length: 1cm, {
  // 左：原阶梯与加倍后的三角形
  for k in range(1, 5) {
    let h = calc.ln(k + 1)
    set-style(stroke: (paint: ink, thickness: 0.7pt), fill: mid.transparentize(40%))
    rect((k, 0), (k + 1, h))
  }
  for k in range(1, 5) {
    let h1 = calc.ln(k)
    let h2 = calc.ln(k + 1)
    set-style(stroke: (paint: ink, thickness: 0.55pt), fill: dark.transparentize(15%))
    line((k, h1), (k, h2), (k + 1, h2), close: true)
  }
  // 右侧堆叠成 ln n 矩形（高度 ln5）
  let hn = calc.ln(5)
  set-style(stroke: (paint: ink, thickness: 0.8pt), fill: none)
  rect((5.25, 0), (6.15, hn))
  let bands = 4
  for j in range(0, bands) {
    let y0 = hn * j / bands
    let y1 = hn * (j + 1) / bands
    set-style(stroke: (paint: soft, thickness: 0.45pt), fill: (if calc.rem(j, 2) == 0 { dark } else { mid }).transparentize(20%))
    rect((5.25, y0), (6.15, y1))
  }
  // 坐标轴与标签
  set-style(stroke: (paint: ink, thickness: 0.65pt))
  line((1, 0), (6.5, 0), mark: (end: ">"))
  set-style(stroke: none)
  content((1, -0.26), [$1$])
  content((4.4, -0.26), [$dots.c$])
  content((5, -0.26), [$n$])
  content((6.5, -0.32), [$k$])
  content((5.7, hn + 0.18), [$ln n$])
  content((5.3, 1.82), [$ln k$])
})

// ---------- 4.6 抛物线面积 ----------
#let parabola-area() = canvas(length: 0.9cm, {
  // 左：竖直矩形中的抛物线弓形
  group({
    translate((-1.15, 0))
    set-style(stroke: (paint: ink, thickness: 0.8pt), fill: none)
    rect((-1, 0), (1, 1))
    let p = range(0, 61).map(i => {
      let x = -1 + 2 * i / 60
      (x, 1 - x * x)
    })
    set-style(stroke: none, fill: mid.transparentize(15%))
    line((-1, 0), ..p, (1, 0), close: true)
    set-style(stroke: (paint: accent, thickness: 0.95pt), fill: none)
    line(..p)
    set-style(stroke: none)
    content((0, 1.22), [$2\/3$])
  })
  // 右：倾斜的外接平行四边形中的同一弓形
  group({
    translate((0.95, 0))
    set-style(stroke: (paint: ink, thickness: 0.8pt), fill: none)
    line((0, 0), (1.5, 0), (1.9, 0.9), (0.4, 0.9), close: true)
    let q = range(0, 41).map(i => {
      let x = i / 40
      (0.45 + 1.0 * x + 0.35 * (1 - x * x), 0.9 * (1 - x * x) * 0.92)
    })
    set-style(stroke: (paint: accent, thickness: 0.9pt), fill: none)
    line(..q)
    set-style(stroke: none)
    content((1.0, -0.28), [$2\/3$])
  })
})

// ---------- 4.6 圆面积：扇形展开成三角形 ----------
#let circle-area() = canvas(length: 1cm, {
  let r = 0.62
  // 左：八等分圆
  set-style(stroke: (paint: ink, thickness: 0.8pt), fill: light)
  circle((0, 0), radius: r)
  for i in range(0, 8) {
    let a = 45deg * i
    let p = (r * calc.cos(a), r * calc.sin(a))
    set-style(stroke: (paint: ink, thickness: 0.55pt))
    line((0, 0), p)
  }
  set-style(stroke: none)
  content((0, 0.17), [$r$])
  // 等号
  content((1.03, 0), [$=$])
  // 右：8 个三角形交替排列
  let base = 2 * calc.pi * r / 8
  let x0 = 1.45
  for i in range(0, 8) {
    let xl = x0 + i * base
    let xr = xl + base
    let up = calc.rem(i, 2) == 0
    set-style(stroke: (paint: ink, thickness: 0.6pt), fill: if up { light } else { mid.transparentize(20%) })
    if up {
      line((xl, 0), (xr, 0), ((xl + xr) / 2, r), close: true)
    } else {
      line((xl, r), (xr, r), ((xl + xr) / 2, 0), close: true)
    }
  }
  set-style(stroke: none)
  content((x0 + 4 * base, -0.3), [$2 pi r$])
  content((x0 - 0.15, r / 2), [$r$], anchor: "east")
})
