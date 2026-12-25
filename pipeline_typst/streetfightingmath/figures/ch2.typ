// ============================================================
//  第 2 章插图：高斯曲线、椭圆、棱台、圆锥与抛体
//  所有图形均使用 CeTZ 0.5.3 重绘
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#let ink = luma(40)
#let pale = rgb("#dbe7f3")
#let accent = rgb("#1f4e79")

// 高斯钟形曲线：alpha 越大越窄
#let gauss-curve(alpha, xmax: 1.35, peak: 1.0) = {
  // 采样足够密的点，避免曲线出现折角
  let pts = range(0, 81).map(i => {
    let x = -xmax + 2 * xmax * i / 80
    (x, peak * calc.exp(-alpha * x * x))
  })
  line(..pts)
}

// 带 x 轴和刻度的钟形曲线
#let bell-panel(alpha, label, xmax: 1.35) = {
  set-style(stroke: (paint: ink, thickness: 0.75pt))
  line((-xmax, 0), (xmax + 0.15, 0), mark: (end: ">"))
  line((-xmax * 0.92, 0), (-xmax * 0.92, 1.25))
  set-style(stroke: (paint: accent, thickness: 1.05pt))
  gauss-curve(alpha, xmax: xmax)
  set-style(stroke: none)
  content((0, -0.22), [$0$])
  content((1, -0.22), [$1$])
  content((xmax * 0.62, 0.88), label, anchor: "west")
}

#let gauss-narrow() = canvas(length: 1cm, {
  import draw: *
  bell-panel(10, [$e^(-10 x^2)$], xmax: 1.2)
})

#let gauss-wide() = canvas(length: 1cm, {
  import draw: *
  bell-panel(0.1, [$e^(-x^2 \/ 10)$], xmax: 1.6)
})

// 椭圆：半长轴 a、半短轴 b
#let ellipse-fig() = canvas(length: 1cm, {
  import draw: *
  set-style(stroke: (paint: ink, thickness: 0.9pt), fill: none)
  circle((0, 0), radius: (1.9, 1.05))
  // 坐标轴（穿过椭圆中心）
  set-style(stroke: (paint: luma(60), thickness: 0.65pt))
  line((-2.35, 0), (2.35, 0), mark: (end: ">"))
  line((0, -1.35), (0, 1.35), mark: (end: ">"))
  set-style(stroke: none)
  content((1.45, -0.25), [$a$])
  content((-0.24, 0.8), [$b$])
})

// 截头棱锥：底面边长 b、顶面边长 a、高 h
#let frustum-3d() = canvas(length: 1cm, {
  import draw: *
  // 底面四边形（透视）
  let b1 = (-1.05, -0.92)
  let b2 = (0.82, -0.92)
  let b3 = (1.25, -0.34)
  let b4 = (-0.62, -0.34)
  // 顶面四边形
  let t1 = (-0.58, 0.52)
  let t2 = (0.48, 0.52)
  let t3 = (0.79, 0.86)
  let t4 = (-0.27, 0.86)

  set-style(stroke: (paint: ink, thickness: 0.9pt), fill: none)
  // 可见棱
  line(b1, b2, b3, t3, t2, b2)
  line(b2, t2)
  line(b1, b4, b3)
  line(b4, t4, t3)
  line(t1, t2, t3, t4, close: true)
  line(b1, t1)
  // 被遮挡的棱用虚线
  set-style(stroke: (paint: luma(80), thickness: 0.65pt, dash: ("dot", 2pt)))
  line(b4, b1)
  line(b3, b4)
  line(t4, t1)

  // 尺寸标注
  set-style(stroke: none)
  content((-0.02, 0.96), [$a$])
  content((0.18, -1.12), [$b$])
  // 高 h：右侧竖直双向箭头
  set-style(stroke: (paint: luma(70), thickness: 0.6pt))
  line((1.52, -0.92), (1.52, 0.86), mark: (start: ">", end: ">"))
  set-style(stroke: none)
  content((1.70, -0.03), [$h$])
})

// 三种简单情形：a=0（正棱锥）、b=0（倒棱锥）、a=b（长方体）
// 注意：CeTZ 的 translate 会累积变换，每个独立小图都用 group 隔离
#let frustum-cases() = canvas(length: 1cm, {
  import draw: *
  // 画一个带透视的方形台体；wt=0 为顶点在上的棱锥，wb=0 为顶点在下的倒棱锥
  let solid(center-x, wb, wt, h, top-label, side-label, ratio-label) = group({
    translate((center-x, 0))
    let off = 0.26
    let dep = 0.22
    let sq(w, y) = (
      (-w - off / 2, y),
      (w - off / 2, y),
      (w + off / 2, y + dep),
      (-w + off / 2, y + dep),
    )
    let bot = if wb > 0 { sq(wb, 0) } else { ((off / 2, dep / 2),) }
    let top = if wt > 0 { sq(wt, h) } else { ((off / 2, h + dep / 2),) }
    set-style(stroke: (paint: ink, thickness: 0.82pt), fill: none)
    // 底面与顶面
    if wb > 0 { line(..bot, close: true) }
    if wt > 0 { line(..top, close: true) }
    // 连接顶点/棱
    if wb > 0 and wt > 0 {
      for i in range(4) { line(bot.at(i), top.at(i)) }
    } else if wt == 0 {
      for b in bot { line(b, top.at(0)) }
    } else {
      for t in top { line(bot.at(0), t) }
    }
    // 高：中心虚线 + 标注
    set-style(stroke: (paint: luma(120), thickness: 0.55pt, dash: ("dot", 2pt)))
    line((off / 2, dep / 2), (off / 2, h + dep / 2))
    set-style(stroke: none)
    content((off / 2 + 0.14, h / 2), [$h$], anchor: "west")
    // 顶/底边长标签
    content((off / 2, h + dep + 0.24), top-label)
    content((off / 2, -0.30), side-label)
    // 退化情形标签
    content((off / 2, -0.68), ratio-label)
  })
  // a=0：底边 b，顶点在上
  solid(-2.6, 0.78, 0.0, 1.45, [$a=0$], [$b$], [])
  // b=0：顶边 a，顶点在下
  solid(0.0, 0.0, 0.78, 1.45, [$a$], [$b=0$], [])
  // a=b：上下同大的方台（长方体）
  solid(2.6, 0.78, 0.78, 1.45, [$a$], [$b$], [$a=b$])
})

// 三角形拼正方形 + 六个棱锥拼立方体
#let triangle-cube() = canvas(length: 1cm, {
  import draw: *
  // 左：两个直角三角形拼成正方形
  group({
    translate((-2.35, -0.75))
    set-style(stroke: (paint: ink, thickness: 0.85pt), fill: rgb("#eef3f8"))
    rect((0, 0), (1.55, 1.55))
    set-style(fill: none)
    line((0, 0), (1.55, 1.55))
    line((0, 0), (1.55, 0), (1.55, 1.55))
    set-style(stroke: none)
    content((0.58, 0.28), [$b$])
    content((1.72, 0.78), [$b$])
    content((0.78, -0.30), [$h=b$])
  })

  // 右：立方体线框，中心到顶点的连线表示六个棱锥
  group({
    translate((1.15, 0.02))
    let P(x, y, z) = (x + 0.38 * z, y + 0.26 * z)
    let v000 = P(0, 0, 0)
    let v100 = P(1.35, 0, 0)
    let v010 = P(0, 1.35, 0)
    let v110 = P(1.35, 1.35, 0)
    let v001 = P(0, 0, 1.15)
    let v101 = P(1.35, 0, 1.15)
    let v011 = P(0, 1.35, 1.15)
    let v111 = P(1.35, 1.35, 1.15)
    let c = (0.675 + 0.19 * 1.15, 0.675 + 0.13 * 1.15)

    set-style(stroke: (paint: ink, thickness: 0.8pt), fill: none)
    // 前后两个面
    line(v000, v100, v110, v010, close: true)
    line(v001, v101, v111, v011, close: true)
    for (a, b) in ((v000, v001), (v100, v101), (v110, v111), (v010, v011)) {
      line(a, b)
    }
    // 中心到各顶点的辅助线
    set-style(stroke: (paint: accent.transparentize(45%), thickness: 0.55pt, dash: ("dot", 1.8pt)))
    for v in (v000, v100, v110, v010, v001, v101, v111, v011) {
      line(c, v)
    }
    set-style(fill: accent, stroke: none)
    circle(c, radius: 0.05)
    set-style(stroke: none)
    content((0.68, -0.34), [$b=2, h=1$])
  })
})

// 圆锥模板：四分之三圆 + 两处粘贴边
#let sector-template(center, r, label) = group({
  translate(center)
  // 圆弧从 90° 逆时针扫到 360°，留出右上角缺口
  set-style(stroke: (paint: ink, thickness: 0.85pt), fill: none)
  arc((0, 0), start: 90deg, stop: 360deg, radius: r, anchor: "origin")
  line((0, r), (0, 0), (r, 0))
  // 两条粘贴边（灰色带）
  set-style(stroke: none, fill: luma(190))
  rect((0.055 * r, 0.12 * r), (0.17 * r, r), fill: luma(185))
  rect((0.12 * r, -0.17 * r), (r, -0.055 * r), fill: luma(185))
  set-style(stroke: (paint: ink, thickness: 0.6pt), fill: none)
  line((0, r), (0, 0), (r, 0))
  set-style(stroke: none)
  content((0.52 * r, 0.13 * r), label, anchor: "south")
})

#let cone-templates() = canvas(length: 1cm, {
  import draw: *
  sector-template((-1.8, 0.15), 1.0, [1 英寸])
  sector-template((1.4, 0.05), 1.9, [2 英寸])
})

// 单个小圆锥：口沿椭圆、两侧母线、内部虚线
#let cone-draw(r: 1.05, ry: 0.27, h: 1.9) = {
  set-style(stroke: (paint: ink, thickness: 0.85pt), fill: none)
  circle((0, 0), radius: (r, ry))
  line((-r, 0), (0, -h), (r, 0))
  set-style(stroke: (paint: luma(110), thickness: 0.55pt, dash: ("dot", 2pt)))
  line((0, 0), (0, -h))
}

#let cone-sketch() = canvas(length: 1cm, {
  import draw: *
  cone-draw()
})

// 收尾速度：阻力向上、重力向下
#let cone-forces() = canvas(length: 1cm, {
  import draw: *
  cone-draw(r: 0.95, ry: 0.24, h: 1.75)
  set-style(stroke: (paint: ink, thickness: 0.9pt))
  line((0, 0.06), (0, 0.62), mark: (end: ">"))
  line((0, -1.76), (0, -2.35), mark: (end: ">"))
  set-style(stroke: none)
  content((0.14, 0.48), [$F_"阻"$], anchor: "west")
  content((0.14, -2.17), [$W = m g$], anchor: "west")
})

// 抛体运动：速度 v、发射角 θ、水平射程 R
#let projectile-range() = canvas(length: 1cm, {
  import draw: *
  // 地面
  set-style(stroke: (paint: luma(120), thickness: 0.6pt))
  line((0, -0.42), (2.75, -0.42))
  // 抛物线轨迹（虚线）
  set-style(stroke: (paint: ink, thickness: 0.85pt, dash: (3pt, 2pt)))
  let pts = range(0, 61).map(i => {
    let t = i / 60
    (2.45 * t, 1.48 * t * (1 - t))
  })
  line(..pts)
  // 发射速度箭头与角度
  set-style(stroke: (paint: ink, thickness: 0.9pt))
  line((0, 0), (0.82, 0.82), mark: (end: ">"))
  set-style(stroke: (paint: luma(80), thickness: 0.55pt))
  arc((0, 0), start: 0deg, stop: 45deg, radius: 0.46, anchor: "origin")
  set-style(stroke: none)
  content((0.93, 0.86), [$v$])
  content((0.58, 0.20), [$theta$])
  // 射程标注
  set-style(stroke: (paint: ink, thickness: 0.65pt))
  line((0, -0.68), (2.45, -0.68), mark: (start: ">", end: ">"))
  set-style(stroke: (paint: luma(120), thickness: 0.5pt))
  line((0, -0.1), (0, -0.8))
  line((2.45, 0.0), (2.45, -0.8))
  set-style(stroke: none)
  content((1.22, -0.74), [$R$])
})
