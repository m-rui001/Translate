// 用 CeTZ 重绘书中若干关键示意图（中文标注，尽量忠实原图布局与比例）
#import "@preview/cetz:0.5.0": canvas, draw

// 通用：带实心箭头的线段（CeTZ 的标记默认继承 fill，这里显式填充为黑色）
#let _arr(a, b, c: black, th: 0.8pt) = {
  draw.line(a, b, stroke: th + c, mark: (end: (symbol: ">", fill: c)))
}

// ---------- 图 1.2 针孔相机 ----------
// 原图：左侧为暗箱与胶片，中间为针孔，右侧为穿过针孔形成的视景体。
#let fig-pinhole() = canvas(length: 0.82cm, {
  import draw: *
  let ink = rgb("#333333")
  // 暗箱：斜投影的长方体（正面 + 顶面 + 右侧面）
  let dx = 0.8; let dy = 0.42
  let front = ((-4.4, -1.0), (-1.0, -1.0), (-1.0, 1.0), (-4.4, 1.0))
  let back = front.map(((x, y)) => (x + dx, y + dy))
  line(front.at(2), front.at(3), back.at(3), back.at(2), close: true, fill: luma(232), stroke: 0.55pt + ink)
  line(front.at(1), front.at(2), back.at(2), back.at(1), close: true, fill: luma(222), stroke: 0.55pt + ink)
  line(front.at(0), front.at(1), back.at(1), back.at(0), close: true, fill: luma(246), stroke: 0.55pt + ink)
  line(front.at(0), front.at(1), front.at(2), front.at(3), close: true, stroke: 0.75pt + ink)
  line(back.at(0), back.at(1), back.at(2), back.at(3), close: true, stroke: 0.45pt + luma(155))
  for i in range(4) { line(front.at(i), back.at(i), stroke: 0.5pt + ink) }
  // 胶片：暗箱内部左侧的灰色矩形
  let film = ((-3.95, -0.29), (-3.2, -0.29), (-3.2, 0.71), (-3.95, 0.71))
  line(..film, close: true, fill: luma(150), stroke: 0.6pt + ink)
  // 针孔在暗箱右侧面中心
  let P = (-0.6, 0.21)
  circle(P, radius: 0.075, fill: white, stroke: 0.8pt + ink)
  // 胶片上下边缘穿过针孔，向右形成视景体
  let Ftop = (-3.2, 0.71); let Fbot = (-3.2, -0.29)
  let slope_top = (P.at(1) - Ftop.at(1)) / (P.at(0) - Ftop.at(0))
  let slope_bot = (P.at(1) - Fbot.at(1)) / (P.at(0) - Fbot.at(0))
  let x_far = 4.25
  let Ytop = P.at(1) + slope_top * (x_far - P.at(0))
  let Ybot = P.at(1) + slope_bot * (x_far - P.at(0))
  let x_near = 3.35
  let Ytop_n = P.at(1) + slope_top * (x_near - P.at(0))
  let Ybot_n = P.at(1) + slope_bot * (x_near - P.at(0))
  // 视景体内部浅灰色
  line(P, (x_near, Ybot_n), (x_far, Ybot), (x_far, Ytop), (x_near, Ytop_n), close: true,
       fill: rgb(232, 232, 232).transparentize(15%), stroke: none)
  // 四/两条边界光线
  line(Ftop, P, (x_far, Ytop), stroke: 0.55pt + ink)
  line(Fbot, P, (x_far, Ybot), stroke: 0.55pt + ink)
  // 右侧视景体截面：带纵深偏移的矩形框
  let off = (0.42, 0.22)
  let near_rect = ((x_near, Ybot_n), (x_far, Ybot), (x_far, Ytop), (x_near, Ytop_n))
  let back_rect = near_rect.map(((x, y)) => (x + off.at(0), y + off.at(1)))
  for i in range(4) { line(back_rect.at(i), back_rect.at(if i == 3 { 0 } else { i + 1 }), stroke: 0.45pt + luma(120)) }
  for i in range(4) { line(near_rect.at(i), back_rect.at(i), stroke: 0.4pt + luma(140)) }
  line(near_rect.at(0), near_rect.at(1), near_rect.at(2), near_rect.at(3), close: true, stroke: 0.65pt + ink)
  // 中文标注及指引线
  content((-4.55, 0.15), [胶片], anchor: "east")
  line((-4.0, 0.15), (-3.95, 0.15), stroke: 0.4pt + ink)
  content((-0.2, -1.42), [针孔], anchor: "north")
  line((-0.38, -0.72), (-0.28, -1.25), stroke: 0.45pt + luma(80))
  content((5.0, 0.85), [视景体], anchor: "west")
  line((4.75, 0.85), (4.55, 0.7), stroke: 0.4pt + ink)
})

// ---------- 图 2.3 四个事件的概率质量函数（PMF） ----------
// 原图：横轴 1..4，纵轴 0..1，蓝灰色空心柱，概率分别为 1/8、1/4、1/2、1/8。
#let fig-pmf() = canvas({
  import draw: *
  let axis = luma(110)
  let blue = rgb("#4b7fa4")
  let y0 = 0.45; let H = 3.5
  line((0.75, y0), (5.1, y0), stroke: 0.6pt + axis)
  line((0.75, y0), (0.75, y0 + H + 0.15), stroke: 0.6pt + axis)
  for (t, lab) in ((0.0, $0$), (0.5, $0.5$), (1.0, $1$)) {
    let y = y0 + t * H
    line((0.68, y), (0.82, y), stroke: 0.5pt + axis)
    content((0.58, y), lab, anchor: "east")
  }
  let ps = (0.125, 0.25, 0.5, 0.125)
  let xs = (1.55, 2.5, 3.45, 4.4)
  let bw = 0.72
  for (i, p) in ps.enumerate() {
    let x = xs.at(i)
    let top = y0 + p * H
    line((x - bw / 2, y0), (x - bw / 2, top), (x + bw / 2, top), (x + bw / 2, y0), stroke: 1.1pt + blue)
    content((x, y0 - 0.17), str(i + 1), anchor: "north")
  }
})

// ---------- 图 3.3 向量加法 ----------
// (a) 三角形法则；(b) 平行四边形法则。
#let fig-vector-add() = canvas({
  import draw: *
  let ink = rgb("#222222")
  // ---- (a) ----
  let O = (0.85, 0.45)
  let A = (2.25, 0.98)
  let B = (1.55, 2.35)
  _arr(O, A)
  _arr(A, B)
  _arr(O, B)
  content((1.58, 0.50), $bold(v)$, anchor: "north")
  content((2.28, 1.75), $bold(w)$, anchor: "west")
  content((0.92, 1.42), $bold(v) + bold(w)$, anchor: "east")
  content((1.45, 0.0), [(a)])
  // ---- (b) ----
  let O2 = (4.55, 0.45)
  let Av = (5.72, 0.92)
  let Bv = (3.98, 1.82)
  let Sv = (5.15, 2.29)
  line(Av, Sv, stroke: 0.55pt + luma(130))
  line(Bv, Sv, stroke: 0.55pt + luma(130))
  _arr(O2, Av)
  _arr(O2, Bv)
  _arr(O2, Sv)
  content((5.38, 0.50), $bold(v)$, anchor: "north")
  content((3.58, 1.26), $bold(w)$, anchor: "east")
  content((4.72, 1.92), $bold(v) + bold(w)$, anchor: "east")
  content((4.85, 0.0), [(b)])
})

// ---------- 图 4.2 朗伯定律 ----------
// 两束截面积同为 A 的光束以不同角度照到表面：垂直入射覆盖 A1，斜入射覆盖更大的 A2。
#let fig-lambert() = canvas({
  import draw: *
  let ink = rgb("#222222")
  let surf = luma(100)
  line((0.2, 0.0), (6.4, 0.0), stroke: 0.7pt + surf)
  // ---- 垂直光束 ----
  let xc = 1.35; let w = 0.56; let L1 = 3.0
  line((xc - w/2, 0), (xc - w/2, L1), stroke: 0.7pt + ink)
  line((xc + w/2, 0), (xc + w/2, L1), stroke: 0.7pt + ink)
  for k in range(11) {
    let x = xc - w/2 + k * (w / 10)
    line((x, L1), (x, L1 - 0.13), stroke: 0.5pt + rgb("#e6b422"))
  }
  line((xc - w/2, L1), (xc + w/2, L1), stroke: 0.6pt + ink)
  line((xc - w/2, 0), (xc + w/2, 0), stroke: 2.2pt + ink)
  content((xc, L1 + 0.2), $A$, anchor: "south")
  content((xc, -0.22), $A_1$, anchor: "north")
  // ---- 斜入射光束 ----
  let th = 32deg
  let A2c = (3.55, 0.0)
  let P1 = (A2c.at(0) - w / (2 * calc.cos(th)), 0)
  let P2 = (A2c.at(0) + w / (2 * calc.cos(th)), 0)
  let d = (calc.sin(th), calc.cos(th))
  let pp = (calc.cos(th), -calc.sin(th))
  let L2 = 2.75
  let Q1 = (P1.at(0) + L2 * d.at(0), P1.at(1) + L2 * d.at(1))
  let Q2 = (Q1.at(0) + w * pp.at(0), Q1.at(1) + w * pp.at(1))
  line(P1, Q1, stroke: 0.7pt + ink)
  line(P2, Q2, stroke: 0.7pt + ink)
  line(Q1, Q2, stroke: 0.6pt + ink)
  for k in range(11) {
    let t = k / 10
    let pt = (Q1.at(0) + t * (Q2.at(0) - Q1.at(0)), Q1.at(1) + t * (Q2.at(1) - Q1.at(1)))
    line(pt, (pt.at(0) + 0.12 * d.at(0), pt.at(1) + 0.12 * d.at(1)), stroke: 0.5pt + rgb("#e6b422"))
  }
  line(P1, P2, stroke: 2.2pt + ink)
  // 法线
  let On = (3.0, 0.0)
  _arr(On, (On.at(0), On.at(1) + 1.55))
  content((On.at(0), On.at(1) + 1.72), $bold(n)$, anchor: "south")
  // 角度弧线与 theta 标签
  let arc-r = 0.80
  let arc-start = (On.at(0) + arc-r * calc.cos(90deg - th), On.at(1) + arc-r * calc.sin(90deg - th))
  arc(arc-start, start: 90deg - th, stop: 90deg, radius: arc-r, stroke: 0.55pt + ink)
  content((On.at(0) + 0.30, 0.95), $theta$, anchor: "east")
  // 光束内的传播方向箭头
  let a0 = (A2c.at(0) - 0.05, 0.42)
  let a1 = (a0.at(0) + 0.95 * d.at(0), a0.at(1) + 0.95 * d.at(1))
  _arr(a0, a1, th: 0.65pt)
  // 标注
  content((Q1.at(0) + 0.35, Q1.at(1) + 0.38), $A$, anchor: "south")
  content((A2c.at(0), -0.22), $A_2$, anchor: "north")
})

// ---------- 图 6.1 轴对齐包围盒与光线求交 ----------
// 原图：两对平板 x=x0,x1 与 y=y0,y1；一条光线穿过，标出进入和离开点。
#let fig-slab() = canvas({
  import draw: *
  let ink = rgb("#222222")
  let gr = luma(100)
  let x0 = 1.35; let x1 = 3.85; let y0 = 1.3; let y1 = 3.45
  line((x0, 0.25), (x0, 4.1), stroke: 0.55pt + gr)
  line((x1, 0.25), (x1, 4.1), stroke: 0.55pt + gr)
  line((0.35, y0), (4.85, y0), stroke: 0.55pt + gr)
  line((0.35, y1), (4.85, y1), stroke: 0.55pt + gr)
  // 光线参数
  let Pstart = (0.45, 0.62)
  let Pend = (4.55, 4.35)
  let dx = Pend.at(0) - Pstart.at(0); let dy = Pend.at(1) - Pstart.at(1)
  let tx0 = (x0 - Pstart.at(0)) / dx; let tx1 = (x1 - Pstart.at(0)) / dx
  let ty0 = (y0 - Pstart.at(1)) / dy; let ty1 = (y1 - Pstart.at(1)) / dy
  let tmin = calc.max(calc.min(tx0, tx1), calc.min(ty0, ty1))
  let tmax = calc.min(calc.max(tx0, tx1), calc.max(ty0, ty1))
  let Imin = (Pstart.at(0) + tmin * dx, Pstart.at(1) + tmin * dy)
  let Imax = (Pstart.at(0) + tmax * dx, Pstart.at(1) + tmax * dy)
  _arr(Pstart, Pend, th: 0.65pt)
  // 有效区间：近端取两对平板进入参数的最大值，远端取离开参数的最小值
  line(Imin, Imax, stroke: 1.7pt + ink)
  let pt(t) = (Pstart.at(0) + t * dx, Pstart.at(1) + t * dy)
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L; let uy = dy / L
  let px = -uy; let py = ux   // 垂直于光线的单位向量（指向左上）
  // 四个平板交点均用实心圆点标出
  for t in (tx0, tx1, ty0, ty1) {
    circle(pt(t), radius: 0.055, fill: ink, stroke: none)
  }
  // 两条带端部刻线的区间标注：x 区间对应一对 x 平板，y 区间对应一对 y 平板
  let bracket(t0, t1, off, label) = {
    let p0 = pt(t0); let p1 = pt(t1)
    let a0 = (p0.at(0) + off * px, p0.at(1) + off * py)
    let a1 = (p1.at(0) + off * px, p1.at(1) + off * py)
    line(a0, a1, stroke: 0.55pt + ink)
    for a in (a0, a1) {
      line((a.at(0) - 0.07 * px, a.at(1) - 0.07 * py), (a.at(0) + 0.07 * px, a.at(1) + 0.07 * py), stroke: 0.55pt + ink)
    }
    let mid = ((a0.at(0) + a1.at(0)) / 2, (a0.at(1) + a1.at(1)) / 2)
    content((mid.at(0) + off * px, mid.at(1) + off * py), label, anchor: if off < 0 { "south-east" } else { "north-west" })
  }
  bracket(tx0, tx1, -0.22, $x$)
  bracket(ty0, ty1, 0.22, $y$)
  content((x0, 0.05), $x_0$, anchor: "north")
  content((x1, 0.05), $x_1$, anchor: "north")
  content((0.25, y0), $y_0$, anchor: "east")
  content((0.25, y1), $y_1$, anchor: "east")
})

// ---------- 图 7.3 层次包围盒（BVH） ----------
// (a) 几何图元与空间划分；(b) 对应的 BVH 树。
#let fig-bvh() = canvas(length: 0.85cm, {
  import draw: *
  let ink = rgb("#222222")
  let gr = luma(130)
  // ---- (a) ----
  rect((0.2, 0.2), (3.0, 3.0), stroke: 0.7pt + ink)
  // 划分：先按 x 切分，再把右半区按 y 切分
  line((1.4, 0.2), (1.4, 3.0), stroke: 0.5pt + gr)
  line((1.4, 1.5), (3.0, 1.5), stroke: 0.5pt + gr)
  // 圆（左叶）
  circle((0.8, 0.85), radius: 0.42, stroke: 0.6pt + ink)
  // 三角形（右下叶）
  line((1.58, 0.5), (2.32, 1.28), (2.82, 0.62), close: true, stroke: 0.55pt + ink)
  // 四边形（右上叶）
  line((1.78, 1.72), (2.66, 2.76), (2.84, 2.12), (2.28, 1.68), close: true, stroke: 0.55pt + ink)
  content((1.6, -0.05), [(a)])
  // ---- (b) BVH 树 ----
  let root = (4.45, 2.85)
  let leafL = (3.65, 1.35)
  let innerR = (5.05, 2.0)
  let leafT = (4.35, 0.95)
  let leafR = (5.55, 0.95)
  line(root, leafL, stroke: 0.55pt + ink)
  line(root, innerR, stroke: 0.55pt + ink)
  line(innerR, leafT, stroke: 0.55pt + ink)
  line(innerR, leafR, stroke: 0.55pt + ink)
  // 内部节点
  circle(root, radius: 0.14, fill: white, stroke: 0.7pt + ink)
  circle(innerR, radius: 0.14, fill: white, stroke: 0.7pt + ink)
  // 叶子：圆、三角形、四边形
  circle((3.62, 0.85), radius: 0.30, stroke: 0.55pt + ink)
  line((4.08, 0.55), (4.32, 1.12), (4.58, 0.62), close: true, stroke: 0.5pt + ink)
  line((5.3, 0.62), (5.78, 1.18), (5.92, 0.82), (5.55, 0.55), close: true, stroke: 0.5pt + ink)
  // 叶子包围盒
  rect((3.28, 0.5), (3.96, 1.2), stroke: 0.4pt + gr)
  rect((4.03, 0.48), (4.63, 1.22), stroke: 0.4pt + gr)
  rect((5.23, 0.48), (6.0, 1.28), stroke: 0.4pt + gr)
  content((4.8, -0.05), [(b)])
})

// ---------- 图 9.2 BSDF 基本坐标设置 ----------
// 半球位于法线 n 一侧，切平面由 s、t 张成；原点处为着色点。
#let fig-bsdf() = canvas(length: 0.85cm, {
  import draw: *
  let ink = rgb("#222222")
  let gr = luma(140)
  // 表面平面（透视平行四边形）
  line((-3.5, 0.0), (3.0, 0.0), (4.3, 1.55), (-2.2, 1.55), close: true, fill: luma(249), stroke: 0.5pt + gr)
  // 中央深色表面邻域
  line((-1.55, 0.0), (1.55, 0.0), (2.45, 1.55), (-0.65, 1.55), close: true, fill: luma(98), stroke: none)
  // 上半球（灰色半圆）
  arc((2.45, 1.55), start: 0deg, stop: 180deg, radius: 1.55, mode: "CLOSE", fill: luma(228), stroke: 0.45pt + gr)
  // 原点及法线 n、切向量 s、t
  let O = (0.9, 1.0)
  circle(O, radius: 0.07, fill: ink, stroke: none)
  _arr(O, (O.at(0), O.at(1) + 2.0))
  content((O.at(0) + 0.15, O.at(1) + 2.12), $bold(n)$, anchor: "west")
  _arr(O, (O.at(0) - 1.7, O.at(1) - 0.55))
  content((O.at(0) - 1.86, O.at(1) - 0.68), $bold(t)$, anchor: "east")
  _arr(O, (O.at(0) + 1.6, O.at(1) + 0.13))
  content((O.at(0) + 1.78, O.at(1) + 0.16), $bold(s)$, anchor: "west")
})
