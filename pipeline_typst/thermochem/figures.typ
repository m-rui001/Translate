// ============================================================
//  用 CeTZ 重绘的关键示意图（中文标注，布局与原始插图核对）
//  坐标单位：画布长度 1 单位 = 0.85 cm
// ============================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 带箭头的线段
#let _arr(a, b, c: black, th: 0.7pt) = {
  draw.line(a, b, stroke: th + c, mark: (end: (symbol: ">", fill: c)))
}

// 轻量级坐标轴：从原点分别向右、向上，带箭头与轴标签
#let _axes(xmax, ymax, xlab, ylab) = {
  _arr((0, 0), (xmax, 0))
  _arr((0, 0), (0, ymax))
  draw.content((xmax + 0.15, -0.28), xlab, anchor: "north")
  draw.content((-0.22, ymax - 0.1), ylab, anchor: "east")
}

// ---------- 图 2.2.2 纯物质的压力–温度相图（示意） ----------
// 原图布局：左侧固相区，上方液相区，右下方气相区；三相点 tp 处三条共存曲线交汇，
// 气–液共存曲线终止于临界点 cp；虚线 ABCD 表示绕过临界点的连续状态变化路径。
#let fig-pt-phase() = canvas(length: 0.84cm, {
  import draw: *
  let ink = rgb("#222222")
  let dashed(pts) = line(..pts, stroke: (paint: ink, thickness: 0.55pt, dash: "dashed"))
  // 坐标轴
  _axes(6.1, 4.9, $T$, $p$)
  // 三相点与临界点
  let tp = (1.85, 1.05)
  let cp = (4.15, 2.95)
  // 固–气升华曲线：由低温低压伸向三相点
  let sub = ((0.45, 0.25), (0.85, 0.48), (1.25, 0.72), (1.55, 0.90), tp)
  line(..sub, stroke: 0.9pt + ink)
  // 固–液熔化曲线：由三相点向上略偏左（斜率为负的示意）
  let fus = (tp, (1.68, 1.75), (1.52, 2.75), (1.38, 4.35))
  line(..fus, stroke: 0.9pt + ink)
  // 液–气蒸发曲线：由三相点弯向临界点
  let vap = (tp, (2.15, 1.35), (2.55, 1.75), (3.0, 2.18), (3.55, 2.62), cp)
  line(..vap, stroke: 0.9pt + ink)
  // 两个特征点
  circle(tp, radius: 0.075, fill: ink, stroke: none)
  circle(cp, radius: 0.075, fill: ink, stroke: none)
  content((tp.at(0) - 0.10, tp.at(1) - 0.28), [tp], anchor: "north")
  content((cp.at(0) + 0.12, cp.at(1) - 0.28), [cp], anchor: "north")
  // 相区标注
  content((0.92, 2.45), [固相], anchor: "center")
  content((2.55, 4.45), [液相], anchor: "center")
  content((4.55, 1.05), [气相], anchor: "center")
  // 连续状态变化路径 A→B→C→D：绕过临界点，从液相过渡到气相
  let A = (2.50, 3.35); let B = (3.40, 3.95); let C = (4.80, 3.25); let D = (4.80, 2.10)
  dashed((A, B, C, D))
  circle(A, radius: 0.055, fill: white, stroke: 0.6pt + ink)
  circle(B, radius: 0.055, fill: white, stroke: 0.6pt + ink)
  circle(C, radius: 0.055, fill: white, stroke: 0.6pt + ink)
  circle(D, radius: 0.055, fill: white, stroke: 0.6pt + ink)
  content((A.at(0) - 0.14, A.at(1) + 0.02), $A$, anchor: "east")
  content((B.at(0) + 0.05, B.at(1) + 0.20), $B$, anchor: "south")
  content((C.at(0) + 0.06, C.at(1) + 0.15), $C$, anchor: "south")
  content((D.at(0) + 0.14, D.at(1) - 0.02), $D$, anchor: "west")
})

// ---------- 图 2.5.1 封闭理想气体系统在 p–V 平面上的三种路径 ----------
// (a) 曲线路径；(b) 等压膨胀（水平向右箭头）；(c) 等容降压（竖直向下箭头）。
#let _pv-panel(ox, label, kind) = {
  import draw: *
  let ink = rgb("#222222")
  translate((ox, 0))
  {
    _arr((0, 0), (2.25, 0), th: 0.65pt)
    _arr((0, 0), (0, 2.25), th: 0.65pt)
    content((2.42, -0.22), $V$, anchor: "north")
    content((-0.18, 2.05), $p$, anchor: "east")
    if kind == "curve" {
      // 向下凹的曲线，从左上到右下，路径箭头指示膨胀方向
      let pts = ((0.42, 1.85), (0.62, 1.62), (0.86, 1.38), (1.14, 1.15), (1.48, 0.95), (1.86, 0.78))
      line(..pts, stroke: 0.9pt + ink)
      circle(pts.first(), radius: 0.065, fill: ink, stroke: none)
      circle(pts.last(), radius: 0.065, fill: ink, stroke: none)
      let m = pts.at(3); let n = pts.at(4)
      _arr((m.at(0) + 0.06, m.at(1) + 0.07), (n.at(0) - 0.04, n.at(1) + 0.10), th: 0.65pt)
    } else if kind == "isobar" {
      let y = 1.55; let xa = 0.45; let xb = 1.88
      _arr((xa, y), (xb, y), th: 0.9pt)
      circle((xa, y), radius: 0.065, fill: ink, stroke: none)
      circle((xb, y), radius: 0.065, fill: ink, stroke: none)
    } else {
      let x = 1.15; let ya = 1.85; let yb = 0.55
      _arr((x, ya), (x, yb), th: 0.9pt)
      circle((x, ya), radius: 0.065, fill: ink, stroke: none)
      circle((x, yb), radius: 0.065, fill: ink, stroke: none)
    }
    content((1.10, -0.58), label, anchor: "north")
  }
  translate((-ox, 0))
}
#let fig-pv-paths() = canvas(length: 0.72cm, {
  _pv-panel(0.0, [(a)], "curve")
  _pv-panel(2.95, [(b)], "isobar")
  _pv-panel(5.90, [(c)], "isochor")
})

// ---------- 图 3.4.1 气缸–活塞装置示意 ----------
// 原图：左侧为被封闭气体（灰色区域）；活塞带斜线阴影，受气体压力 F_gas 向右，
// 外部环境向左施加 F_ext，摩擦向左施加 F_fric；下方标注活塞位置 x_pis。
#let fig-cylinder() = canvas(length: 0.78cm, {
  import draw: *
  let ink = rgb("#222222")
  // 气缸上下壁与左端壁
  line((0.25, 0.30), (5.75, 0.30), stroke: 1.1pt + ink)
  line((0.25, 0.30), (0.25, 2.75), stroke: 1.1pt + ink)
  line((0.25, 2.75), (5.75, 2.75), stroke: 1.1pt + ink)
  // 被封闭气体：灰色矩形，右边界到活塞左侧
  line((0.32, 0.37), (2.72, 0.37), (2.72, 2.68), (0.32, 2.68), close: true, fill: luma(225), stroke: none)
  // 活塞（斜线阴影）
  line((2.72, 0.33), (3.08, 0.33), (3.08, 2.72), (2.72, 2.72), close: true, fill: luma(238), stroke: 0.8pt + ink)
  for k in range(10) {
    let x0 = 2.74 + k * 0.032
    line((x0, 0.36), (x0 + 0.25, 2.69), stroke: 0.45pt + luma(110))
  }
  // 气体压力箭头（向右，指向活塞）
  _arr((1.15, 1.55), (2.55, 1.55), th: 0.8pt)
  content((1.10, 1.62), $F_("gas")$, anchor: "south")
  // 摩擦力箭头（向左，作用于活塞）
  _arr((4.25, 1.95), (3.20, 1.95), th: 0.8pt)
  content((4.32, 2.02), $F_("fric")$, anchor: "south")
  // 外力箭头（向左）
  _arr((4.25, 1.15), (3.20, 1.15), th: 0.8pt)
  content((4.32, 1.22), $F_("ext")$, anchor: "south")
  // 下方 x_pis 尺寸标注
  line((0.25, -0.20), (0.25, -0.62), stroke: 0.55pt + ink)
  line((2.90, -0.20), (2.90, -0.62), stroke: 0.55pt + ink)
  _arr((0.32, -0.42), (2.30, -0.42), th: 0.55pt)
  _arr((2.83, -0.42), (0.85, -0.42), th: 0.55pt)
  content((1.58, -0.72), $x_("pis")$, anchor: "north")
})

// ---------- 图 2.2.1 产生剪切应力的实验装置 ----------
// 上、下两块平板沿相反方向推动，夹在中间的相（灰色平行四边形）随之发生剪切形变。
#let fig-shear() = canvas(length: 0.80cm, {
  import draw: *
  let ink = rgb("#222222")
  // 中间相（灰色剪切平行四边形）
  line((1.55, 1.18), (3.85, 1.18), (4.25, 2.28), (1.95, 2.28), close: true, fill: luma(195), stroke: 0.8pt + ink)
  // 上平板
  line((1.0, 2.28), (4.5, 2.28), (4.5, 2.95), (1.0, 2.95), close: true, fill: white, stroke: 1.0pt + ink)
  // 下平板
  line((0.5, 0.30), (4.0, 0.30), (4.0, 0.97), (0.5, 0.97), close: true, fill: white, stroke: 1.0pt + ink)
  // 上板向右、下板向左的推力箭头
  _arr((0.10, 2.62), (0.90, 2.62), th: 0.9pt)
  _arr((4.95, 0.64), (4.20, 0.64), th: 0.9pt)
  content((2.90, 1.67), [相], anchor: "center")
})
