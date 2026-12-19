// ============================================================
//  《量子算法讲义》插图：用 CeTZ 0.5.3 重绘全部电路与示意图
//  所有坐标单位为 cm；中文注释说明结构。
// ============================================================
#let tgrid = grid
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *
#import "template.typ": eqn

// ---------- 通用绘图小工具 ----------
#let wire(y, x0, x1, thickness: 0.65pt) = line((x0, y), (x1, y), stroke: (paint: luma(20), thickness: thickness))

#let gate-box(x, y, w, h, label, size: 8pt) = {
  rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: white, stroke: (paint: luma(20), thickness: 0.7pt))
  content((x, y), text(size: size, label), anchor: "center")
}

#let round-gate(x, y, label, size: 6.8pt) = {
  rect((x - 0.3, y - 0.21), (x + 0.3, y + 0.21), radius: 0.19, fill: white, stroke: (paint: luma(20), thickness: 0.65pt))
  content((x, y), text(size: size, label), anchor: "center")
}

#let cdot(x, y, r: 0.075) = circle((x, y), radius: r, fill: luma(15), stroke: none)

#let vdots(x, y0, y1, r: 0.03) = {
  for i in range(3) {
    circle((x, y0 + (y1 - y0) * i / 2), radius: r, fill: luma(20), stroke: none)
  }
}

// ---------- 图：Z_{2^n} 上的量子傅里叶变换电路（以 n = 4 为例） ----------
#let fig_qft() = canvas(length: 1cm, {
  let ys = (3.45, 2.65, 1.85, 1.05)
  for y in ys { wire(y, -0.35, 9.85) }
  // 输入与输出标签
  for (i, y) in ys.enumerate() {
    content((-0.5, y), [$|x_#{i}⟩$], anchor: "east")
    content((10.0, y), [$|z_#{3 - i}⟩$], anchor: "west")
  }
  // 最底行 x_3：先 H，然后依次受控于 x_2, x_1, x_0 的 R_2, R_3, R_4
  gate-box(0.55, ys.at(3), 0.56, 0.5, [$H$], size: 8.5pt)
  for (j, cx) in (1.45, 2.35, 3.25).enumerate() {
    let ctrl = 2 - j   // 控制行 x_2, x_1, x_0
    line((cx, ys.at(ctrl)), (cx, ys.at(3)), stroke: (paint: luma(20), thickness: 0.6pt))
    cdot(cx, ys.at(ctrl))
    round-gate(cx, ys.at(3), [$R_#{j + 2}$])
  }
  // 行 x_2
  gate-box(4.15, ys.at(2), 0.56, 0.5, [$H$], size: 8.5pt)
  for (j, cx) in (5.05, 5.95).enumerate() {
    let ctrl = 1 - j
    line((cx, ys.at(ctrl)), (cx, ys.at(2)), stroke: (paint: luma(20), thickness: 0.6pt))
    cdot(cx, ys.at(ctrl))
    round-gate(cx, ys.at(2), [$R_#{j + 2}$])
  }
  // 行 x_1
  gate-box(6.85, ys.at(1), 0.56, 0.5, [$H$], size: 8.5pt)
  line((7.75, ys.at(0)), (7.75, ys.at(1)), stroke: (paint: luma(20), thickness: 0.6pt))
  cdot(7.75, ys.at(0))
  round-gate(7.75, ys.at(1), [$R_2$])
  // 行 x_0
  gate-box(8.65, ys.at(0), 0.56, 0.5, [$H$], size: 8.5pt)
})

// ---------- 椭圆曲线绘图辅助 ----------
#let ell-segments(a, b, xmin, xmax, res: 220) = {
  // 返回正负两支的分段采样点（每段为 x,y 数组）
  let segs = ()
  for sgn in (1, -1) {
    let cur = ()
    for i in range(res + 1) {
      let x = xmin + (xmax - xmin) * i / res
      let v = x * x * x + a * x + b
      if v >= 0 {
        let y = sgn * calc.sqrt(v)
        cur.push((x, y))
      } else if cur.len() > 1 {
        segs.push(cur); cur = ()
      } else { cur = () }
    }
    if cur.len() > 1 { segs.push(cur) }
  }
  segs
}

#let ell-panel(a, b, xmin, xmax, ymin, ymax,
    w: 4.3, h: 3.5, label: none, xstep: 1, ystep: 1, show-ticks: true) = canvas(length: 1cm, {
  let tx(x) = (x - xmin) / (xmax - xmin) * w
  let ty(y) = (y - ymin) / (ymax - ymin) * h
  // 坐标轴与边框
  rect((0, 0), (w, h), stroke: (paint: luma(35), thickness: 0.55pt), fill: white)
  // x 轴（y=0）与 y 轴（x=0）若在范围内
  if ymin < 0 and ymax > 0 {
    line((0, ty(0)), (w, ty(0)), stroke: (paint: luma(140), thickness: 0.45pt))
  }
  if xmin < 0 and xmax > 0 {
    line((tx(0), 0), (tx(0), h), stroke: (paint: luma(140), thickness: 0.45pt))
  }
  // 曲线
  let segs = ell-segments(a, b, xmin, xmax)
  for seg in segs {
    line(..seg.map(p => (tx(p.at(0)), ty(p.at(1)))), stroke: (paint: luma(15), thickness: 0.75pt))
  }
  // 刻度
  if show-ticks {
    let xv = calc.floor(xmin / xstep) * xstep + xstep
    while xv < xmax - 0.01 {
      let px = tx(xv)
      line((px, 0), (px, -0.07), stroke: (paint: luma(35), thickness: 0.45pt))
      line((px, h), (px, h + 0.07), stroke: (paint: luma(35), thickness: 0.45pt))
      if px > 0.25 and px < w - 0.2 and calc.abs(xv) > 0.01 {
        content((px, -0.22), text(size: 6pt, fill: luma(40))[#xv], anchor: "center")
      }
      xv += xstep
    }
    let yv = calc.floor(ymin / ystep) * ystep + ystep
    while yv < ymax - 0.01 {
      let py = ty(yv)
      line((0, py), (-0.07, py), stroke: (paint: luma(35), thickness: 0.45pt))
      line((w, py), (w + 0.07, py), stroke: (paint: luma(35), thickness: 0.45pt))
      if py > 0.25 and py < h - 0.2 and calc.abs(yv) > 0.01 {
        content((-0.22, py), text(size: 6pt, fill: luma(40))[#yv], anchor: "center")
      }
      yv += ystep
    }
  }
  if label != none {
    content((w / 2, h + 0.32), text(size: 7.5pt, label), anchor: "center")
  }
})

// ---------- 图 7.1：R^2 上椭圆曲线的例子 ----------
#let fig_elliptic1() = tgrid(
  columns: 3,
  column-gutter: 0.35em,
  ell-panel(-2, 1, -2.1, 2.1, -2.3, 2.3, label: [$y^2 = x^3 - 2x + 1$]),
  ell-panel(-1, 1, -2.1, 2.1, -2.6, 2.6, label: [$y^2 = x^3 - x + 1$]),
  ell-panel(1, 1, -2.1, 2.1, -3.2, 3.2, label: [$y^2 = x^3 + x + 1$], ystep: 1),
)

// ---------- 图 7.2：椭圆曲线上的群运算 ----------
#let fig_elliptic2() = canvas(length: 1cm, {
  let xmin = -2.1; let xmax = 2.2; let ymin = -2.5; let ymax = 2.6
  let w = 5.4; let h = 4.6
  let tx(x) = (x - xmin) / (xmax - xmin) * w
  let ty(y) = (y - ymin) / (ymax - ymin) * h
  rect((0, 0), (w, h), stroke: (paint: luma(35), thickness: 0.55pt), fill: white)
  line((0, ty(0)), (w, ty(0)), stroke: (paint: luma(140), thickness: 0.45pt))
  line((tx(0), 0), (tx(0), h), stroke: (paint: luma(140), thickness: 0.45pt))
  // 曲线 y^2 = x^3 - 2x + 1
  for seg in ell-segments(-2, 1, xmin, xmax) {
    line(..seg.map(p => (tx(p.at(0)), ty(p.at(1)))), stroke: (paint: luma(15), thickness: 0.8pt))
  }
  // 取 P, Q 与第三交点 R，以及反射点 P+Q（数值为示意）
  let P = (-1.40, 1.028); let Q = (-0.50, 1.369)
  // 由直线 PQ 与曲线 y² = x³ - 2x + 1 的第三交点精确求得 R = -(P+Q)
  let m = (Q.at(1) - P.at(1)) / (Q.at(0) - P.at(0))
  let xr = m * m - P.at(0) - Q.at(0)
  let yr = m * (xr - P.at(0)) + P.at(1)
  let R = (xr, yr); let PQ = (xr, -yr)
  // 割线 PQ 延长至 R
  line((tx(-1.75), ty(m * (-1.75 - P.at(0)) + P.at(1))), (tx(2.2), ty(m * (2.2 - P.at(0)) + P.at(1))), stroke: (paint: luma(120), thickness: 0.5pt))
  // 从 R 到 P+Q 的竖直线（反射）
  line((tx(xr), ty(yr)), (tx(xr), ty(-yr)), stroke: (paint: luma(120), thickness: 0.5pt))
  for (pt, name, pos) in ((P, [$P$], (-0.18, 0.16)), (Q, [$Q$], (-0.05, 0.2)), (R, [$R$], (0.05, 0.2)), (PQ, [$P+Q$], (0.08, -0.32))) {
    cdot(tx(pt.at(0)), ty(pt.at(1)), r: 0.07)
    content((tx(pt.at(0)) + pos.at(0), ty(pt.at(1)) + pos.at(1)), text(size: 9pt, name), anchor: "center")
  }
})

// ---------- 图 18.1：经典能隙与量子上相位能隙示意 ----------
#let fig_gap() = canvas(length: 1cm, {
  // 复平面第一象限局部：横轴 Re(z)，纵轴 Im(z)
  line((-0.3, 0), (4.6, 0), stroke: (paint: luma(20), thickness: 0.6pt))
  line((0, -0.3), (0, 3.4), stroke: (paint: luma(20), thickness: 0.6pt))
  content((4.7, -0.25), [$op("Re")(z)$], anchor: "west")
  content((-0.25, 3.5), [$op("Im")(z)$], anchor: "south")
  content((4.6, 0.25), [$1$], anchor: "center")
  content((0.35, 3.25), [$1$], anchor: "center")
  // 单位圆弧与角度 θ
  let th = 0.9
  let pts = ()
  for i in range(41) {
    let a = th * i / 40
    pts.push((4 * calc.cos(a), 1.0 * calc.sin(a) * 3.0))
  }
  line(..pts, stroke: (paint: luma(150), thickness: 0.6pt))
  line((0, 0), (4, 0), stroke: (paint: luma(20), thickness: 0.6pt))
  let ex = 4 * calc.cos(th); let ey = 1.0 * calc.sin(th) * 3.0
  line((0, 0), (ex, ey), stroke: (paint: luma(20), thickness: 0.6pt))
  cdot(ex, ey, r: 0.07)
  line((ex, ey), (ex, 0), stroke: (paint: luma(120), thickness: 0.5pt))
  content((ex + 0.55, ey + 0.18), [$e^(i theta)$], anchor: "west")
  content((0.55, 0.4), [$theta$], anchor: "center")
  // 1 - cos θ 的括号标注
  line((ex, -0.28), (ex, -0.5), stroke: (paint: luma(120), thickness: 0.45pt))
  line((4, -0.28), (4, -0.5), stroke: (paint: luma(120), thickness: 0.45pt))
  line((ex, -0.42), (4, -0.42), stroke: (paint: luma(120), thickness: 0.45pt))
  content(((ex + 4) / 2, -0.72), [$1 - cos theta$], anchor: "center")
  content((4.9, 0.85), [经典能隙: #h(0.3em) $1 - cos theta$], anchor: "west")
  content((4.9, 0.35), [量子上相位: #h(0.3em) $theta$], anchor: "west")
})

// ---------- 图：广义相位估计电路 ----------
#let fig_gpe() = canvas(length: 1cm, {
  let y0 = 2.05; let y1 = 0.95
  wire(y0, -0.35, 7.2); wire(y1, -0.35, 7.2)
  // 输入态标签
  content((-0.5, y0), [$1/sqrt(k!) sum_(pi in S_k) |pi⟩$], anchor: "east")
  content((-0.5, y1), [$rho$], anchor: "east")
  // 受控 F_{S_k}：控制点在上方导线，多输出框跨越两条下方导线
  cdot(1.2, y0)
  line((1.2, y0), (1.2, 0.38), stroke: (paint: luma(20), thickness: 0.6pt))
  rect((0.95, 0.38), (3.75, 1.95), fill: white, stroke: (paint: luma(20), thickness: 0.7pt))
  content((2.35, 1.5), [$F_(S_k)$], anchor: "center")
  // 输出：顶行 |λ⟩，下面两条为多余输出
  content((4.1, y0), [$|lambda⟩$], anchor: "west")
  wire(0.72, 3.75, 5.4); wire(0.5, 3.75, 5.4)
  // 下方：受控置换 P(π)
  cdot(1.2, y1)
  line((1.2, y1), (1.2, 0.7), stroke: (paint: luma(20), thickness: 0.6pt))
  rect((0.95, 0.62), (1.65, 1.28), fill: white, stroke: (paint: luma(20), thickness: 0.7pt))
  content((1.3, 0.95), [$P(pi)$], anchor: "center")
  content((4.1, y1), [$rho$], anchor: "west")
  // 右侧多余输出线
  line((4.0, 0.72), (4.0, 0.72), stroke: none)
  content((5.0, 0.78), [$dots$], anchor: "center")
  content((5.0, 0.52), [$dots$], anchor: "center")
})

// ---------- 图：弱 Schur 采样电路 ----------
#let fig_schur() = canvas(length: 1cm, {
  let ys = (1.85, 1.25, 0.65)
  for y in ys { wire(y, -0.35, 5.3) }
  content((-0.5, ys.at(0)), [$|0⟩$], anchor: "east")
  content((-0.5, ys.at(1)), [$|rho⟩$], anchor: "east")
  gate-box(0.45, ys.at(0), 0.55, 0.45, [$H$], size: 8pt)
  // 受控 S 门（作用在下面两个寄存器上）
  cdot(1.7, ys.at(0))
  line((1.7, ys.at(0)), (1.7, 1.0), stroke: (paint: luma(20), thickness: 0.6pt))
  rect((1.42, 0.36), (2.5, 1.55), fill: white, stroke: (paint: luma(20), thickness: 0.7pt))
  content((1.96, 0.95), [$S$], anchor: "center")
  gate-box(3.4, ys.at(0), 0.55, 0.45, [$H$], size: 8pt)
  // 顶上导线输出测量/结果 λ
  content((5.5, ys.at(0)), [$lambda$], anchor: "west")
  content((5.5, ys.at(1)), [$rho_lambda$], anchor: "west")
})

// ---------- 图：粘合树图（glued trees） ----------
#let fig_trees() = canvas(length: 1cm, {
  // 二叉树的层数与结点坐标
  let dep = 5
  let left = ()
  let right = ()
  // 根结点
  left.push((0.0, 0.0)); right.push((10.0, 0.0))
  // 左树向右生长，右树向左生长；每层结点数 2^j
  // 为便于排版，5 层共 32 个叶结点过多，这里取 4 层（16 个叶子），保持示意结构。
  let levels = 4
  for j in range(1, levels + 1) {
    let cnt = calc.pow(2, j)
    let xl = 1.7 * j
    let xr = 10.0 - 1.7 * j
    let yspan = 1.4 * j
    for i in range(cnt) {
      let yy = -yspan / 2 + yspan * i / (cnt - 1)
      left.push((xl, yy)); right.push((xr, yy))
    }
  }
  // 画树的边
  for j in range(1, levels + 1) {
    let start = calc.pow(2, j) - 1
    let cnt = calc.pow(2, j)
    for i in range(cnt) {
      let par = calc.pow(2, j - 1) - 1 + calc.floor(i / 2)
      line((left.at(par).at(0), left.at(par).at(1)), (left.at(start + i).at(0), left.at(start + i).at(1)), stroke: (paint: luma(110), thickness: 0.35pt))
      line((right.at(par).at(0), right.at(par).at(1)), (right.at(start + i).at(0), right.at(start + i).at(1)), stroke: (paint: luma(110), thickness: 0.35pt))
    }
  }
  // 叶层之间加一个固定匹配（用模 2^levels 的错位配对模拟随机匹配）
  let leaf_start = calc.pow(2, levels) - 1
  let m = calc.pow(2, levels)
  for i in range(m) {
    let target = calc.rem(i * 5 + 3, m)
    let p = left.at(leaf_start + i); let q = right.at(leaf_start + target)
    line((p.at(0), p.at(1)), (q.at(0), q.at(1)), stroke: (paint: luma(150), thickness: 0.3pt))
  }
  // 结点
  for p in left { cdot(p.at(0), p.at(1), r: 0.055) }
  for p in right { cdot(p.at(0), p.at(1), r: 0.055) }
  // 入口与出口标签
  content((-0.45, 0), text(size: 6.8pt, font: "New Computer Modern")[入口], anchor: "east")
  content((10.45, 0), text(size: 6.8pt, font: "New Computer Modern")[出口], anchor: "west")
})

// ---------- 图：特征值曲线（p ∈ [0, π]） ----------
#let fig_mix17() = canvas(length: 1cm, {
  let w = 6.2; let h = 4.2
  rect((0, 0), (w, h), stroke: (paint: luma(35), thickness: 0.55pt), fill: white)
  line((0, h / 2), (w, h / 2), stroke: (paint: luma(160), thickness: 0.4pt))
  // 纵轴刻度 ±√2
  for (yy, lab) in ((0.0, [$ -sqrt(2) $]), (h, [$sqrt(2)$])) {
    content((-0.5, yy), text(size: 7pt, lab), anchor: "center")
  }
  content((-0.3, h / 2), [$0$], anchor: "east")
  // 横轴刻度 0, π/5, 2π/5, ..., π
  for k in range(6) {
    let px = w * k / 5
    content((px, -0.35), text(size: 7pt, if k == 0 { [$0$] } else if k == 5 { [$pi$] } else { [$#k pi/5$] }), anchor: "center")
  }
  content((w / 2, -0.75), [$p$], anchor: "center")
  // 用若干条单调下降曲线示意 λ = 2√2 cos p 的各支（含渐近线）
  let curves = (
    (0.0, 0.55, 1.4, 1), (0.2, 0.6, -0.1, 1), (0.4, 0.6, 0.45, 1), (0.6, 0.6, 0.2, 1), (0.8, 0.6, 0.55, 1), (1.0, 0.6, 0.15, 1)
  )
  for (t0, tw, yb, unused) in curves {
    let pts = ()
    for i in range(50) {
      let t = t0 + tw * i / 49
      let yv = calc.tan(calc.rem(t, 1) * calc.pi - 0.05)
      let yy = calc.max(-1.1, calc.min(1.1, 0.55 * yv + yb * 0.2))
      pts.push((w * calc.rem(t, 1.0), h / 2 + yy * h / 2.6))
    }
    // 避免跨过边界连线
    if t0 + tw <= 1.01 {
      line(..pts, stroke: (paint: luma(30), thickness: 0.55pt))
    }
  }
})

// ---------- 图：绝热优化中的谱隙 Δ(f) ----------
#let fig_adiab_delta() = canvas(length: 1cm, {
  let w = 5.2; let h = 4.0
  rect((0, 0), (w, h), stroke: (paint: luma(35), thickness: 0.55pt), fill: white)
  let ticklabs = ("0", "0.2", "0.4", "0.6", "0.8", "1")
  for k in range(6) {
    let px = w * k / 5
    line((px, 0), (px, 0.06), stroke: (paint: luma(35), thickness: 0.4pt))
    line((px, h), (px, h - 0.06), stroke: (paint: luma(35), thickness: 0.4pt))
    content((px, -0.35), text(size: 6.5pt)[#ticklabs.at(k)], anchor: "center")
  }
  for k in range(6) {
    let py = h * k / 5
    line((0, py), (0.06, py), stroke: (paint: luma(35), thickness: 0.4pt))
    line((w, py), (w - 0.06, py), stroke: (paint: luma(35), thickness: 0.4pt))
    content((-0.35, py), text(size: 6.5pt)[#ticklabs.at(k)], anchor: "center")
  }
  // Δ(f) 曲线：两端为 1，中点凹到很小
  let pts = ()
  for i in range(101) {
    let f = i / 100
    let d = calc.sqrt(calc.pow(2 * f - 1, 2) + 0.002)
    pts.push((f * w, d * h))
  }
  line(..pts, stroke: (paint: luma(20), thickness: 0.7pt))
  content((w / 2, -0.75), [$f(t\/T)$], anchor: "center")
  content((-0.45, h / 2), [$Delta(f)$], anchor: "east")
})

// ---------- 图：绝热优化中的插值调度 f(s) ----------
#let fig_adiab_sched() = canvas(length: 1cm, {
  let w = 5.2; let h = 4.0
  rect((0, 0), (w, h), stroke: (paint: luma(35), thickness: 0.55pt), fill: white)
  let ticklabs = ("0", "0.2", "0.4", "0.6", "0.8", "1")
  for k in range(6) {
    let px = w * k / 5
    line((px, 0), (px, 0.06), stroke: (paint: luma(35), thickness: 0.4pt))
    line((px, h), (px, h - 0.06), stroke: (paint: luma(35), thickness: 0.4pt))
    content((px, -0.35), text(size: 6.5pt)[#ticklabs.at(k)], anchor: "center")
  }
  for k in range(6) {
    let py = h * k / 5
    line((0, py), (0.06, py), stroke: (paint: luma(35), thickness: 0.4pt))
    line((w, py), (w - 0.06, py), stroke: (paint: luma(35), thickness: 0.4pt))
    content((-0.35, py), text(size: 6.5pt)[#ticklabs.at(k)], anchor: "center")
  }
  let pts = ()
  for i in range(201) {
    let s = i / 200
    let u = 2 * s - 1
    let f = 0.5 + 0.5 * u / calc.sqrt(u * u + 0.004)
    pts.push((s * w, f * h))
  }
  line(..pts, stroke: (paint: luma(20), thickness: 0.7pt))
  content((w / 2, -0.75), [$s$], anchor: "center")
  content((-0.45, h / 2), [$f(s)$], anchor: "east")
})

// ---------- 图：周期函数在有限区间上的采样 ----------
#let fig_period() = canvas(length: 1cm, {
  let n = 32
  let w = 9.5
  // 采样点：每个周期 r 个点，排列在一条直线上
  let r = 11
  for i in range(n) {
    let x = w * i / 31
    circle((x, 0), radius: 0.045, fill: luma(20), stroke: none)
  }
  // 上方标出周期 r 与余段
  line((0, 0.35), (w * 10 / 31, 0.35), stroke: (paint: luma(60), thickness: 0.5pt))
  line((0, 0.28), (0, 0.42), stroke: (paint: luma(60), thickness: 0.5pt))
  line((w * 10 / 31, 0.28), (w * 10 / 31, 0.42), stroke: (paint: luma(60), thickness: 0.5pt))
  content((w * 5 / 31, 0.55), [$r$], anchor: "center")
  content((0, -0.45), [$x_0$], anchor: "center")
  content((w * 10 / 31, -0.45), [$x_0 + r$], anchor: "center")
  content((w, -0.45), [$dots$], anchor: "center")
  content((w * 10 / 31 + 0.3, -0.75), [末尾余下 $N mod r$ 个点], anchor: "west")
})

// ---------- 图：Kauffman 括号的两种平滑方式与交叉号 ----------
#let fig_kauffman() = canvas(length: 1cm, {
  let xs = (0.0, 2.6, 5.2, 7.8)
  let labels = ([$0$-平滑], [$1$-平滑], [正交叉], [负交叉])
  for (idx, x) in xs.enumerate() {
    if idx == 0 {
      // 0-平滑：两条竖直股线
      line((x - 0.25, -0.55), (x - 0.25, 0.55), stroke: (paint: luma(20), thickness: 0.8pt))
      line((x + 0.25, -0.55), (x + 0.25, 0.55), stroke: (paint: luma(20), thickness: 0.8pt))
    } else if idx == 1 {
      // 1-平滑：上下两条连接弧
      arc((x, 0.55), start: 180deg, stop: 360deg, radius: 0.30, stroke: (paint: luma(20), thickness: 0.8pt))
      arc((x, -0.55), start: 0deg, stop: 180deg, radius: 0.30, stroke: (paint: luma(20), thickness: 0.8pt))
    } else if idx == 2 {
      // 正交叉：左下到右上为上线（断开下股），另一股在交叉处留白
      line((x - 0.42, -0.55), (x + 0.42, 0.55), stroke: (paint: luma(20), thickness: 0.8pt))
      line((x - 0.42, 0.55), (x - 0.10, 0.14), stroke: (paint: luma(20), thickness: 0.8pt))
      line((x + 0.10, -0.14), (x + 0.42, -0.55), stroke: (paint: luma(20), thickness: 0.8pt))
    } else {
      // 负交叉：左上到右下为上线
      line((x - 0.42, 0.55), (x + 0.42, -0.55), stroke: (paint: luma(20), thickness: 0.8pt))
      line((x - 0.42, -0.55), (x - 0.10, -0.14), stroke: (paint: luma(20), thickness: 0.8pt))
      line((x + 0.10, 0.14), (x + 0.42, 0.55), stroke: (paint: luma(20), thickness: 0.8pt))
    }
    content((x, 0.92), text(size: 7.5pt, labels.at(idx)), anchor: "center")
  }
  content((3.9, -1.15), text(size: 7pt)[交叉点按两种方式平滑后分别乘以 $t^(1\/4)$ 与 $t^(-1\/4)$], anchor: "center")
})

// ---------- 图：粘合树商空间中的链式结构 ----------
#let fig_chain() = canvas(length: 1cm, {
  let n = 7
  let labels = ( [入口], [$0$], [$1$], [$dots$], [$n-1$], [$n$], [$n+1$], [$dots$], [$2n$], [出口] )
  // 简化：画“entrance - col 0 - col 1 - ... - col n - col n+1 - ... - exit”的链
  let N = 9
  let w = 9.8
  for i in range(N + 1) {
    let x = w * i / N
    line((x, 0), (x, 0))
    circle((x, 0), radius: 0.05, fill: luma(20), stroke: none)
    content((x, -0.45), text(size: 6pt, if i == 0 { [入口] } else if i == N { [出口] } else if i == 1 { [col 0] } else if i == 2 { [col 1] } else if i == N - 2 { [col 2n] } else if i == N - 1 { [col 2n+1] } else { [$dots$] }), anchor: "center")
    if i < N {
      line((x + 0.05, 0), (w * (i + 1) / N - 0.05, 0), stroke: (paint: luma(90), thickness: 0.45pt))
      if i in (1, 2, N - 2) {
        content(((x + w * (i + 1) / N) / 2, 0.3), text(size: 6.5pt)[$sqrt(2)$], anchor: "center")
      }
    }
  }
})

// ---------- 图：一致环（agrees）的能隙 Δ(s)（n = 50） ----------
#let fig_adiab_ring() = canvas(length: 1cm, {
  let w = 5.6; let h = 4.0
  rect((0, 0), (w, h), stroke: (paint: luma(35), thickness: 0.55pt), fill: white)
  // 横轴刻度 s = 0, 0.2, ..., 1
  for k in range(6) {
    let px = w * k / 5
    line((px, 0), (px, 0.07), stroke: (paint: luma(35), thickness: 0.4pt))
    line((px, h), (px, h - 0.07), stroke: (paint: luma(35), thickness: 0.4pt))
    content((px, -0.35), text(size: 6.5pt)[#(k / 5)], anchor: "center")
  }
  // 纵轴刻度 Δ = 0, 0.5, ..., 4
  for k in range(9) {
    let val = k / 2
    let py = h * val / 4
    line((0, py), (0.07, py), stroke: (paint: luma(35), thickness: 0.4pt))
    line((w, py), (w - 0.07, py), stroke: (paint: luma(35), thickness: 0.4pt))
    content((-0.32, py), text(size: 6.2pt)[#val], anchor: "center")
  }
  // Δ(s) = 2 sqrt(s^2 + 4(1-s)^2 - 4 s(1-s) cos(π/50))
  let c = calc.cos(calc.pi / 50)
  let pts = ()
  for i in range(201) {
    let s = i / 200
    let d = 2 * calc.sqrt(s * s + 4 * (1 - s) * (1 - s) - 4 * s * (1 - s) * c)
    pts.push((s * w, d / 4 * h))
  }
  line(..pts, stroke: (paint: luma(20), thickness: 0.7pt))
  content((w / 2, -0.75), [$s$], anchor: "center")
  content((-0.48, h / 2), [$Delta(s)$], anchor: "east")
})

// ---------- 图：切比雪夫多项式比值 U_9(cos p) / U_8(cos p) ----------
#let fig_cheby_ratio() = canvas(length: 1cm, {
  let w = 5.8; let h = 4.4
  let mapx(x) = (x + 2) / 4 * w
  let mapy(y) = (y + 4) / 8 * h
  rect((0, 0), (w, h), stroke: (paint: luma(35), thickness: 0.55pt), fill: white)
  // 横轴刻度 x = -2, -1.5, ..., 2
  for k in range(9) {
    let xv = -2 + k / 2
    let px = mapx(xv)
    line((px, 0), (px, 0.07), stroke: (paint: luma(35), thickness: 0.4pt))
    line((px, h), (px, h - 0.07), stroke: (paint: luma(35), thickness: 0.4pt))
    content((px, -0.32), text(size: 6.0pt)[#xv], anchor: "center")
  }
  // 纵轴刻度 y = -4, -3, ..., 4
  for k in range(9) {
    let yv = -4 + k
    let py = mapy(yv)
    line((0, py), (0.07, py), stroke: (paint: luma(35), thickness: 0.4pt))
    line((w, py), (w - 0.07, py), stroke: (paint: luma(35), thickness: 0.4pt))
    content((-0.28, py), text(size: 6.0pt)[#yv], anchor: "center")
  }
  let ratio(x) = {
    if calc.abs(x) <= 1 {
      let th = calc.acos(x)
      calc.sin(9 * th) / calc.sin(8 * th)
    } else {
      let t = calc.ln(calc.abs(x) + calc.sqrt(x * x - 1))
      let sgn = if x < 0 { -1 } else { 1 }
      sgn * (calc.exp(9 * t) - calc.exp(-9 * t)) / (calc.exp(8 * t) - calc.exp(-8 * t))
    }
  }
  // U_8 的零点（极点）cos(jπ/9)，j=1..8，按从小到大排列
  let bounds = (-2.0,)
  for j in range(8, 0, step: -1) {
    bounds.push(calc.cos(j * calc.pi / 9))
  }
  bounds.push(2.0)
  for bi in range(bounds.len() - 1) {
    let a = bounds.at(bi); let b = bounds.at(bi + 1)
    let pts = ()
    for i in range(161) {
      let x = a + (b - a) * (i + 0.5) / 161
      let y = ratio(x)
      let yc = calc.max(-4, calc.min(4, y))
      pts.push((mapx(x), mapy(yc)))
    }
    line(..pts, stroke: (paint: luma(20), thickness: 0.65pt))
  }
  content((w / 2, -0.72), [$cos p$], anchor: "center")
  content((-0.45, h / 2), [$U_9 (cos p) \/ U_8 (cos p)$], anchor: "east")
})

// ---------- 式 (3.12)：MA 正规形下的 k-奇偶性矩阵转移图 ----------
#let fig_ma_transitions() = canvas(length: 1cm, {
  let m0 = $mat(delim: "(", 1, 0, 0; 0, 1, 0; 0, 0, 1)$
  let m1 = $mat(delim: "(", 1, 1, 0; 1, 1, 0; 0, 0, 0)$
  let m2 = $mat(delim: "(", 0, 0, 0; 1, 1, 0; 1, 1, 0)$
  let m3 = $mat(delim: "(", 1, 1, 0; 0, 0, 0; 1, 1, 0)$
  let thick = (paint: luma(15), thickness: 0.85pt)
  let arrow = (end: "stealth", scale: 0.75)
  // 四个等价类代表元（从左到右 k = 0, 1, 2, 3）
  content((0, 0), m0, anchor: "center")
  content((3.8, 0), m1, anchor: "center")
  content((7.6, 0), m2, anchor: "center")
  content((11.4, 0), m3, anchor: "center")
  // 左侧自环：Clifford 操作保持等价类不变
  bezier((-0.55, 0.58), (0.45, 0.58), (-0.95, 1.55), (0.95, 1.55), stroke: thick, mark: (end: "stealth", scale: 0.7))
  content((0, 1.9), [$C$], anchor: "center")
  // 直箭头：M0 --T--> M1
  line((0.95, 0), (2.85, 0), stroke: thick, mark: arrow)
  content((1.9, 0.42), [$T$], anchor: "center")
  // 上方弧线：M2 --T--> M1
  bezier((6.95, 0.55), (4.65, 0.55), (6.45, 1.2), (5.0, 1.15), stroke: thick, mark: arrow)
  content((5.75, 1.5), [$T$], anchor: "center")
  // 下方弧线：M1 --H--> M2
  bezier((4.65, -0.55), (6.95, -0.55), (5.0, -1.15), (6.45, -1.2), stroke: thick, mark: arrow)
  content((5.75, -1.5), [$H$], anchor: "center")
  // 直箭头：M2 --S--> M3
  line((8.55, 0), (10.45, 0), stroke: thick, mark: arrow)
  content((9.5, 0.42), [$S$], anchor: "center")
  // 顶部大弧线：M3 --T--> M1
  bezier((11.05, 0.65), (4.15, 0.68), (10.6, 2.15), (4.5, 2.05), stroke: thick, mark: arrow)
  content((7.6, 2.45), [$T$], anchor: "center")
})
