// 关键示意图的 CeTZ 重绘（按原书图重绘，图中文字中文化）
#import "@preview/cetz:0.3.4": canvas, draw

#let _ink = rgb("#1a1a1a")
#let _red = rgb("#d62728")
#let _green = rgb("#1a9850")
#let _orange = rgb("#e08a1e")
#let _blue = rgb("#1f5fa8")
#let _purple = rgb("#7b2cbf")
#let _gray = luma(95)

// 通用坐标轴：原点 (0,0)，x 轴到 xmax，y 轴到 ymax
#let _axes(xmax, ymax, xl, yl) = {
  draw.line((0, 0), (xmax, 0), stroke: 0.55pt + _ink, mark: (end: "stealth", scale: 0.35))
  draw.line((0, 0), (0, ymax), stroke: 0.55pt + _ink, mark: (end: "stealth", scale: 0.35))
  draw.content((xmax + 0.32, 0), text(size: 8pt, _ink)[#xl])
  draw.content((0, ymax + 0.3), text(size: 8pt, _ink)[#yl])
}

// 图 2.4 索洛模型中的动态
#let fig-2-4() = canvas(length: 0.98cm, {
  let xmax = 6.6; let ymax = 4.6
  _axes(xmax, ymax, [$k$], [净储蓄])
  let f(k) = 4.0 * (1 - calc.exp(-0.5 * k))
  let sf(k) = 0.5 * f(k)
  let dep(k) = 0.4 * k
  let pts-f = range(0, 41).map(i => { let k = 5.6 * i / 40; (k, f(k)) })
  let pts-sf = range(0, 41).map(i => { let k = 5.6 * i / 40; (k, sf(k)) })
  draw.line(..pts-f, stroke: 1.1pt + _orange)
  draw.line(..pts-sf, stroke: 1.1pt + _red)
  draw.line((0, 0), (4.45, dep(4.45)), stroke: 1.0pt + _green)
  // 均衡点与初始点
  let kstar = 4.45
  draw.line((kstar, 0), (kstar, sf(kstar)), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.line((0.85, 0), (0.85, sf(0.85)), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.content((kstar, -0.33), text(size: 8pt)[$k^*$])
  draw.content((0.85, -0.39), text(size: 8pt)[$k(0)$])
  draw.content((5.15, f(5.15) + 0.28), text(size: 8pt, _orange)[$f(k)$])
  draw.content((4.70, sf(4.70) + 0.32), text(size: 8pt, _red)[$s dot f(k)$])
  draw.content((3.45, 1.05), text(size: 8pt, _green)[$(n + delta) k$])
  // 动态方向箭头
  draw.line((1.05, 0), (1.35, 0), stroke: 0.7pt + _ink, mark: (end: "stealth", scale: 0.35))
  draw.line((4.15, 0), (3.85, 0), stroke: 0.7pt + _ink, mark: (end: "stealth", scale: 0.35))
})

// 图 2.6 储蓄率上升的影响
#let fig-2-6() = canvas(length: 0.98cm, {
  let xmax = 6.6; let ymax = 4.6
  _axes(xmax, ymax, [$k$], [净储蓄])
  let f(k) = 4.0 * (1 - calc.exp(-0.5 * k))
  let s1(k) = 0.40 * f(k)
  let s2(k) = 0.56 * f(k)
  let dep(k) = 0.4 * k
  let mk(fn, x) = range(0, 41).map(i => { let k = x * i / 40; (k, fn(k)) })
  draw.line(..mk(f, 5.6), stroke: 1.1pt + _orange)
  draw.line(..mk(s1, 5.6), stroke: (paint: _red, thickness: 0.9pt))
  draw.line(..mk(s2, 5.6), stroke: (paint: _red, thickness: 0.9pt, dash: "dashed"))
  draw.line((0, 0), (4.75, dep(4.75)), stroke: 1.0pt + _green)
  let k1 = 3.08; let k2 = 4.35
  draw.line((k1, 0), (k1, dep(k1)), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.line((k2, 0), (k2, dep(k2)), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.content((k1 - 0.22, -0.35), text(size: 8pt)[$k_1^*$])
  draw.content((k2 + 0.22, -0.35), text(size: 8pt)[$k_2^*$])
  draw.content((5.0, f(5.0) + 0.25), text(size: 8pt, _orange)[$f(k)$])
  draw.content((2.05, s2(2.05) + 0.45), text(size: 8pt, _red)[$s_2 f(k)$])
  draw.content((4.9, s1(4.9) - 0.35), text(size: 8pt, _red)[$s_1 f(k)$])
  draw.content((4.2, 2.15), text(size: 8pt, _green)[$(n + delta)k$])
})

// 图 3.1 资本的动态
#let fig-3-1() = canvas(length: 0.98cm, {
  let xmax = 6.4; let ymax = 4.6
  _axes(xmax, ymax, [$k$], [$c$])
  let c(k) = 2.1 * k - (1 / 3) * k * k
  let pts = range(0, 36).map(i => { let k = 5.4 * i / 35; (k, c(k)) })
  draw.line(..pts, stroke: 1.1pt + _ink)
  draw.content((4.35, c(4.35) + 0.55), text(size: 8pt)[$c = f(k) - n k$])
  // 位于曲线上方/下方的动态方向
  draw.line((1.1, 2.05), (1.45, 2.05), stroke: 0.7pt + _ink, mark: (end: "stealth", scale: 0.35))
  draw.line((3.9, 1.15), (4.25, 1.15), stroke: 0.7pt + _ink, mark: (end: "stealth", scale: 0.35))
  let kstar = 2.35
  let cstar = c(kstar)
  draw.line((kstar, 0), (kstar, cstar), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.line((0, cstar), (kstar, cstar), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.content((kstar, -0.35), text(size: 8pt)[$k^*$])
  draw.content((0.28, cstar + 0.3), text(size: 8pt)[$c^*$])
})

// 图 3.2 消费的动态（竖直线为 c-dot = 0）
#let fig-3-2() = canvas(length: 0.98cm, {
  let xmax = 6.4; let ymax = 4.6
  _axes(xmax, ymax, [$k$], [$c$])
  let kstar = 3.0
  draw.line((kstar, 0), (kstar, 4.15), stroke: (paint: _ink, thickness: 0.9pt, dash: "dashed"))
  draw.content((kstar, -0.35), text(size: 8pt)[$k^*$])
  // 左侧向上、右侧向下
  draw.line((1.1, 2.0), (1.1, 2.5), stroke: 0.7pt + _ink, mark: (end: "stealth", scale: 0.35))
  draw.line((4.4, 2.4), (4.4, 1.9), stroke: 0.7pt + _ink, mark: (end: "stealth", scale: 0.35))
  draw.content((4.9, 3.25), text(size: 8pt)[$dot(c) = 0$])
})

// 图 3.3 稳态
#let fig-3-3() = canvas(length: 0.98cm, {
  let xmax = 6.4; let ymax = 4.6
  _axes(xmax, ymax, [$k$], [$c$])
  let c(k) = 2.1 * k - (1 / 3) * k * k
  let pts = range(0, 36).map(i => { let k = 5.4 * i / 35; (k, c(k)) })
  draw.line(..pts, stroke: 1.1pt + _ink)
  let kstar = 3.0
  draw.line((kstar, 0), (kstar, 4.15), stroke: (paint: _ink, thickness: 0.9pt, dash: "dashed"))
  let cstar = c(kstar)
  draw.circle((kstar, cstar), radius: 0.075, fill: _ink)
  draw.content((kstar - 0.32, cstar + 0.3), text(size: 8pt)[$E$])
  draw.content((kstar, -0.35), text(size: 8pt)[$k^*$])
  draw.content((0.28, cstar + 0.3), text(size: 8pt)[$c^*$])
  draw.content((4.85, c(4.85) + 0.32), text(size: 8pt)[$dot(k) = 0$])
  draw.content((kstar + 0.32, 4.02), text(size: 8pt)[$dot(c) = 0$])
})

// 图 3.5 相位图
#let fig-3-5() = canvas(length: 0.98cm, {
  let xmax = 6.4; let ymax = 4.6
  _axes(xmax, ymax, [$k$], [$c$])
  let c(k) = 2.1 * k - (1 / 3) * k * k
  let pts = range(0, 36).map(i => { let k = 5.4 * i / 35; (k, c(k)) })
  draw.line(..pts, stroke: 1.1pt + _ink)
  let kstar = 3.0
  draw.line((kstar, 0), (kstar, 4.15), stroke: (paint: _ink, thickness: 0.9pt, dash: "dashed"))
  let cstar = c(kstar)
  // 鞍点路径（过均衡点的上升曲线）
  let sad(k) = cstar + 1.15 * (k - kstar)
  let sp = range(0, 21).map(i => { let k = 0.25 + 5.1 * i / 20; (k, sad(k)) })
  draw.line(..sp, stroke: 1.0pt + _red)
  draw.circle((kstar, cstar), radius: 0.075, fill: _ink)
  draw.content((kstar - 0.32, cstar + 0.3), text(size: 8pt)[$E$])
  draw.content((kstar, -0.35), text(size: 8pt)[$k^*$])
  draw.content((0.28, cstar + 0.3), text(size: 8pt)[$c^*$])
})

// 图 3.7 折现率的永久性下降
#let fig-3-7() = canvas(length: 0.98cm, {
  let xmax = 6.6; let ymax = 4.6
  _axes(xmax, ymax, [$k$], [$c$])
  let c(k) = 2.1 * k - (1 / 3) * k * k
  let pts = range(0, 36).map(i => { let k = 5.4 * i / 35; (k, c(k)) })
  draw.line(..pts, stroke: 1.1pt + _ink)
  let k1 = 2.6; let k2 = 3.6
  draw.line((k1, 0), (k1, 3.7), stroke: (paint: _gray, thickness: 0.5pt, dash: "dashed"))
  draw.line((k2, 0), (k2, 3.7), stroke: (paint: _red, thickness: 0.8pt, dash: "dashed"))
  let c1 = c(k1); let c2 = c(k2)
  draw.circle((k1, c1), radius: 0.07, fill: _ink)
  draw.circle((k2, c2), radius: 0.07, fill: _ink)
  draw.content((k1 - 0.28, c1 + 0.3), text(size: 8pt)[$E$])
  draw.content((k2 + 0.3, c2 + 0.38), text(size: 8pt)[$E'$])
  draw.content((k1 - 0.22, -0.35), text(size: 8pt)[$k_1^*$])
  draw.content((k2 + 0.22, -0.35), text(size: 8pt)[$k_2^*$])
  // 从旧均衡到新均衡的调整箭头
  draw.line((k1 + 0.08, c1 + 0.02), (k2 - 0.12, c2 + 0.05), stroke: 0.8pt + _blue, mark: (end: "stealth", scale: 0.4))
})

// 图 8.1 世代交叠模型的时间结构
#let fig-8-1() = canvas(length: 0.98cm, {
  let x0 = 1.3; let x1 = 6.8
  // 时间轴刻度
  for (i, lab) in ((0, [$t$]), (1, [$t+1$]), (2, [$t+2$])) {
    let x = x0 + (x1 - x0) * i / 2
    draw.line((x, 0.35), (x, 3.55), stroke: (paint: _gray, thickness: 0.35pt, dash: "dotted"))
    draw.content((x, -0.35), text(size: 8pt)[#lab])
  }
  // 第 1 代
  draw.rect((x0, 2.55), (x0 + (x1 - x0) / 2, 3.05), fill: _blue.lighten(75%), stroke: 0.5pt + _blue)
  draw.rect((x0 + (x1 - x0) / 2, 2.55), (x1, 3.05), fill: _orange.lighten(75%), stroke: 0.5pt + _orange)
  draw.content((x0 + (x1 - x0) / 4, 2.8), text(size: 8pt)[工作])
  draw.content((x0 + 3 * (x1 - x0) / 4, 2.8), text(size: 8pt)[退休])
  draw.content((0.6, 2.8), text(size: 8pt)[第 1 代])
  // 第 2 代
  draw.rect((x0 + (x1 - x0) / 2, 1.55), (x1, 2.05), fill: _blue.lighten(75%), stroke: 0.5pt + _blue)
  draw.rect((x1, 1.55), (x1 + (x1 - x0) / 2, 2.05), fill: _orange.lighten(75%), stroke: 0.5pt + _orange)
  draw.content((x0 + 3 * (x1 - x0) / 4, 1.8), text(size: 8pt)[工作])
  draw.content((x1 + (x1 - x0) / 4, 1.8), text(size: 8pt)[退休])
  draw.content((0.6, 1.8), text(size: 8pt)[第 2 代])
})

// 图 15.2 IS-LM 模型
#let fig-15-2() = canvas(length: 0.98cm, {
  let xmax = 6.4; let ymax = 4.5
  _axes(xmax, ymax, [$Y$], [$r$])
  // IS 曲线（向下）
  let is_(y) = 3.55 - 0.42 * y
  let lm(y) = 0.55 + 0.42 * y
  draw.line((0.6, is_(0.6)), (5.4, is_(5.4)), stroke: 1.05pt + _red)
  draw.line((0.5, lm(0.5)), (5.2, lm(5.2)), stroke: 1.05pt + _green)
  let ystar = 3.25
  let rstar = is_(ystar)
  draw.circle((ystar, rstar), radius: 0.075, fill: _ink)
  draw.line((ystar, 0), (ystar, rstar), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.line((0, rstar), (ystar, rstar), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.content((ystar, -0.36), text(size: 8pt)[$Y^*$])
  draw.content((-0.36, rstar), text(size: 8pt)[$r^*$])
  draw.content((ystar + 0.22, rstar + 0.3), text(size: 8pt)[$E$])
  draw.content((4.85, is_(4.85) - 0.35), text(size: 8pt, _red)[$"IS"$])
  draw.content((4.75, lm(4.75) + 0.3), text(size: 8pt, _green)[$"LM"$])
})

// 图 15.4 AS-AD 模型
#let fig-15-4() = canvas(length: 0.98cm, {
  let xmax = 6.4; let ymax = 4.5
  _axes(xmax, ymax, [$Y$], [$P$])
  let ad(y) = 4.0 - 0.55 * y + 0.06 * y * y
  let as_(y) = 0.55 + 0.38 * y
  draw.line((0.6, ad(0.6)), (5.4, ad(5.4)), stroke: 1.05pt + _red)
  draw.line((0.7, as_(0.7)), (5.0, as_(5.0)), stroke: 1.05pt + _green)
  let ystar = 3.1
  let pstar = as_(ystar)
  draw.circle((ystar, pstar), radius: 0.075, fill: _ink)
  draw.line((ystar, 0), (ystar, pstar), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.line((0, pstar), (ystar, pstar), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.content((ystar, -0.36), text(size: 8pt)[$Y^*$])
  draw.content((-0.36, pstar), text(size: 8pt)[$P^*$])
  draw.content((ystar + 0.22, pstar + 0.3), text(size: 8pt)[$E$])
  draw.content((1.1, ad(1.1) + 0.3), text(size: 8pt, _red)[$"AD"$])
  draw.content((4.25, as_(4.25) - 0.55), text(size: 8pt, _green)[$"AS"$])
})

// 图 16.2 Shapiro-Stiglitz 模型（无偷懒条件与劳动需求）
#let fig-16-2() = canvas(length: 0.98cm, {
  let xmax = 6.4; let ymax = 4.6
  _axes(xmax, ymax, [$L$], [$w$])
  let ld(l) = 4.05 - 0.55 * l
  draw.line((0.7, ld(0.7)), (4.9, ld(4.9)), stroke: 1.05pt + _green)
  // NSC：从 (0, 0.75) 起，向上弯曲趋于 Lbar
  let lbar = 4.9
  let nsc(l) = 0.75 + 0.22 * l + 2.3 * calc.pow(l / 4.75, 3.2)
  let pts = range(0, 41).map(i => { let l = 4.75 * i / 40; (l, nsc(l)) })
  draw.line(..pts, stroke: 1.05pt + _red)
  draw.line((lbar, 0.25), (lbar, 4.15), stroke: (paint: _ink, thickness: 0.6pt, dash: "dotted"))
  draw.line((0, 0.57), (lbar, 0.57), stroke: (paint: _ink, thickness: 0.5pt, dash: "dotted"))
  draw.content((lbar, -0.38), text(size: 8pt)[$overline(L)$])
  draw.content((0.2, 0.9), text(size: 8pt)[$overline(e)$])
  draw.content((0.75, 4.25), text(size: 8pt, _green)[$L^D$])
  draw.content((3.85, 4.25), text(size: 8pt, _red)[$"NSC"$])
  // 均衡点 E（NSC 与 LD 的交点）
  let le = 3.05
  let we = ld(le)
  draw.circle((le, we), radius: 0.075, fill: _ink)
  draw.content((le + 0.2, we + 0.28), text(size: 8pt)[$E$])
  // Lbar 与 LD 交点 E^w
  let wbar = ld(lbar)
  draw.circle((lbar, wbar), radius: 0.07, fill: _ink)
  draw.content((lbar - 0.32, wbar - 0.42), text(size: 8pt)[$E^w$])
})

// 图 19.1 Sidrauski 模型：m-dot 与 m 的关系
#let fig-19-1() = canvas(length: 0.98cm, {
  let xmax = 6.4; let ymax = 4.5
  let y0 = 2.0  // 横轴（m-dot = 0）
  draw.line((0, y0), (xmax, y0), stroke: 0.55pt + _ink, mark: (end: "stealth", scale: 0.35))
  draw.line((0, 0), (0, ymax), stroke: 0.55pt + _ink, mark: (end: "stealth", scale: 0.35))
  draw.content((xmax + 0.3, y0), text(size: 8pt)[$m$])
  draw.content((0, ymax + 0.3), text(size: 8pt)[$dot(m)$])
  // 过稳定点 (m*, 0) 的三次型曲线
  let mstar = 3.15
  let f(m) = 0.16 * calc.pow(m - mstar, 3) + 0.34 * (m - mstar)
  let pts = range(0, 41).map(i => { let m = 0.45 + 5.0 * i / 40; (m, y0 + f(m)) })
  draw.line(..pts, stroke: 0.95pt + _ink)
  draw.circle((mstar, y0), radius: 0.075, fill: _ink)
  draw.content((mstar, y0 - 0.34), text(size: 8pt)[$m^*$])
  // 沿曲线的方向箭头
  for m in (1.25, 1.7, 2.15, 2.55) {
    let y = y0 + f(m)
    draw.line((m - 0.13, y - 0.08), (m + 0.13, y + 0.08), stroke: 0.6pt + _ink, mark: (end: "stealth", scale: 0.32))
  }
  for m in (3.75, 4.15, 4.55, 4.95) {
    let y = y0 + f(m)
    draw.line((m - 0.13, y - 0.08), (m + 0.13, y + 0.08), stroke: 0.6pt + _ink, mark: (end: "stealth", scale: 0.32))
  }
})

// 图 21.1 零利率下限附近的货币政策动态
#let fig-21-1() = canvas(length: 0.98cm, {
  let xmax = 6.4; let ymax = 4.6
  // 原点置于 (2.2, 2.1)
  let ox = 2.2; let oy = 2.1
  draw.line((0, oy), (xmax, oy), stroke: 0.55pt + _ink, mark: (end: "stealth", scale: 0.35))
  draw.line((ox, 0), (ox, ymax), stroke: 0.55pt + _ink, mark: (end: "stealth", scale: 0.35))
  draw.content((xmax + 0.25, oy), text(size: 8pt)[$x$])
  draw.content((ox, ymax + 0.28), text(size: 8pt)[$pi$])
  draw.content((xmax - 0.15, oy - 0.35), text(size: 8pt)[$dot(x) = 0$])
  // 红色直线 pi-dot = 0
  draw.line((0.4, oy - 1.45), (5.8, oy + 1.55), stroke: 1.0pt + _red)
  draw.content((5.25, oy + 1.6), text(size: 8pt)[$dot(pi) = 0$])
  // 绿色水平线 x-dot' = 0
  let yg = oy + 0.95
  draw.line((0.6, yg), (5.0, yg), stroke: 1.0pt + _green)
  draw.content((5.15, yg - 0.28), text(size: 8pt)[$dot(x)' = 0$])
  let xd = 0.95 + ox
  draw.circle((xd, yg), radius: 0.07, fill: _ink)
  draw.content((xd - 0.08, yg + 0.3), text(size: 8pt)[$D$])
  draw.line((xd, oy), (xd, yg), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.content((ox - 0.3, oy - 0.35), text(size: 8pt)[$A$])
  // 箭头：不同区域的动态方向
  let arr(x, y, dx, dy) = draw.line((x, y), (x + dx, y + dy), stroke: 0.55pt + _ink, mark: (end: "stealth", scale: 0.3))
  arr(xd - 0.5, yg + 0.55, 0, 0.35)
  arr(xd - 0.5, yg + 0.55, -0.35, 0)
  arr(xd + 0.7, yg + 0.5, 0, -0.35)
  arr(xd + 0.7, yg + 0.5, -0.35, 0)
  arr(ox + 0.35, oy + 0.3, 0, 0.32)
  arr(ox + 0.35, oy + 0.3, 0.32, 0)
  arr(xd + 0.45, oy - 0.35, 0.32, 0)
  arr(xd + 0.45, oy - 0.35, 0, -0.3)
})

// 图 22.4 政府债务作为泡沫
#let fig-22-4() = canvas(length: 0.98cm, {
  let xmax = 6.4; let ymax = 4.5
  _axes(xmax, ymax, [$d$], [$dot(d)$])
  let y0 = 2.05
  let d0 = 3.2
  let f(d) = 0.5 * calc.pow(d - d0, 2)
  let pts = range(0, 41).map(i => { let d = 0.6 + 5.0 * i / 40; (d, y0 + f(d) - 0.75) })
  draw.line(..pts, stroke: 1.0pt + _red)
  // 横轴上的方向箭头
  let arr(x) = {
    draw.line((x - 0.18, y0), (x + 0.18, y0), stroke: 0.55pt + _ink, mark: (start: "stealth", end: "stealth", scale: 0.3))
  }
  let d1 = d0 - calc.sqrt(1.5); let d2 = d0 + calc.sqrt(1.5)
  // 使用手工刻度位置
  draw.line((1.55, y0 - 0.16), (1.55, y0 + 0.16), stroke: 0.45pt + _ink)
  draw.line((d0, y0 - 0.25), (d0, y0 + 0.25), stroke: (paint: _gray, thickness: 0.4pt, dash: "dashed"))
  // 左半区箭头向左、右半区箭头向右
  let xa = 1.25; let xb = 2.05
  draw.line((xb, y0), (xa, y0), stroke: 0.55pt + _ink, mark: (end: "stealth", scale: 0.3))
  let xc = 2.35; let xd = 3.05
  draw.line((xd, y0), (xc, y0), stroke: 0.55pt + _ink, mark: (end: "stealth", scale: 0.3))
  let xe = 3.4; let xf = 4.05
  draw.line((xe, y0), (xf, y0), stroke: 0.55pt + _ink, mark: (end: "stealth", scale: 0.3))
  let xg = 4.35; let xh = 5.0
  draw.line((xg, y0), (xh, y0), stroke: 0.55pt + _ink, mark: (end: "stealth", scale: 0.3))
  // 曲线最低点处向下的箭头
  draw.line((d0, y0 + 0.35), (d0, y0 + 0.75), stroke: 0.55pt + _ink, mark: (end: "stealth", scale: 0.3))
  // 曲线上方的公式
  draw.content((3.2, 3.15), text(size: 8pt)[$ - ((n - rho + gamma - delta) y) / (2 (rho + delta)(n + gamma)) $])
})
