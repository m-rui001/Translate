// 全书插图：关键示意图用 CeTZ 重绘，数据图紧边界裁切。
#import "@preview/cetz:0.5.3": canvas, draw

#let _ink = rgb("#2b2b2b")
#let _blue = rgb("#1f6fb2")
#let _red = rgb("#c0392b")
#let _green = rgb("#1e8449")
#let _yellow = rgb("#d4a017")
#let _purple = rgb("#5a3e7a")

#let _ellipse-pts(cx, cy, rx, ry, rot: 0deg, n: 72) = {
  let c = calc.cos(rot)
  let s = calc.sin(rot)
  range(n).map(i => {
    let t = 2 * calc.pi * i / n
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    (cx + c * x - s * y, cy + s * x + c * y)
  })
}

// ================= 第 1 章 =================
// 图 1.1：圆锥曲线及其关于点 o 的极线
#let fig-1-1() = canvas({
  import draw: *
  set-style(stroke: (paint: _ink, thickness: 0.65pt))
  let ell = _ellipse-pts(0.9, 0.0, 1.15, 0.72, rot: 25deg)
  line(..ell, close: true, stroke: (paint: _green, thickness: 1.1pt))
  // 从 o 引出的两条切线
  let o = (0, 0)
  let t1 = (0.48, 0.92)
  let t2 = (1.55, -0.88)
  line((0, 0), (1.53, 2.55), stroke: (paint: _ink, thickness: 0.65pt))
  line((0, 0), (2.82, -1.55), stroke: (paint: _ink, thickness: 0.65pt))
  // 过 o 的割线（水平）
  line((-0.18, 0), (2.25, 0), stroke: (paint: _ink, thickness: 0.65pt), mark: (end: "stealth", scale: 0.55))
  // 极线（蓝色）
  line((0.82, 1.55), (1.36, -1.28), stroke: (paint: _blue, thickness: 1.0pt))
  // 交点与标注
  circle(o, radius: 0.055, fill: _ink, stroke: none)
  content((-0.18, 0.02), $o$, anchor: "east")
  content((1.67, 0.02), $v$, anchor: "west")
  let r1 = (0.73, 0)
  let r2 = (1.55, 0)
  let pL = (1.13, 0)
  circle(r1, radius: 0.05, fill: _ink, stroke: none)
  circle(r2, radius: 0.05, fill: _ink, stroke: none)
  circle(pL, radius: 0.055, fill: _blue, stroke: none)
  content((0.73, 0.18), $r_1$, anchor: "south")
  content((1.55, 0.18), $r_2$, anchor: "south")
  content((1.10, -0.19), text(fill: _blue, $p_L$))
  // 切点
  let a1 = (0.57, 0.76)
  let a2 = (1.32, -0.71)
  circle(a1, radius: 0.045, fill: _green, stroke: none)
  circle(a2, radius: 0.045, fill: _green, stroke: none)
})

// 图 1.2：椭圆的实焦点
#let fig-1-2() = canvas({
  import draw: *
  set-style(stroke: (paint: _ink, thickness: 0.7pt))
  let rx = 1.75
  let ry = 0.95
  let c = 1.25
  let ell = _ellipse-pts(0, 0, rx, ry)
  line(..ell, close: true, stroke: (paint: _green, thickness: 1.15pt))
  line((-2.12, 0), (2.22, 0), mark: (end: "stealth", scale: 0.55))
  line((0, -1.35), (0, 1.38), mark: (end: "stealth", scale: 0.55))
  for (x, lab) in ((-1.75, $-a$), (-1.25, $-c$), (1.25, $c$), (1.75, $a$)) {
    circle((x, 0), radius: 0.05, fill: _ink, stroke: none)
    content((x, -0.24), text(size: 9pt, lab), anchor: "north")
  }
  circle((0, 0.95), radius: 0.05, fill: _ink, stroke: none)
  circle((0, -0.95), radius: 0.05, fill: _ink, stroke: none)
  content((0.12, 1.05), $b$, anchor: "west")
  content((0.12, -1.05), $-b$, anchor: "west")
  // 两条长度为 a 的蓝色线段
  line((-1.25, 0), (0, 0.95), stroke: (paint: _blue, thickness: 1.0pt))
  line((1.25, 0), (0, 0.95), stroke: (paint: _blue, thickness: 1.0pt))
  content((-0.58, 0.38), text(fill: _blue, $a$))
  content((0.58, 0.38), text(fill: _blue, $a$))
})

// ================= 第 4 章 =================
// 图 4.1：从点 v 观察椭球 X 时的轮廓曲线
#let fig-4-1() = canvas({
  import draw: *
  set-style(stroke: (paint: _ink, thickness: 0.65pt))
  let cx = 0.0
  let cy = 0.0
  let ell = _ellipse-pts(cx, cy, 1.75, 0.85)
  line(..ell, close: true, fill: rgb("#f4d03f").lighten(15%), stroke: (paint: rgb("#b7950b"), thickness: 0.7pt))
  // 轮廓曲线（橙色弧）
  let arc = range(18).map(i => {
    let t = (-65 + i * 6) * 1deg
    (cx + 0.55 + 1.08 * calc.cos(t), cy + 0.42 * calc.sin(t))
  })
  line(..arc, stroke: (paint: rgb("#e67e22"), thickness: 1.3pt))
  // 视点与两条切线
  let v = (3.35, -0.38)
  line((1.15, 0.92), v, stroke: (paint: _ink, thickness: 0.7pt))
  line((-1.35, -1.03), v, stroke: (paint: _ink, thickness: 0.7pt))
  circle(v, radius: 0.07, fill: _ink, stroke: none)
  content((3.48, -0.33), $v$, anchor: "west")
  content((-1.75, 0.85), $X$, anchor: "east")
  // 轮廓与切线的接触点
  circle((0.55, 0.42), radius: 0.055, fill: rgb("#e67e22"), stroke: none)
  circle((0.42, -0.43), radius: 0.055, fill: rgb("#e67e22"), stroke: none)
})

// 图 4.2：从直线 V 观察椭球 X 时的轮廓集
#let fig-4-2() = canvas({
  import draw: *
  set-style(stroke: (paint: _ink, thickness: 0.65pt))
  // 灰色切平面
  line((-0.2, -1.75), (2.35, -1.35), (2.75, 0.55), (0.45, 0.05), close: true,
    fill: luma(205).transparentize(25%), stroke: (paint: luma(150), thickness: 0.5pt))
  let ell = _ellipse-pts(0, 0, 1.65, 0.78)
  line(..ell, close: true, fill: rgb("#f4d03f").lighten(12%), stroke: (paint: rgb("#b7950b"), thickness: 0.7pt))
  let arc = range(15).map(i => {
    let t = (-45 + i * 6) * 1deg
    (0.58 + 1.02 * calc.cos(t), 0.38 * calc.sin(t))
  })
  line(..arc, stroke: (paint: rgb("#e67e22"), thickness: 1.2pt))
  circle((0.62, 0.39), radius: 0.05, fill: rgb("#e67e22"), stroke: none)
  circle((0.52, -0.39), radius: 0.05, fill: rgb("#e67e22"), stroke: none)
  content((-1.7, 0.78), $X$, anchor: "east")
  content((2.35, -1.55), $V$, anchor: "west")
})

// 图 4.3：射影三维空间中的一对对偶曲面
#let fig-4-3() = canvas({
  import draw: *
  set-style(stroke: (paint: _ink, thickness: 0.65pt))
  // 左侧曲面 X 与灰色切平面
  line((0.15, -1.45), (1.55, -1.48), (1.78, 0.18), (0.36, 0.38), close: true,
    fill: luma(205).transparentize(20%), stroke: (paint: luma(150), thickness: 0.5pt))
  let e1 = _ellipse-pts(0, 0, 1.25, 0.55)
  line(..e1, close: true, fill: rgb("#f4d03f").lighten(10%), stroke: (paint: rgb("#b7950b"), thickness: 0.7pt))
  let arc1 = range(12).map(i => {
    let t = (-40 + i * 7) * 1deg
    (0.45 + 0.78 * calc.cos(t), 0.28 * calc.sin(t))
  })
  line(..arc1, stroke: (paint: rgb("#e67e22"), thickness: 1.1pt))
  line((1.45, 1.03), (2.22, -1.02), stroke: (paint: _blue, thickness: 0.85pt))
  content((-1.42, 0.52), $X$, anchor: "east")
  content((0.78, 0.88), text(size: 8pt, {[切平面]}))
  content((2.05, -1.28), text(fill: _blue, $V$), anchor: "north")
  // 右侧对偶曲面 X^∨ 与蓝色直线
  let e2 = _ellipse-pts(4.1, -0.1, 1.2, 0.52)
  line(..e2, close: true, fill: rgb("#f4d03f").lighten(18%), stroke: (paint: rgb("#b7950b"), thickness: 0.7pt))
  line((2.55, 0.72), (5.48, -0.92), stroke: (paint: _blue, thickness: 0.85pt))
  content((5.38, 0.35), $X^∨$, anchor: "west")
  content((5.05, -1.05), text(fill: _blue, $V^∨$), anchor: "north")
  // 切线接触点
  circle((3.25, 0.21), radius: 0.055, fill: rgb("#e67e22"), stroke: none)
  circle((4.55, -0.35), radius: 0.055, fill: rgb("#e67e22"), stroke: none)
})

// 图 4.4：对偶曲面之间的第一极度恒等式
#let fig-4-4() = canvas({
  import draw: *
  set-style(stroke: (paint: _ink, thickness: 0.65pt))
  // 左图：X, H, v
  let e1 = _ellipse-pts(-2.2, 0, 1.15, 0.52)
  line(..e1, close: true, fill: rgb("#f4d03f").lighten(12%), stroke: (paint: rgb("#b7950b"), thickness: 0.7pt))
  line((-1.45, -0.95), (-0.75, -1.05), (-0.5, 0.72), (-1.2, 0.84), close: true,
    fill: _purple.transparentize(75%), stroke: (paint: _purple, thickness: 0.65pt))
  let vp = (0.02, -0.55)
  circle(vp, radius: 0.06, fill: _blue, stroke: none)
  content((0.16, -0.66), text(fill: _blue, $v$), anchor: "north-west")
  line(vp, (-1.12, 0.38), stroke: (paint: _red, thickness: 0.55pt))
  line(vp, (-1.62, -0.62), stroke: (paint: _red, thickness: 0.55pt))
  line(vp, (-2.65, 0.22), stroke: (paint: _red, thickness: 0.55pt))
  for p in ((-1.12, 0.38), (-1.62, -0.62), (-2.65, 0.22)) { circle(p, radius: 0.045, fill: _purple, stroke: none) }
  content((-1.1, 0.55), text(size: 8pt, fill: _purple, {$p_1$}))
  content((-1.72, -0.83), text(size: 8pt, fill: _purple, {$p_2$}))
  content((-3.45, 0.65), $X$, anchor: "east")
  content((-0.58, 0.95), text(size: 8pt, fill: _purple, {$H$}))
  // 右图：X^∨, H^∨, v^∨
  let e2 = _ellipse-pts(2.75, 0, 1.15, 0.52)
  line(..e2, close: true, fill: rgb("#f4d03f").lighten(15%), stroke: (paint: rgb("#b7950b"), thickness: 0.7pt))
  line((1.02, -0.72), (1.25, -0.75), (1.42, 0.55), (1.18, 0.6), close: true,
    fill: _blue.transparentize(78%), stroke: (paint: _blue, thickness: 0.65pt))
  let vpv = (-0.62, 0.05)
  circle(vpv, radius: 0.06, fill: _red, stroke: none)
  content((-0.78, 0.15), text(fill: _red, $v^∨$), anchor: "south-east")
  line(vpv, (1.32, 0.25), stroke: (paint: _red, thickness: 0.55pt))
  line(vpv, (2.05, 0.25), stroke: (paint: _red, thickness: 0.55pt))
  line(vpv, (3.35, -0.2), stroke: (paint: _red, thickness: 0.55pt))
  for q in ((1.32, 0.25), (2.05, 0.25), (3.35, -0.2)) { circle(q, radius: 0.045, fill: _purple, stroke: none) }
  content((1.28, 0.45), text(size: 8pt, fill: _purple, {$q_1$}))
  content((2.06, 0.45), text(size: 8pt, fill: _purple, {$q_2$}))
  content((4.05, 0.62), $X^∨$, anchor: "west")
  content((1.0, 0.84), text(size: 8pt, fill: _blue, {$H^∨$}))
})

// ================= 第 5 章 =================
// 图 5.1：∞-范数下球面与立方体的接触（面、顶点、棱三种情形）
#let fig-5-1() = canvas({
  import draw: *
  set-style(stroke: (paint: _ink, thickness: 0.6pt))
  let panel(ox, kind) = {
    // 绿色球面
    circle((ox, -0.15), radius: 0.72, fill: rgb("#1e8f4e"), stroke: (paint: rgb("#0f6b3c"), thickness: 0.7pt))
    circle((ox - 0.18, 0.12), radius: 0.48, fill: rgb("#3ab56b").transparentize(35%), stroke: none)
    // 立方体（透视投影）
    let a = 0.52
    let top = 0.48
    let cy = 0.72
    // 后面虚线
    line((ox - a + 0.14, cy - a + 0.08), (ox + a + 0.14, cy - a + 0.08), dash: "dashed", stroke: (paint: luma(120), thickness: 0.5pt))
    line((ox + a + 0.14, cy - a + 0.08), (ox + a + 0.14, cy + a + 0.04), dash: "dashed", stroke: (paint: luma(120), thickness: 0.5pt))
    line((ox + a - 0.06, cy + a - 0.06), (ox + a + 0.14, cy + a + 0.04), stroke: (paint: luma(120), thickness: 0.5pt))
    // 前面
    let y0 = cy - a - 0.08
    let y1 = cy + a - 0.12
    let x0 = ox - a - 0.06
    let x1 = ox + a - 0.06
    line((x0, y0), (x1, y0), (x1, y1), (x0, y1), close: true, stroke: (paint: _ink, thickness: 0.7pt))
    // 顶面连接
    line((x0, y1), (x0 + 0.14, y1 + 0.12), stroke: (paint: _ink, thickness: 0.7pt))
    line((x1, y1), (x1 + 0.14, y1 + 0.12), stroke: (paint: _ink, thickness: 0.7pt))
    line((x0 + 0.14, y1 + 0.12), (x1 + 0.14, y1 + 0.12), stroke: (paint: _ink, thickness: 0.7pt))
    line((x0, y0), (x0 + 0.14, y0 + 0.12), stroke: (paint: _ink, thickness: 0.7pt))
    line((x0 + 0.14, y0 + 0.12), (x0 + 0.14, y1 + 0.12), stroke: (paint: _ink, thickness: 0.7pt))
    line((x1, y0), (x1 + 0.14, y0 + 0.12), dash: "dashed", stroke: (paint: luma(120), thickness: 0.5pt))
    line((x0 + 0.14, y0 + 0.12), (x1 + 0.14, y0 + 0.12), dash: "dashed", stroke: (paint: luma(120), thickness: 0.5pt))
    // 数据点 u（白色）
    circle((ox, 0.42), radius: 0.075, fill: white, stroke: (paint: luma(80), thickness: 0.6pt))
    // 接触点 x*（叉号或圆点）
    if kind == "facet" {
      line((ox - 0.12, 0.15), (ox + 0.12, 0.15), stroke: (paint: _red, thickness: 1.4pt))
      line((ox, 0.04), (ox, 0.27), stroke: (paint: _red, thickness: 1.4pt))
    } else if kind == "vertex" {
      let p = (ox - 0.06, 0.57)
      line((p.at(0) - 0.08, p.at(1) - 0.05), (p.at(0) + 0.08, p.at(1) + 0.05), stroke: (paint: _red, thickness: 1.4pt))
      line((p.at(0) - 0.08, p.at(1) + 0.05), (p.at(0) + 0.08, p.at(1) - 0.05), stroke: (paint: _red, thickness: 1.4pt))
    } else {
      let p = (ox + 0.37, 0.26)
      line((p.at(0) - 0.08, p.at(1) - 0.06), (p.at(0) + 0.08, p.at(1) + 0.06), stroke: (paint: _red, thickness: 1.4pt))
      line((p.at(0) - 0.08, p.at(1) + 0.06), (p.at(0) + 0.08, p.at(1) - 0.06), stroke: (paint: _red, thickness: 1.4pt))
    }
  }
  panel(-2.55, "facet")
  panel(0.0, "vertex")
  panel(2.55, "edge")
})

// ================= 第 6 章 =================
// 图 6.2：单位法向量沿切线方向的变化与曲率中心
#let fig-6-2() = canvas({
  import draw: *
  set-style(stroke: (paint: _ink, thickness: 0.65pt))
  // 虚线圆（曲率圆）
  let cpts = _ellipse-pts(0, -0.35, 1.18, 1.18, n: 72)
  line(..cpts, close: true, stroke: (paint: luma(60), thickness: 0.65pt, dash: "dashed"))
  // 圆心（焦点）
  circle((0, -0.35), radius: 0.07, fill: luma(120), stroke: none)
  content((0.18, -0.55), anchor: "west", text(size: 8.2pt, fill: luma(60), {[曲率中心]}))
  // 绿色曲线（圆弧的上方一段）
  let arc = range(25).map(i => {
    let t = (100 + i * 3.2) * 1deg
    (1.34 * calc.cos(t), -0.35 + 0.86 * calc.sin(t))
  })
  line(..arc, stroke: (paint: _green, thickness: 1.4pt))
  // 曲线上的点 x
  let px = (0.28, 0.33)
  circle(px, radius: 0.065, fill: _ink, stroke: none)
  content((0.48, 0.45), $x$, anchor: "west")
  // 单位法向量 N(x)（红色，指向曲率中心）
  let nx = (-0.22, -0.55)
  line(px, (px.at(0) + nx.at(0), px.at(1) + nx.at(1)), stroke: (paint: _red, thickness: 1.1pt), mark: (end: "stealth", scale: 0.65))
  content((px.at(0) - 0.42, px.at(1) - 0.55), anchor: "east", text(size: 9pt, fill: _red, {$N(x)$}))
  // 切向量 T(x)（黄色）
  line(px, (px.at(0) + 0.72, px.at(1) - 0.05), stroke: (paint: _yellow.darken(15%), thickness: 1.1pt), mark: (end: "stealth", scale: 0.65))
  content((px.at(0) + 0.55, px.at(1) - 0.25), anchor: "north", text(size: 9pt, fill: _yellow.darken(25%), {$T(x)$}))
  // 变化后的法向量 Ndot(x)（红色，略向反切线方向倾斜）
  let nd = (0.10, -0.62)
  line(px, (px.at(0) + nd.at(0), px.at(1) + nd.at(1)), stroke: (paint: _red, thickness: 0.85pt, dash: "dotted"), mark: (end: "stealth", scale: 0.55))
  content((px.at(0) + 0.28, px.at(1) - 0.60), anchor: "north", text(size: 9pt, fill: _red, {$dot(N)(x)$}))
})

// ================= 第 10 章 =================
// 神经网络示意图辅助函数
#let _nn(ox, missing: ()) = canvas({
  import draw: *
  set-style(stroke: (paint: luma(90), thickness: 0.55pt))
  let xs = (-1.5, 1.5)
  let in_y = (1.05, 0.35, -0.35, -1.05)
  let h_y = (0.42, -0.42)
  let out_y = (0.82, 0.0, -0.82)
  // 输入层
  for (i, y) in in_y.enumerate() {
    circle((-1.9, y), radius: 0.13, fill: white, stroke: (paint: _ink, thickness: 0.75pt))
    content((-2.18, y), $x_#(i + 1)$, anchor: "east")
  }
  // 隐藏层
  for (j, y) in h_y.enumerate() {
    circle((0, y), radius: 0.13, fill: white, stroke: (paint: _ink, thickness: 0.75pt))
  }
  // 输出层
  for (k, y) in out_y.enumerate() {
    circle((1.9, y), radius: 0.13, fill: white, stroke: (paint: _ink, thickness: 0.75pt))
    content((2.18, y), $y_#(k + 1)$, anchor: "west")
  }
  // 全连接边（可缺少某些边）
  for (i, yi) in in_y.enumerate() {
    for (j, yj) in h_y.enumerate() {
      if not missing.contains(("ih", i, j)) {
        line((-1.77, yi), (-0.13, yj))
      }
    }
  }
  for (j, yj) in h_y.enumerate() {
    for (k, yk) in out_y.enumerate() {
      if not missing.contains(("ho", j, k)) {
        line((0.13, yj), (1.77, yk))
      }
    }
  }
  content((-1.9, 1.55), text(size: 8.2pt, {[输入层]}))
  content((0, 1.05), text(size: 8.2pt, {[隐藏层]}))
  content((1.9, 1.35), text(size: 8.2pt, {[输出层]}))
})

// 图 10.1：两层全连接神经网络
#let fig-10-1() = _nn(0)

// 图 10.2：不是全连接的两层神经网络
#let fig-10-2() = _nn(0, missing: (("ih", 0, 1), ("ih", 2, 0), ("ih", 3, 1), ("ho", 0, 2), ("ho", 1, 0)))

// ================= 第 11 章 =================
// 图 11.1：投掷硬币实验的概率树
#let fig-11-1() = canvas({
  import draw: *
  set-style(stroke: (paint: _ink, thickness: 0.65pt))
  let root = (-2.1, 0.0)
  let left = (-0.6, 0.75)
  let right = (-0.6, -0.75)
  let ll = (0.95, 1.25)
  let lr = (0.95, 0.35)
  let rl = (0.95, -0.35)
  let rr = (0.95, -1.25)
  line(root, left); line(root, right)
  line(left, ll); line(left, lr)
  line(right, rl); line(right, rr)
  content((root.at(0), root.at(1) + 0.2), text(size: 9pt, {$s$}))
  content((-1.35, 0.35), text(size: 9pt, {$s$}))
  content((-1.35, -0.38), text(size: 9pt, {$1 - s$}))
  content((0.28, 1.02), text(size: 9pt, {$s$}))
  content((0.28, 0.57), text(size: 9pt, {$1 - s$}))
  content((0.28, -0.57), text(size: 9pt, {$s$}))
  content((0.28, -1.02), text(size: 9pt, {$1 - s$}))
  for (p, y, lab) in ((ll, 1.25, $p_0$), (lr, 0.35, $p_1$), (rl, -0.35, $p_1$), (rr, -1.25, $p_2$)) {
    circle(p, radius: 0.045, fill: _ink, stroke: none)
    content((p.at(0) + 0.2, y), anchor: "west", text(size: 9pt, {lab}))
  }
  content((1.85, 1.25), anchor: "west", text(size: 8pt, {[两次正面]}))
  content((1.85, 0.35), anchor: "west", text(size: 8pt, {[一正一反]}))
  content((1.85, -0.35), anchor: "west", text(size: 8pt, {[一反一正]}))
  content((1.85, -1.25), anchor: "west", text(size: 8pt, {[两次反面]}))
})

// ================= 第 12 章 =================
// 图 12.1：2×2 矩阵 A 与 2×2×2 张量 B
#let fig-12-1() = canvas({
  import draw: *
  set-style(stroke: (paint: _ink, thickness: 0.75pt))
  // 左侧矩阵 A
  content((-2.4, 0), $A =$, anchor: "east")
  let gx = -2.3
  let gy = 0.0
  let s = 0.62
  line((gx, gy + s), (gx + 2 * s, gy + s), (gx + 2 * s, gy - s), (gx, gy - s), close: true)
  line((gx + s, gy + s), (gx + s, gy - s), dash: "dotted")
  line((gx, gy), (gx + 2 * s, gy), dash: "dotted")
  let vals = ("1", "2", "3", "4")
  for i in range(2) {
    for j in range(2) {
      let x = gx + (j + 0.5) * s
      let y = gy + (0.5 - i) * s
      content((x, y), text(size: 10pt, {vals.at(2 * i + j)}))
    }
  }
  // 右侧张量 B：前后两个 2×2 面
  content((0.1, 0), $B =$, anchor: "east")
  let ox = 0.35
  let oy = -0.05
  let s2 = 0.48
  let dx = 0.55
  let dy = 0.48
  // 后面（k = 2）
  let bx = ox + dx
  let by = oy + dy
  line((bx, by + s2), (bx + 2 * s2, by + s2), (bx + 2 * s2, by - s2), (bx, by - s2), close: true)
  line((bx + s2, by + s2), (bx + s2, by - s2), dash: "dotted")
  line((bx, by), (bx + 2 * s2, by), dash: "dotted")
  let vals2 = ("5", "6", "7", "8")
  for i in range(2) {
    for j in range(2) {
      content((bx + (j + 0.5) * s2, by + (0.5 - i) * s2), text(size: 10pt, {vals2.at(2 * i + j)}))
    }
  }
  // 前面（k = 1）
  line((ox, oy + s2), (ox + 2 * s2, oy + s2), (ox + 2 * s2, oy - s2), (ox, oy - s2), close: true)
  line((ox + s2, oy + s2), (ox + s2, oy - s2), dash: "dotted")
  line((ox, oy), (ox + 2 * s2, oy), dash: "dotted")
  for i in range(2) {
    for j in range(2) {
      content((ox + (j + 0.5) * s2, oy + (0.5 - i) * s2), text(size: 10pt, {vals.at(2 * i + j)}))
    }
  }
  // 连接前后面的虚线棱
  line((ox, oy + s2), (bx, by + s2), dash: "dotted")
  line((ox + 2 * s2, oy + s2), (bx + 2 * s2, by + s2), dash: "dotted")
  line((ox, oy - s2), (bx, by - s2), dash: "dotted")
  line((ox + 2 * s2, oy - s2), (bx + 2 * s2, by - s2), dash: "dotted")
})

// ================= 第 13 章 =================
// 图 13.1：标准位置与一般位置下的标定相机
#let fig-13-1() = canvas({
  import draw: *
  set-style(stroke: (paint: _ink, thickness: 0.65pt))
  // 左图：标准相机
  let c = (-2.6, -0.95)
  let p3 = (-0.25, 0.75)
  // 像平面 H（竖直线段）
  line((-1.65, -0.05), (-1.65, 1.05), stroke: (paint: _blue, thickness: 0.8pt))
  content((-1.78, 1.05), text(fill: _blue, $H$), anchor: "east")
  line(c, p3, stroke: (paint: _ink, thickness: 0.65pt))
  let pimg = (c.at(0) + (p3.at(0) - c.at(0)) * 0.52, c.at(1) + (p3.at(1) - c.at(1)) * 0.52)
  circle(pimg, radius: 0.055, fill: _red, stroke: none)
  content((pimg.at(0) - 0.15, pimg.at(1) - 0.18), anchor: "east", text(size: 8.5pt, fill: _red, {$C(x)$}))
  circle(p3, radius: 0.055, fill: _ink, stroke: none)
  content((p3.at(0) + 0.15, p3.at(1) + 0.04), anchor: "west", text(size: 8.5pt, {$x = (x, y, z)$}))
  circle(c, radius: 0.055, fill: _ink, stroke: none)
  content((c.at(0) + 0.1, c.at(1) + 0.02), $c$, anchor: "west")
  line((-2.0, -0.95), (-0.6, -0.95), stroke: (paint: luma(120), thickness: 0.5pt, dash: "dashed"))
  content((-0.55, -0.95), anchor: "west", text(size: 8pt, fill: luma(80), {$(0, 0, 1)$}))
  content((-1.65, -1.35), text(size: 8.5pt, {[标准位置]}))
  // 右图：任意标定相机
  let c2 = (1.0, -0.95)
  let p32 = (3.1, 0.78)
  let q1 = (1.8, 0.15)
  let q2 = (2.4, 1.25)
  let q3 = (1.3, 0.72)
  let q4 = (1.9, 1.82)
  line(q1, q2, q3, q4, close: true, fill: _blue.transparentize(82%), stroke: (paint: _blue, thickness: 0.7pt))
  content((2.45, 1.42), text(fill: _blue, $H$), anchor: "west")
  line(c2, p32, stroke: (paint: _ink, thickness: 0.65pt))
  let pimg2 = (1.78, 0.23)
  circle(pimg2, radius: 0.055, fill: _red, stroke: none)
  content((1.6, 0.35), anchor: "south-east", text(size: 8.5pt, fill: _red, {$C(x)$}))
  circle(p32, radius: 0.055, fill: _ink, stroke: none)
  content((p32.at(0) + 0.12, p32.at(1) + 0.05), $x$, anchor: "west")
  circle(c2, radius: 0.055, fill: _ink, stroke: none)
  content((c2.at(0) - 0.12, c2.at(1) + 0.02), $c$, anchor: "east")
  // 旋转平移箭头
  line((0.35, -0.25), (0.85, 0.15), stroke: (paint: _green, thickness: 0.7pt), mark: (end: "stealth", scale: 0.55))
  content((0.15, 0.0), text(size: 8.5pt, fill: _green, {$R, t$}))
  content((1.9, -1.35), text(size: 8.5pt, {[任意位置（旋转与平移）]}))
})

// 图 13.2：两个相机中心在对方图像中的像（对极点）
#let fig-13-2() = canvas({
  import draw: *
  set-style(stroke: (paint: _ink, thickness: 0.65pt))
  // 左像平面
  line((-2.2, 0.8), (-0.85, 0.62), (-0.7, -0.72), (-2.05, -0.5), close: true,
    fill: luma(235), stroke: (paint: _ink, thickness: 0.65pt))
  content((-1.9, 1.0), text(size: 8pt, {[图像平面 1]}))
  // 右像平面
  line((0.8, 0.78), (2.15, 0.92), (2.28, -0.55), (0.95, -0.72), close: true,
    fill: luma(235), stroke: (paint: _ink, thickness: 0.65pt))
  content((1.25, 1.1), text(size: 8pt, {[图像平面 2]}))
  // 相机中心与基线
  let c1 = (-1.6, -1.25)
  let c2 = (1.75, -1.25)
  circle(c1, radius: 0.065, fill: _ink, stroke: none)
  circle(c2, radius: 0.065, fill: _ink, stroke: none)
  content((c1.at(0), c1.at(1) - 0.15), $c_1$, anchor: "north")
  content((c2.at(0), c2.at(1) - 0.15), $c_2$, anchor: "north")
  line(c1, c2, stroke: (paint: luma(110), thickness: 0.5pt, dash: "dashed"))
  // 对极点（红点）
  let e1 = (-1.25, 0.05)
  let e2 = (1.42, 0.08)
  circle(e1, radius: 0.06, fill: _red, stroke: none)
  circle(e2, radius: 0.06, fill: _red, stroke: none)
  content((e1.at(0) + 0.15, e1.at(1) + 0.15), text(size: 9pt, fill: _red, {$e_1$}))
  content((e2.at(0) - 0.15, e2.at(1) + 0.15), anchor: "east", text(size: 9pt, fill: _red, {$e_2$}))
  // 由 c2 透过左图像点到 c1 的投影线，以及反向
  line(c2, e1, stroke: (paint: _red, thickness: 0.5pt))
  line(c1, e2, stroke: (paint: _red, thickness: 0.5pt))
  // 空间点与两条投影线
  let xpt = (0.0, 1.35)
  circle(xpt, radius: 0.055, fill: _ink, stroke: none)
  content((xpt.at(0), xpt.at(1) + 0.12), text(size: 9pt, {$x$}))
  line(c1, xpt, stroke: (paint: luma(80), thickness: 0.55pt))
  line(c2, xpt, stroke: (paint: luma(80), thickness: 0.55pt))
})
