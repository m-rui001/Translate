// ============================================================
//  第 6 章插图：甲烷、平面分割、算子、正切根与超越和
//  全部使用 CeTZ 0.5.3 重绘
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#let ink = luma(36)
#let soft = luma(115)
#let accent = rgb("#1f4e79")
#let light = rgb("#eef3f8")
#let mid = rgb("#cfdbe8")
#let dark = rgb("#9fb6cc")

// ---------- 6.1 甲烷与键角 ----------
#let tetra-projection() = {
  // 正四面体的二维投影：顶点 H 在上，底面三个 H 呈三角形
  let top = (0, 1.0)
  let b1 = (-0.82, -0.44)
  let b2 = (0.82, -0.44)
  let b3 = (0, -0.16)
  let c = (0, 0.0)
  // 四面体棱（细灰线）
  set-style(stroke: (paint: luma(165), thickness: 0.55pt), fill: none)
  line(top, b1, b2, close: true)
  line(top, b3)
  line(b1, b3, b2)
  // 中心到顶点
  set-style(stroke: (paint: ink, thickness: 0.85pt))
  line(c, top)
  line(c, b1)
  line(c, b2)
  line(c, b3)
  // 原子
  set-style(fill: ink, stroke: none)
  circle(c, radius: 0.07)
  circle(top, radius: 0.065)
  circle(b1, radius: 0.065)
  circle(b2, radius: 0.065)
  circle(b3, radius: 0.065)
  content((0.14, -0.04), [$C$], anchor: "west")
  content((0.0, 1.13), [$H$], anchor: "south")
  content((-0.9, -0.62), [$H$], anchor: "north-east")
  content((0.9, -0.62), [$H$], anchor: "north-west")
  content((0.08, -0.22), [$H$], anchor: "west")
}

#let methane-figure() = canvas(length: 1cm, {
  tetra-projection()
  // 顶键与右下键之间的夹角
  set-style(stroke: (paint: accent, thickness: 0.8pt))
  arc((0, 0), start: -28deg, stop: 90deg, radius: 0.42, anchor: "origin")
  set-style(stroke: none)
  content((0.28, 0.36), [$theta$])
})

#let planar-ch3() = canvas(length: 1cm, {
  let c = (0, 0)
  let pts = (0deg, 120deg, 240deg).map(a => (calc.cos(a), calc.sin(a)))
  set-style(stroke: (paint: ink, thickness: 0.85pt))
  for p in pts { line(c, p) }
  set-style(fill: ink, stroke: none)
  circle(c, radius: 0.07)
  for p in pts { circle(p, radius: 0.065) }
  content((0.12, -0.04), [$C$], anchor: "west")
  content((1.12, 0.0), [$H$], anchor: "west")
  content((-0.6, 0.94), [$H$], anchor: "east")
  content((-0.6, -0.94), [$H$], anchor: "east")
  set-style(stroke: (paint: accent, thickness: 0.8pt))
  arc(c, start: 0deg, stop: 120deg, radius: 0.38, anchor: "origin")
  set-style(stroke: none)
  content((0.22, 0.32), [$theta$])
})

#let linear-ch2() = canvas(length: 1cm, {
  set-style(stroke: (paint: ink, thickness: 0.9pt))
  line((-1.0, 0), (1.0, 0))
  set-style(fill: ink, stroke: none)
  circle((-1.0, 0), radius: 0.065)
  circle((0, 0), radius: 0.075)
  circle((1.0, 0), radius: 0.065)
  content((-0.3, -0.25), [$H$])
  content((0.05, 0.18), [$C$])
  content((0.3, -0.25), [$H$])
})

// 二维平面分子中碳分割高线的比例 1:2
#let ratio-2d() = canvas(length: 1cm, {
  let s = 1.5
  let h = s * calc.sqrt(3) / 2
  let top = (0, h)
  let left = (-s / 2, 0)
  let right = (s / 2, 0)
  let foot = (0, 0)
  let c = (0, h * 2 / 3)
  // 三角形（浅灰）
  set-style(stroke: (paint: luma(150), thickness: 0.65pt), fill: none)
  line(left, right, top, close: true)
  // 高线
  set-style(stroke: (paint: ink, thickness: 0.85pt))
  line(top, foot)
  // 顶点与碳
  set-style(fill: ink, stroke: none)
  circle(top, radius: 0.06)
  circle(left, radius: 0.06)
  circle(right, radius: 0.06)
  circle(c, radius: 0.07)
  content((0.12, c.at(1)), [$C$], anchor: "west")
  set-style(stroke: none)
  // 比例括号
  set-style(stroke: (paint: accent, thickness: 0.65pt))
  line((0.32, c.at(1)), (0.45, c.at(1)))
  line((0.32, h), (0.45, h))
  line((0.38, c.at(1)), (0.38, h), mark: (start: ">", end: ">"))
  line((0.32, 0), (0.45, 0))
  line((0.38, 0), (0.38, c.at(1)), mark: (start: ">", end: ">"))
  set-style(stroke: none)
  content((0.55, (h + c.at(1)) / 2), [$1$], anchor: "west")
  content((0.55, c.at(1) / 2), [$2$], anchor: "west")
})

// 三维正四面体中碳分割高线的比例 1:3
#let ratio-3d() = canvas(length: 1cm, {
  let top = (0, 1.35)
  let b1 = (-0.95, -0.52)
  let b2 = (0.95, -0.52)
  let b3 = (0, -0.16)
  let foot = (0, -0.30)
  let c = (0, top.at(1) / 4 * 0 + (3 / 4) * top.at(1) + (1 / 4) * (-0.30))
  // 棱
  set-style(stroke: (paint: luma(140), thickness: 0.6pt), fill: none)
  line(top, b1, b2, close: true)
  line(top, b3)
  line(b1, b3, b2)
  set-style(stroke: (paint: ink, thickness: 0.85pt))
  line(top, foot)
  // 碳
  set-style(fill: ink, stroke: none)
  circle(c, radius: 0.075)
  circle(top, radius: 0.055)
  circle(b1, radius: 0.055)
  circle(b2, radius: 0.055)
  circle(b3, radius: 0.055)
  content((0.12, c.at(1)), [$C$], anchor: "west")
  // 1:3 标注
  set-style(stroke: (paint: accent, thickness: 0.65pt))
  line((0.38, c.at(1)), (0.52, c.at(1)))
  line((0.38, top.at(1)), (0.52, top.at(1)))
  line((0.45, c.at(1)), (0.45, top.at(1)), mark: (start: ">", end: ">"))
  line((0.38, foot.at(1)), (0.52, foot.at(1)))
  line((0.45, foot.at(1)), (0.45, c.at(1)), mark: (start: ">", end: ">"))
  set-style(stroke: none)
  content((0.62, (c.at(1) + top.at(1)) / 2), [$1$], anchor: "west")
  content((0.62, (c.at(1) + foot.at(1)) / 2), [$3$], anchor: "west")
})

#let bond-angle() = canvas(length: 1cm, {
  tetra-projection()
  // 标出顶键与右下键的夹角
  set-style(stroke: (paint: accent, thickness: 0.85pt))
  arc((0, 0), start: -28deg, stop: 90deg, radius: 0.55, anchor: "origin")
  set-style(stroke: none)
  content((0.46, 0.44), [$109.47 degree$], anchor: "west")
})

// ---------- 6.2 平面与直线分割空间 ----------
#let plane-shape(pts, fill-color) = {
  line(..pts, close: true, fill: fill-color, stroke: (paint: ink, thickness: 0.7pt))
}

#let planes-two() = canvas(length: 1cm, {
  // 两个相交平面：用两个平行四边形表示
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: light.transparentize(20%))
  line((-1.8, -0.55), (0.4, -0.95), (1.8, 0.35), (-0.4, 0.75), close: true)
  set-style(fill: mid.transparentize(35%))
  line((-0.35, -1.25), (1.35, -0.55), (0.35, 1.05), (-1.35, 0.35), close: true)
  // 交线
  set-style(stroke: (paint: accent, thickness: 0.95pt))
  line((-0.96, -0.9), (0.96, 0.72))
})

#let planes-three() = canvas(length: 1cm, {
  // 三个互相垂直的平面（透视下的菱形/平行四边形）
  set-style(stroke: (paint: ink, thickness: 0.7pt), fill: light.transparentize(15%))
  line((-1.55, -0.1), (0, -0.72), (1.55, -0.1), (0, 0.52), close: true)
  set-style(fill: mid.transparentize(40%))
  line((-1.35, -0.7), (0.15, 0.1), (1.35, 0.72), (-0.15, -0.08), close: true)
  set-style(fill: dark.transparentize(45%))
  line((-0.85, -0.9), (0, -1.1), (0.85, -0.9), (0, 1.05), close: true)
  // 坐标轴/交线
  set-style(stroke: (paint: accent, thickness: 0.8pt))
  line((0, -1.15), (0, 1.15))
  line((-1.5, -0.15), (1.5, -0.15))
  line((-1.0, -0.75), (1.0, 0.55))
})

// 直线划分平面的三个面板
#let line-panel(cx, cy, lines, label) = group({
  translate((cx, cy))
  let W = 1.25
  let H = 1.0
  set-style(stroke: (paint: luma(150), thickness: 0.55pt), fill: white)
  rect((-W, -H), (W, H))
  set-style(stroke: (paint: ink, thickness: 0.85pt))
  for (p, q) in lines {
    line(p, q)
  }
  set-style(stroke: none)
  content((0, -H - 0.26), label)
})

#let line-regions() = canvas(length: 1cm, {
  line-panel(-2.9, 0, (((0, -1.0), (0, 1.0)),), [$R(1)=2$])
  line-panel(0, 0, (((-1.1, -0.8), (1.1, 0.8)), ((-1.0, 0.8), (1.0, -0.8))), [$R(2)=4$])
  line-panel(2.9, 0, (((-0.9, -1.0), (0.9, 1.0)), ((-1.15, 0.35), (1.15, -0.25)), ((-0.25, 1.0), (0.35, -1.0))), [$R(3)=7$])
})

#let three-lines-alt() = canvas(length: 1cm, {
  let W = 1.35
  let H = 0.95
  set-style(stroke: (paint: luma(150), thickness: 0.55pt), fill: white)
  rect((-W, -H), (W, H))
  set-style(stroke: (paint: ink, thickness: 0.85pt))
  // 三条直线：其中两条稍稍错开，使第七个区域很小但存在
  line((-1.2, -0.85), (1.15, 0.8))
  line((-1.15, 0.75), (1.25, -0.85))
  line((-1.2, 0.15), (1.1, 0.25))
})

#let four-lines() = canvas(length: 1cm, {
  let W = 1.65
  let H = 1.05
  set-style(stroke: (paint: luma(150), thickness: 0.55pt), fill: white)
  rect((-W, -H), (W, H))
  set-style(stroke: (paint: ink, thickness: 0.8pt))
  line((-1.5, -0.8), (1.3, 0.9))
  line((-1.55, 0.6), (1.5, -0.9))
  line((-1.45, -0.15), (1.5, 0.25))
  line((-0.15, -1.0), (0.45, 1.0))
})

// ---------- 6.3 求和与算子图 ----------
#let sum-rectangles() = canvas(length: 1cm, {
  // 递减曲线 f(k) = 3/k
  let f(k) = 3 / k
  set-style(stroke: (paint: ink, thickness: 0.7pt))
  line((1, 0), (5.4, 0), mark: (end: ">"))
  line((1, 0), (1, 2.9))
  for k in range(2, 5) {
    set-style(stroke: (paint: ink, thickness: 0.75pt), fill: mid.transparentize(30%))
    rect((k, 0), (k + 1, f(k)))
  }
  // 曲线
  set-style(stroke: (paint: accent, thickness: 0.95pt), fill: none)
  let pts = range(0, 71).map(i => {
    let x = 1.07 + 4.2 * i / 70
    (x, f(x))
  })
  line(..pts)
  set-style(stroke: none)
  content((2.5, f(2) + 0.2), [$f(2)$])
  content((3.5, f(3) + 0.2), [$f(3)$])
  content((4.5, f(4) + 0.2), [$f(4)$])
  content((2, -0.27), [$2$])
  content((3, -0.27), [$3$])
  content((4, -0.27), [$4$])
  content((5, -0.27), [$5$])
  content((5.35, -0.32), [$k$])
})

#let op-box(x, y, body) = {
  set-style(stroke: (paint: ink, thickness: 0.8pt), fill: light)
  rect((x - 0.34, y - 0.24), (x + 0.34, y + 0.24))
  set-style(stroke: none)
  content((x, y), body)
}

#let operator-integral() = canvas(length: 1cm, {
  let y = 0.58
  // 上路径：f → ∫ → G → [·]_a^b → G(b)-G(a)
  set-style(stroke: none)
  content((-2.95, y), [$f$])
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: none)
  line((-2.65, y), (-1.68, y), mark: (end: "stealth", scale: 0.55))
  op-box(-1.30, y, [$integral$])
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: none)
  line((-0.92, y), (-0.28, y), mark: (end: "stealth", scale: 0.55))
  set-style(stroke: none)
  content((0.10, y), [$G$])
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: none)
  line((0.38, y), (1.12, y), mark: (end: "stealth", scale: 0.55))
  op-box(1.50, y, [$|_a^b$])
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: none)
  line((1.88, y), (2.50, y), mark: (end: "stealth", scale: 0.55))
  set-style(stroke: none)
  content((2.62, y), [$G(b)-G(a)$], anchor: "west")
  // 下方回路：G 支路 → D → 接回 f 的输入线
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: none)
  line((0.10, y - 0.30), (0.10, -0.45), (-0.14, -0.45), mark: (end: "stealth", scale: 0.55))
  op-box(-0.50, -0.45, [$D$])
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: none)
  line((-0.86, -0.45), (-2.45, -0.45), (-2.45, y))
})

#let operator-sum() = canvas(length: 1cm, {
  let y = 0.68
  set-style(stroke: none)
  content((-2.95, y), [$f$])
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: none)
  line((-2.65, y), (-1.72, y), mark: (end: "stealth", scale: 0.55))
  op-box(-1.35, y, [$Sigma$])
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: none)
  line((-0.97, y), (-0.28, y), mark: (end: "stealth", scale: 0.55))
  set-style(stroke: none)
  content((0.10, y), [$F$])
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: none)
  line((0.40, y), (1.08, y), mark: (end: "stealth", scale: 0.55))
  op-box(1.45, y, [$|_a^b$])
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: none)
  line((1.83, y), (2.32, y), mark: (end: "stealth", scale: 0.55))
  set-style(stroke: none)
  content((2.44, y), [$F(b)-F(a) = sum_(k=a)^(b-1) f(k)$], anchor: "west")
  // 下方回路：F 支路 → Δ → 接回 f 的输入线
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: none)
  line((0.10, y - 0.30), (0.10, -0.45), (-0.14, -0.45), mark: (end: "stealth", scale: 0.55))
  op-box(-0.50, -0.45, [$Delta$])
  set-style(stroke: (paint: ink, thickness: 0.75pt), fill: none)
  line((-0.86, -0.45), (-2.45, -0.45), (-2.45, y))
})

// ---------- 6.3.2 ln k 阶梯图 ----------
#let ln-staircase() = canvas(length: 1cm, {
  // 阶梯矩形与 ln k 曲线
  let n = 5
  for k in range(1, 5) {
    let h = calc.ln(k + 1)
    set-style(stroke: (paint: ink, thickness: 0.75pt), fill: mid.transparentize(35%))
    rect((k, 0), (k + 1, h))
    // 三角形凸起
    let h1 = calc.ln(k)
    set-style(stroke: (paint: ink, thickness: 0.5pt), fill: dark.transparentize(25%))
    line((k, h1), (k, h), (k + 1, h), close: true)
  }
  set-style(stroke: (paint: accent, thickness: 1.0pt), fill: none)
  let pts = range(0, 71).map(i => {
    let x = 1 + 4.25 * i / 70
    (x, calc.ln(x))
  })
  line(..pts)
  // 轴
  set-style(stroke: (paint: ink, thickness: 0.65pt))
  line((1, 0), (6.1, 0), mark: (end: ">"))
  set-style(stroke: none)
  content((1, -0.26), [$1$])
  content((3.3, -0.26), [$dots.c$])
  content((5, -0.26), [$n$])
  content((6.05, -0.32), [$k$])
  content((5.25, 2.05), [$ln k$])
})

// ---------- 6.4 正切根 ----------
#let tan-roots() = canvas(length: 1cm, {
  let xs = 0.34
  let ymax = 2.75
  // 坐标轴
  set-style(stroke: (paint: ink, thickness: 0.7pt))
  line((0, 0), (3.95, 0), mark: (end: ">"))
  line((0, -0.45), (0, 2.95), mark: (end: ">"))
  // 渐近线
  for (k, lab) in ((1, [$pi\/2$]), (3, [$3 pi\/2$]), (5, [$5 pi\/2$]), (7, [$7 pi\/2$])) {
    let x = k * calc.pi / 2 * xs
    set-style(stroke: (paint: soft, thickness: 0.5pt, dash: ("dot", 1.8pt)))
    line((x, -0.3), (x, 2.75))
    set-style(stroke: none)
    content((x, -0.52), lab)
    set-style(stroke: (paint: soft, thickness: 0.5pt, dash: ("dot", 1.8pt)))
  }
  // 正切分支
  set-style(stroke: (paint: ink, thickness: 0.9pt))
  let branches = ((0, 1), (1, 3), (3, 5), (5, 7))
  for (a, b) in branches {
    let pts = ()
    for i in range(0, 100) {
      let x = (a + 0.015 + (b - a - 0.03) * i / 99) * calc.pi / 2
      let y = calc.tan(x)
      let yd = y * xs
      if yd > ymax { yd = ymax } else if yd < -0.4 { yd = -0.4 }
      // 在渐近线处断开：检测数值跳变
      if pts.len() > 0 and calc.abs((yd - pts.last().at(1))) > 1.2 {
        line(..pts)
        pts = ()
      }
      pts.push((x * xs, yd))
    }
    line(..pts)
  }
  // y = x 直线
  set-style(stroke: (paint: accent, thickness: 0.9pt))
  line((0, 0), (2.75, 2.75))
  set-style(stroke: none)
  content((1.85, 2.35), [$y=x$], anchor: "west")
  // 交点编号
  let roots = (4.4934, 7.7253)
  for (idx, r) in roots.enumerate() {
    let px = r * xs
    let py = r * xs
    set-style(fill: ink, stroke: none)
    circle((px, py), radius: 0.045)
    content((px - 0.06, py + 0.14), [$#(idx + 1)$])
  }
  content((3.95, -0.32), [$x$], anchor: "west")
})

// ---------- 6.4.2 平方倒数与凸起 ----------
#let reciprocal-protrusions() = canvas(length: 1cm, {
  let ys = 0.9
  let f(k) = ys * 9 / ((2 * k + 1) * (2 * k + 1))
  // 矩形
  for k in range(1, 5) {
    let h = f(k)
    set-style(stroke: (paint: ink, thickness: 0.75pt), fill: mid.transparentize(35%))
    rect((k, 0), (k + 1, h))
  }
  // 曲线与凸起
  set-style(stroke: (paint: accent, thickness: 0.95pt), fill: none)
  let pts = range(0, 61).map(i => {
    let x = 1 + 3.9 * i / 60
    (x, f(x))
  })
  line(..pts)
  for k in range(1, 4) {
    set-style(stroke: none, fill: dark.transparentize(15%))
    line((k, f(k)), (k + 1, f(k)), (k + 1, f(k + 1)), close: true)
  }
  set-style(stroke: (paint: ink, thickness: 0.65pt))
  line((1, 0), (5.3, 0), mark: (end: ">"))
  set-style(stroke: none)
  for k in range(1, 5) { content((k, -0.26), [$#k$]) }
  content((5.35, -0.32), [$k$])
  content((1.35, 1.12), [$(2k+1)^(-2)$], anchor: "west")
})

// ---------- 6.4.3 sin x - x cos x 的根 ----------
#let sin-minus-xcos() = canvas(length: 1cm, {
  let xs = 0.27
  let ys = 0.19
  // 坐标轴
  set-style(stroke: (paint: ink, thickness: 0.7pt))
  line((0, 0), (3.65, 0), mark: (end: ">"))
  line((0, -2.45), (0, 2.45))
  // 曲线，裁剪振幅
  set-style(stroke: (paint: accent, thickness: 0.9pt))
  let pts = range(0, 151).map(i => {
    let x = 12.6 * i / 150
    let y = calc.sin(x) - x * calc.cos(x)
    (x * xs, y * ys)
  })
  line(..pts)
  // 根标记：标签向曲线不经过的一侧错开，避免被曲线穿过
  for (x, lab, side) in ((0.0, [$0$], "left"), (4.4934, [$x_1$], "left"), (7.7253, [$x_2$], "right"), (10.9041, [$x_3$], "left")) {
    let px = x * xs
    set-style(stroke: (paint: soft, thickness: 0.5pt, dash: ("dot", 1.8pt)))
    line((px, 0), (px, -0.14))
    set-style(stroke: none)
    if side == "left" {
      content((px - 0.06, -0.32), lab, anchor: "east")
    } else {
      content((px + 0.06, -0.32), lab, anchor: "west")
    }
  }
  content((0.12, 2.3), [$sin x - x cos x$], anchor: "west")
})
