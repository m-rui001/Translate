#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

// ============ 配色与 CeTZ 辅助 ============
#let c-b = rgb("#2b4f8a")
#let c-r = rgb("#c0392b")
#let c-g = rgb("#2e7d32")
#let c-k = rgb("#111111")

#let vlab(x, y, body, col: c-k) = draw.content((x, y), rotate(-90deg, text(size: 7pt, fill: col, body)))

#let lab(x, y, body, col: c-k, size: 7.5pt, frame: false) = {
  if frame {
    draw.content((x, y), box(fill: white, stroke: 0.4pt + col, inset: 1.3pt, text(size: size, fill: col, body)), anchor: "center")
  } else {
    draw.content((x, y), text(size: size, fill: col, body), anchor: "center")
  }
}

// ---------- 图 1 ----------
#let fig-19-1 = canvas(length: 1cm, {
  import draw: *
  // 上部分：三能级系统
  line((1.9, 4.9), (5.2, 4.9), stroke: 1.6pt + c-k)
  lab(1.55, 4.9, [2], frame: true, size: 8pt)
  line((0.35, 1.0), (2.3, 1.0), stroke: 1.6pt + c-b)
  lab(0.12, 1.0, [1], col: c-b, frame: true, size: 8pt)
  rect((0.8, 1.0), (1.15, 1.95), fill: white, stroke: 0.8pt + c-k)
  line((3.9, 2.3), (6.1, 2.3), stroke: 1.6pt + c-r)
  lab(3.55, 2.3, [3], col: c-r, frame: true, size: 8pt)
  rect((5.35, 2.3), (5.68, 3.2), fill: c-k, stroke: none)
  rect((2.2, 1.32), (4.35, 1.78), fill: white, stroke: 0.8pt + c-k)
  lab(4.65, 1.55, [4], frame: true, size: 8pt)
  // P 激光耦合能级 1–2
  line((1.95, 1.35), (2.5, 4.65), stroke: 1.8pt + c-b, mark: (start: "stealth", end: "stealth", scale: 0.45))
  lab(2.02, 3.05, [P], col: c-b, frame: true, size: 8pt)
  // S 激光耦合能级 2–3
  line((3.05, 4.65), (4.25, 2.55), stroke: 1.8pt + c-r, mark: (start: "stealth", end: "stealth", scale: 0.45))
  lab(3.85, 3.8, [S], col: c-r, frame: true, size: 8pt)
  // 2 → 4 的辐射（虚线）
  line((2.8, 4.75), (2.8, 1.9), stroke: (paint: c-k, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", scale: 0.4))
  // 蓝色虚线弧：由能级 1 指向能级 3 旁的黑色竖条
  bezier((0.98, 2.0), (0.2, 3.6), (2.6, 4.35), (5.5, 3.25), stroke: (paint: c-b, thickness: 0.85pt, dash: "dashed"), mark: (end: "stealth", scale: 0.42))
  // 下部分：分子束中的 S 在 P 之前
  line((2.55, -2.0), (2.55, -0.25), stroke: 1.8pt + c-r, mark: (end: "stealth", scale: 0.5))
  line((2.95, -2.0), (2.95, -0.05), stroke: 1.8pt + c-b, mark: (end: "stealth", scale: 0.5))
  line((0.3, -1.15), (6.35, -1.15), stroke: 3.4pt + c-k, mark: (end: "stealth", scale: 0.62))
  content((4.3, -0.72), text(size: 7.5pt)[分子束])
  lab(2.3, 0.05, [S], col: c-r, size: 8pt)
  lab(3.4, 0.18, [P], col: c-b, size: 8pt)
})

// ---------- 图 2 ----------
#let fig-19-2 = canvas(length: 1cm, {
  import draw: *
  // 坐标：x = 0.85 + 6.0 t，t∈[0,1]
  let X(t) = 0.85 + 6.0 * t
  let g(t, c, w) = calc.exp(-((t - c) / w) * ((t - c) / w))
  // 上：拉比频率
  line((0.8, 1.5), (0.8, 4.4), stroke: 0.9pt + c-k, mark: (end: "stealth", scale: 0.42))
  line((0.8, 1.5), (7.2, 1.5), stroke: 0.9pt + c-k, mark: (end: "stealth", scale: 0.42))
  vlab(0.32, 3.0, [拉比频率])
  lab(0.55, 1.5, [0], size: 7pt)
  lab(0.5, 3.82, [$Omega_0$], size: 7pt)
  content((6.95, 1.22), text(size: 7pt)[时间])
  // 虚线（S 与 P 的中心）
  line((X(0.34), 1.5), (X(0.34), 3.85), stroke: (paint: c-k, thickness: 0.7pt, dash: "dashed"))
  line((X(0.58), 1.5), (X(0.58), 3.85), stroke: (paint: c-k, thickness: 0.7pt, dash: "dashed"))
  let spts = ()
  let ppts = ()
  for i in range(0, 101) {
    let t = i / 100
    spts.push((X(t), 1.5 + 2.32 * g(t, 0.34, 0.105)))
    ppts.push((X(t), 1.5 + 2.32 * g(t, 0.58, 0.105)))
  }
  line(..spts, stroke: 1.2pt + c-r)
  line(..ppts, stroke: 1.2pt + c-b)
  lab(2.35, 4.15, [S], col: c-r, size: 8.5pt)
  lab(4.75, 4.15, [P], col: c-b, size: 8.5pt)
  // 下：布居数
  line((0.8, -1.1), (0.8, 1.25), stroke: 0.9pt + c-k, mark: (end: "stealth", scale: 0.42))
  line((0.8, -1.1), (7.2, -1.1), stroke: 0.9pt + c-k, mark: (end: "stealth", scale: 0.42))
  vlab(0.32, 0.15, [布居数])
  lab(0.55, -1.1, [0], size: 7pt)
  lab(0.55, 0.78, [1], size: 7pt)
  content((6.95, -1.38), text(size: 7pt)[时间])
  line((X(0.34), 1.5), (X(0.34), -1.1), stroke: (paint: c-k, thickness: 0.7pt, dash: "dashed"))
  line((X(0.58), 1.5), (X(0.58), -1.1), stroke: (paint: c-k, thickness: 0.7pt, dash: "dashed"))
  let p1 = ()
  let p2 = ()
  let p3 = ()
  for i in range(0, 101) {
    let t = i / 100
    let s = calc.clamp((t - 0.30) / 0.38, 0, 1)
    let sm = s * s * (3 - 2 * s)
    p1.push((X(t), -1.1 + 1.85 * (1 - sm)))
    p2.push((X(t), -1.1 + 1.85 * 0.012 * g(t, 0.49, 0.10)))
    p3.push((X(t), -1.1 + 1.85 * sm))
  }
  line(..p1, stroke: 1.2pt + c-b)
  line(..p2, stroke: 1.2pt + c-g)
  line(..p3, stroke: 1.2pt + c-r)
  lab(1.55, 0.2, [$P_1$], col: c-b, frame: true, size: 7.5pt)
  lab(3.55, -0.78, [$P_2$], col: c-g, frame: true, size: 7.5pt)
  lab(5.85, 0.2, [$P_3$], col: c-r, frame: true, size: 7.5pt)
})

// ---------- 图 3 ----------
#let fig-19-3 = canvas(length: 1cm, {
  import draw: *
  // 能级 2（上）、能级 1（下）、能级 3（中右）
  line((1.0, 4.1), (4.6, 4.1), stroke: 1.8pt + c-k)
  lab(0.72, 4.1, [2], frame: true, size: 8pt)
  line((0.6, 0.7), (4.9, 0.7), stroke: 1.8pt + c-k)
  lab(0.32, 0.7, [1], frame: true, size: 8pt)
  line((2.5, 1.95), (5.0, 1.95), stroke: 1.8pt + c-k)
  lab(2.2, 1.95, [3], frame: true, size: 8pt)
  // 激光激发（蓝）
  line((1.55, 0.88), (1.55, 3.9), stroke: 1.8pt + c-b, mark: (end: "stealth", scale: 0.5))
  vlab(1.05, 2.45, [激光激发], col: c-b)
  // 自发辐射（虚线）
  line((2.35, 3.9), (1.95, 0.9), stroke: (paint: c-k, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", scale: 0.42))
  line((3.25, 3.9), (3.25, 2.15), stroke: (paint: c-k, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", scale: 0.42))
  content((4.35, 3.0), text(size: 7pt)[自发辐射])
  // 碰撞弛豫（点线）
  line((2.8, 1.85), (2.2, 0.9), stroke: (paint: c-k, thickness: 0.8pt, dash: "dotted"), mark: (end: "stealth", scale: 0.42))
  content((4.35, 1.25), text(size: 7pt)[碰撞弛豫])
})

// ---------- 图 4 ----------
#let fig-19-4 = canvas(length: 1cm, {
  import draw: *
  // 束源
  rect((6.8, 0.4), (8.2, 1.6), fill: luma(205), stroke: 0.8pt + c-k, radius: 0.15)
  line((6.6, 1.75), (6.95, 1.55), stroke: 1.6pt + c-k)
  content((7.5, 0.15), text(size: 7pt)[Na₂ 束源])
  // 入射 Na₂ 束（橙）
  line((6.55, 1.82), (0.7, 5.25), stroke: 2.6pt + rgb("#d9822b"), mark: (end: "stealth", scale: 0.55))
  content((6.25, 2.75), text(size: 8pt, fill: rgb("#b5651d"))[Na₂])
  // Ar 束（红）
  line((8.7, 3.3), (0.55, 2.68), stroke: 2.2pt + c-r, mark: (end: "stealth", scale: 0.52))
  content((8.0, 3.65), text(size: 8pt, fill: c-r)[Ar])
  // 泵浦激光（蓝，向下）
  line((5.25, 5.95), (5.25, 1.3), stroke: 1.8pt + c-b, mark: (end: "stealth", scale: 0.5))
  content((6.35, 5.65), text(size: 7.5pt, fill: c-b)[泵浦激光])
  // 探测激光（绿，向上）
  line((3.3, 0.45), (3.3, 5.0), stroke: 1.8pt + c-g, mark: (end: "stealth", scale: 0.5))
  content((3.3, 0.15), text(size: 7.5pt, fill: c-g)[探测激光])
  // 散射的 Na₂ 束
  line((4.5, 3.0), (0.5, 4.25), stroke: 2.2pt + rgb("#d9822b"), mark: (end: "stealth", scale: 0.52))
  content((1.45, 5.55), text(size: 7.5pt, fill: rgb("#b5651d"))[散射 Na₂])
  // 散射角 ϑ
  arc((4.5, 3.0), start: 149deg, stop: 164deg, radius: 1.35, stroke: 0.8pt + c-k)
  content((2.7, 3.75), text(size: 8pt)[$theta.alt$])
})

// ---------- 图 5 ----------
#let fig-19-5 = canvas(length: 1cm, {
  import draw: *
  // 电子激发态上能级与自发辐射虚线
  line((1.2, 8.2), (3.7, 8.2), stroke: 1.6pt + c-k)
  line((3.1, 8.1), (3.1, 2.7), stroke: (paint: c-k, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", scale: 0.42))
  // 下能级流形 v''=0
  let ys = (0.55, 0.85, 1.15, 1.5, 2.45, 3.45, 4.3, 5.15)
  for y in ys {
    line((1.05, y), (3.45, y), stroke: 1.4pt + c-b)
  }
  // 绿色泵浦能级
  line((1.05, 1.85), (4.1, 1.85), stroke: 1.4pt + c-g)
  // 碰撞弛豫（由各转动能级指向 j''_pump）
  for y in (3.45, 2.45, 1.5, 1.15, 0.85, 0.55) {
    bezier((1.05, y), (0.15, y - 0.15), (0.15, 1.85), (1.0, 1.85), stroke: 0.75pt + c-g, mark: (end: "stealth", scale: 0.34))
  }
  // 探测（黑，向上，带断口）
  line((2.3, 2.6), (2.3, 8.05), stroke: 1.7pt + c-k, mark: (end: "stealth", scale: 0.5))
  line((2.05, 7.45), (2.55, 7.25), stroke: 1.2pt + c-k)
  line((2.05, 7.2), (2.55, 7.0), stroke: 1.2pt + c-k)
  lab(2.3, 6.35, [探测], frame: true, size: 7.5pt)
  lab(4.65, 2.45, [$j''_"probe"$], frame: true, size: 7.5pt)
  lab(4.65, 1.85, [$j''_"pump"$], frame: true, size: 7.5pt)
  // 泵浦（蓝，向上，带断口）
  line((7.0, 1.95), (7.0, 7.75), stroke: 1.9pt + c-b, mark: (end: "stealth", scale: 0.5))
  line((6.75, 7.05), (7.25, 6.85), stroke: 1.2pt + c-b)
  line((6.75, 6.8), (7.25, 6.6), stroke: 1.2pt + c-b)
  lab(7.0, 4.65, [泵浦], col: c-b, frame: true, size: 7.5pt)
  line((6.15, 7.9), (8.3, 7.9), stroke: 1.6pt + c-k)
  line((8.15, 7.8), (8.15, 4.5), stroke: (paint: c-k, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", scale: 0.42))
  content((1.7, 0.12), text(size: 7.5pt)[$v'' = 0$])
})

// ---------- 图 7 ----------
#let fig-19-7 = canvas(length: 0.88cm, {
  import draw: *
  // 坐标轴
  line((0.65, 0.25), (0.65, 5.75), stroke: 0.9pt + c-k, mark: (end: "stealth", scale: 0.42))
  line((0.65, 0.3), (6.9, 0.3), stroke: 0.9pt + c-k, mark: (end: "stealth", scale: 0.42))
  vlab(0.25, 3.1, [能量])
  content((6.7, 0.05), text(size: 8pt)[$R$])
  // 基态与电子激发态势能曲线
  let yg = ()
  let ye = ()
  for i in range(0, 131) {
    let rg = 1.48 + i * 0.038
    let re = 1.85 + i * 0.035
    yg.push((rg, 0.85 + 2.15 * calc.pow(1 - calc.exp(-1.15 * (rg - 2.3)), 2)))
    ye.push((re, 3.3 + 1.8 * calc.pow(1 - calc.exp(-1.05 * (re - 2.55)), 2)))
  }
  line(..yg, stroke: 1.1pt + c-k)
  line(..ye, stroke: 1.1pt + c-k)
  // 电子基态振动态
  let glev = ((1.0, 2.15, 2.55), (1.28, 2.05, 2.75), (1.58, 2.0, 2.98), (1.9, 1.95, 3.25), (2.25, 1.85, 3.65))
  for (y, x0, x1) in glev {
    line((x0, y), (x1, y), stroke: 1.2pt + c-k)
  }
  line((1.8, 2.55), (4.15, 2.55), stroke: 1.4pt + c-r)
  line((2.15, 1.0), (2.55, 1.0), stroke: 1.4pt + c-r)
  // 电子激发态振动态
  let elev = ((3.5, 2.3, 2.9), (3.75, 2.2, 3.15), (4.25, 2.06, 3.78), (4.5, 2.02, 4.15), (4.75, 1.99, 4.65))
  for (y, x0, x1) in elev {
    line((x0, y), (x1, y), stroke: 1.2pt + c-b)
  }
  // 能级 2（虚线蓝）
  line((2.12, 4.0), (3.43, 4.0), stroke: (paint: c-b, thickness: 1.3pt, dash: "dashed"))
  // P 与 S 转移
  line((2.3, 1.08), (2.6, 3.9), stroke: 1.8pt + c-b, mark: (end: "stealth", scale: 0.48))
  line((2.8, 3.9), (3.5, 2.62), stroke: 1.8pt + c-r, mark: (end: "stealth", scale: 0.48))
  lab(1.85, 1.0, [1], col: c-r, frame: true, size: 7.5pt)
  lab(2.35, 4.3, [2], col: c-b, frame: true, size: 7.5pt)
  lab(4.45, 2.55, [3], col: c-r, frame: true, size: 7.5pt)
  content((2.95, 0.6), text(size: 7.5pt)[$v'' = 0$])
  content((4.7, 2.12), text(size: 7.5pt)[$v'' = 31$])
})

// ---------- 图 8 ----------
#let fig-19-8 = canvas(length: 1cm, {
  import draw: *
  // 真空室（剖面）
  let outer = ((2.5, 1.0), (2.7, 2.35), (3.4, 3.15), (4.5, 3.55), (5.5, 3.65), (6.5, 3.55), (7.6, 3.15), (8.3, 2.35), (8.5, 1.0))
  let inner = ((3.0, 1.2), (3.15, 2.3), (3.75, 2.95), (4.65, 3.28), (5.5, 3.36), (6.35, 3.28), (7.25, 2.95), (7.85,2.3), (8.0, 1.2))
  line(..outer, close: true, fill: luma(225), stroke: 0.7pt + c-k)
  line(..inner, close: true, fill: white, stroke: none)
  circle((5.5, 2.05), radius: 0.32, fill: c-k, stroke: none)
  // 反射镜
  rect((0.95, 4.65), (1.15, 5.15), fill: luma(205), stroke: 0.7pt + c-k)
  rect((9.85, 4.65), (10.05, 5.15), fill: luma(205), stroke: 0.7pt + c-k)
  rect((0.95, 1.8), (1.15, 2.3), fill: luma(205), stroke: 0.7pt + c-k)
  rect((9.85, 1.8), (10.05, 2.3), fill: luma(205), stroke: 0.7pt + c-k)
  lab(0.65, 4.35, [$M_1$], size: 8pt)
  lab(10.4, 4.35, [$M_4$], size: 8pt)
  lab(0.6, 1.5, [$M_3$], size: 8pt)
  lab(10.4, 1.5, [$M_2$], size: 8pt)
  // 腔光线（红）
  line((1.1, 4.9), (9.9, 4.9), stroke: 1.3pt + c-r)
  line((9.9, 4.9), (1.1, 2.05), stroke: 1.3pt + c-r)
  line((1.1, 2.05), (9.9, 2.05), stroke: 1.3pt + c-r)
  line((9.9, 2.05), (1.1, 4.9), stroke: 1.3pt + c-r)
  // 泵浦激光（蓝）
  line((0.05, 5.4), (1.0, 4.95), stroke: 1.4pt + c-b, mark: (end: "stealth", scale: 0.45))
  line((1.15, 4.82), (9.85, 2.13), stroke: 0.8pt + c-b)
  line((9.9, 2.05), (1.15, 2.05), stroke: 0.8pt + c-b)
  line((1.0, 2.05), (0.05, 2.05), stroke: 1.4pt + c-b, mark: (end: "stealth", scale: 0.45))
  lab(0.45, 5.65, [$I_P$], size: 8pt)
  // 分子束激光输出（红）
  line((9.95, 4.95), (11.0, 5.45), stroke: 1.4pt + c-r, mark: (end: "stealth", scale: 0.45))
  lab(10.65, 5.7, [$I_"MB"$], size: 8pt)
  // 双折射滤光片 BF
  line((5.2, 5.45), (5.85, 4.8), stroke: 0.7pt + c-k)
  line((5.05, 5.3), (5.7, 4.65), stroke: 0.7pt + c-k)
  line((5.05, 5.3), (5.2, 5.45), stroke: 0.7pt + c-k)
  line((5.7, 4.65), (5.85, 4.8), stroke: 0.7pt + c-k)
  lab(5.45, 5.95, [BF], size: 8pt)
  arc((5.45, 5.05), start: 30deg, stop: 120deg, radius: 0.95, stroke: 0.8pt + c-k, mark: (end: "stealth", scale: 0.4))
  // Ar 气流与分子束
  line((2.4, 0.1), (2.4, 0.75), stroke: 1.0pt + c-k, mark: (end: "stealth", scale: 0.42))
  line((8.6, 0.1), (8.6, 0.75), stroke: 1.0pt + c-k, mark: (end: "stealth", scale: 0.42))
  lab(2.4, -0.25, [Ar], size: 8pt)
  lab(8.6, -0.25, [Ar], size: 8pt)
  line((5.5, -0.15), (5.5, 1.65), stroke: 1.0pt + c-k, mark: (end: "stealth", scale: 0.42))
  lab(5.5, -0.5, [分子束], size: 7.5pt)
  // 反射镜到腔体的支撑示意
  line((2.75, 1.15), (2.1, 1.15), stroke: 0.7pt + c-k)
  line((8.25, 1.15), (8.9, 1.15), stroke: 0.7pt + c-k)
})

// ---------- 图 10 ----------
#let fig-19-10 = canvas(length: 1cm, {
  import draw: *
  // ---- 左：实验装置 ----
  line((0.15, 3.35), (6.05, 3.35), stroke: 3.2pt + c-k, mark: (end: "stealth", scale: 0.6))
  content((2.7, 3.75), text(size: 7.5pt)[分子束])
  // 腔镜 M2、M3 与 S 光束
  rect((0.7, 4.6), (1.9, 4.82), fill: rgb("#7fa6c9"), stroke: 0.6pt + c-k)
  rect((0.7, 1.95), (1.9, 2.17), fill: rgb("#7fa6c9"), stroke: 0.6pt + c-k)
  lab(2.25, 4.7, [$M_2$], size: 8pt)
  lab(2.25, 2.05, [$M_3$], size: 8pt)
  lab(1.3, 5.25, [腔], size: 7.5pt)
  line((1.3, 2.15), (1.3, 4.6), stroke: 1.8pt + c-r)
  lab(1.55, 3.0, [S], col: c-r, size: 8pt)
  // 泵浦束 P
  line((1.3, 0.85), (1.3, 1.9), stroke: 1.9pt + c-b, mark: (end: "stealth", scale: 0.5))
  lab(1.05, 1.1, [P], col: c-b, size: 8pt)
  content((1.3, 0.45), text(size: 7.5pt)[泵浦束])
  // 阻挡元件 B
  line((2.75, 4.15), (1.75, 4.15), stroke: 1.5pt + c-k, mark: (end: "stealth", scale: 0.45))
  lab(3.05, 4.15, [B], size: 8pt)
  // 探测束与探测器
  line((4.35, 1.25), (4.35, 5.0), stroke: 1.8pt + c-g, mark: (end: "stealth", scale: 0.5))
  content((4.35, 0.85), text(size: 7.5pt, fill: c-g)[探测束])
  line((4.35, 3.9), (5.65, 4.75), stroke: (paint: c-g, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", scale: 0.42))
  rect((5.65, 4.6), (6.35, 5.15), fill: luma(205), stroke: 0.7pt + c-b)
  lab(6.0, 5.6, [探测器], size: 7.5pt)
  // ---- 右：能级方案 ----
  line((7.0, 0.9), (9.2, 0.9), stroke: 1.6pt + c-k)
  lab(6.72, 0.9, [1], frame: true, size: 8pt)
  content((8.15, 0.45), text(size: 7.5pt)[$v'' = 0$])
  rect((8.05, 1.45), (9.75, 1.75), fill: white, stroke: 0.8pt + c-k)
  lab(10.0, 1.6, [4], frame: true, size: 8pt)
  line((8.6, 2.55), (10.2, 2.55), stroke: 1.6pt + c-r)
  lab(10.45, 2.55, [3], frame: true, size: 8pt)
  content((9.4, 2.15), text(size: 7.5pt)[$v'' = 31$])
  line((7.0, 3.9), (9.2, 3.9), stroke: 1.6pt + c-k)
  lab(6.72, 3.9, [2], frame: true, size: 8pt)
  content((8.0, 4.25), text(size: 7.5pt)[$v' = 17$])
  line((7.9, 5.5), (10.4, 5.5), stroke: 1.6pt + c-k)
  lab(10.65, 5.5, [5], frame: true, size: 8pt)
  content((9.6, 5.85), text(size: 7.5pt)[$v'$])
  // P、S、探测跃迁
  line((7.35, 1.05), (7.35, 3.75), stroke: 1.8pt + c-b, mark: (end: "stealth", scale: 0.48))
  lab(7.35, 1.95, [P], col: c-b, frame: true, size: 8pt)
  line((9.25, 3.75), (9.25, 2.75), stroke: 1.8pt + c-r, mark: (end: "stealth", scale: 0.48))
  lab(8.95, 3.35, [S], col: c-r, frame: true, size: 8pt)
  line((9.85, 2.7), (9.85, 5.4), stroke: 1.7pt + c-g, mark: (end: "stealth", scale: 0.48))
  lab(9.85, 4.65, [探测], col: c-g, frame: true, size: 7.5pt)
  // 自发辐射（虚线）
  line((7.9, 3.8), (7.9, 1.85), stroke: (paint: c-k, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", scale: 0.42))
  line((10.25, 5.4), (10.25, 3.0), stroke: (paint: c-k, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", scale: 0.42))
})

// ---------- 图 11 ----------
#let fig-19-11 = canvas(length: 1cm, {
  import draw: *
  let g(t, c, w) = calc.exp(-((t - c) / w) * ((t - c) / w))
  // 左面板：S 在 P 之前
  line((0.5, 0.3), (0.5, 4.45), stroke: 0.9pt + c-k, mark: (end: "stealth", scale: 0.42))
  line((0.5, 0.3), (5.5, 0.3), stroke: 0.9pt + c-k, mark: (end: "stealth", scale: 0.42))
  vlab(0.15, 2.3, [光强])
  content((5.42, 0.02), text(size: 8pt)[$z$])
  let s1 = ()
  let p1 = ()
  for i in range(0, 101) {
    let t = i / 100
    s1.push((0.6 + 4.6 * t, 0.3 + 3.35 * g(t, 0.34, 0.105)))
    p1.push((0.6 + 4.6 * t, 0.3 + 3.35 * g(t, 0.58, 0.105)))
  }
  line(..s1, stroke: 1.2pt + c-k)
  line(..p1, stroke: 1.2pt + c-k)
  line((0.6 + 4.6 * 0.34, 0.3), (0.6 + 4.6 * 0.34, 3.68), stroke: (paint: c-k, thickness: 0.7pt, dash: "dashed"))
  lab(0.6 + 4.6 * 0.34, -0.12, [$z_A$], size: 7.5pt)
  lab(1.7, 4.1, [S], size: 8.5pt)
  lab(3.5, 4.1, [P], size: 8.5pt)
  // 右面板：轴线重合
  line((6.3, 0.3), (6.3, 4.45), stroke: 0.9pt + c-k, mark: (end: "stealth", scale: 0.42))
  line((6.3, 0.3), (11.4, 0.3), stroke: 0.9pt + c-k, mark: (end: "stealth", scale: 0.42))
  content((11.3, 0.02), text(size: 8pt)[$z$])
  let p2 = ()
  let s2 = ()
  for i in range(0, 101) {
    let t = i / 100
    p2.push((6.4 + 4.3 * t, 0.3 + 3.75 * g(t, 0.60, 0.11)))
    s2.push((6.4 + 4.3 * t, 0.3 + 3.35 * g(t, 0.60, 0.125)))
  }
  line(..p2, stroke: 1.2pt + c-k)
  line(..s2, stroke: 1.2pt + c-k)
  line((6.4 + 4.3 * 0.38, 0.3), (6.4 + 4.3 * 0.38, 1.55), stroke: (paint: c-k, thickness: 0.7pt, dash: "dashed"))
  lab(6.4 + 4.3 * 0.38, -0.12, [$z_A$], size: 7.5pt)
  lab(8.95, 4.3, [P], size: 8.5pt)
  lab(9.55, 3.5, [S], size: 8.5pt)
  // 下方：流动方向
  line((2.9, -0.62), (4.7, -0.62), stroke: 1.0pt + c-k, mark: (end: "stealth", scale: 0.42))
  rect((4.75, -0.9), (7.05, -0.34), fill: white, stroke: 0.7pt + c-k)
  content((5.9, -0.62), text(size: 7.5pt)[流动方向])
  line((7.1, -0.62), (8.9, -0.62), stroke: 1.0pt + c-k, mark: (end: "stealth", scale: 0.42))
})

= 第 19 章　STIRAP：历史视角与若干新进展

#byline([Klaas Bergmann])

#abstract[本文先非常简要地勾勒 STIRAP 是什么、能做什么，随后依次介绍约 50 年前开始的一系列实验、逐步形成的设想以及所付出的实验努力；正是这些工作最终促成了 STIRAP 的诞生。]

== 1　什么是 STIRAP？

受激拉曼绝热通道（STIRAP，[1]）是一种能够在量子系统的分立能级之间实现高效、选择性布居数转移的过程，其最简单形式如图 1 所示。能级 1 最初布有布居数，目标是把这些布居数全部转移到能级 3。在大多数感兴趣的情形中，能级 1 与能级 3 之间无法直接发生单光子偶极耦合。因此，需要引入一个中间能级 2，它通常处于另一个电子态。STIRAP 的特征性——起初也令人惊讶——之处在于：量子系统必须首先暴露在 S 激光中，而 S 激光耦合的是最初并无布居数的能级。随后，当 S 激光的强度减小时，P 激光的强度上升；P 激光提供与已布居能级的耦合。如果 S 激光的关闭与 P 激光的开启配合得当，并且满足所谓的绝热条件 [2]，那么能级 1 中初始布居数的近 100% 都将到达目标能级 3，而中间能级 2 中始终不会建立显著的布居数。其背后的物理是跃迁振幅的干涉，在绝热极限下，这种干涉抑制了能级 2 中的布居数。因此，转移过程中经由自发辐射造成的布居数损失不会发生，或大大减弱。

#figcetz("1", [上部分为三能级系统，S 激光和 P 激光分别耦合能级 2–3 和 1–2；能级 4 代表也能通过能级 2 的辐射到达的所有能级。下部分为在分子束粒子中实现布居数转移的几何布置（S 在 P 之前）。], fig-19-1)

早期被称为“反直觉脉冲序列”的 S 在 P 之前序列，可以通过两种方式实现：当作用于气相池中的分子时，采用适当延迟的激光脉冲（图 2）；当要在分子束粒子中实现布居数转移时，则把几台连续激光器的平行轴线在空间上错开，如图 1 下部分所示。正是分子的定向流动保证了给定的分子经历如图 2 上部分所示的能级间耦合的时间变化。

#figcetz("2", [上部分显示激光与量子系统相互作用的 STIRAP 序列（S 在 P 之前），给出决定能级间耦合强度的拉比频率的变化。下部分显示相应的布居数 $P_x$ 从能级 1 流到能级 3 的过程（见图 1）。在绝热极限下，能级 2 中不会留下布居数。], fig-19-2)

另一个重要特性，即 STIRAP 的鲁棒性，使这一方案在许多实验室中流行起来，并被应用于范围广泛、种类各异的量子系统（见第 6 节）。鲁棒性意味着 S 激光或 P 激光的强度或其时间延迟的小幅变化不会降低转移效率。

继报道 STIRAP 主要特征及其理论基础的最初论文 [1] 之后，多年来出现了多篇综述文章，例如 [3–6]。其广泛的应用范围记录在 [7] 中。

本文并不详细讨论 STIRAP 的物理。它采取回忆录的体裁，叙述其背景、设想、所走过的各个步骤以及所遵循的系统规划；这些最终使人们认识到如何才能实现量子态之间完整而鲁棒的布居数转移。本文最后列出一份简短的主题或问题清单，它们都受益于 STIRAP 的应用。尽管 STIRAP 也已应用于许多类型的量子系统，包括一个多原子分子，但下文的专门讨论与评论主要涉及双原子分子。

== 2　背景与动机

STIRAP 的深层根基可以追溯到 50 多年前。我的学位论文（Diplomarbeit，1968 年初提交）的题目是若干多原子分子的光解离动力学，所用光源是一台经典脉冲高压放电光源 [8]。完成这项工作后，当被问及是否愿意继续做这类实验时，我的回答是斩钉截铁的“不”。我给出的理由是：这类工作很快就会用激光来完成。而在 1968 年，激光问世才不过 8 年。

激光确实在我的博士论文（1972 年初完成）中扮演了核心角色。那项工作促成了激光在碰撞动力学中最早的应用之一。论文的课题源自 W. Demtröder 访问博尔德的 R. N. Zare 期间在钠束上所做的光谱工作 [9]。在我的工作中，我使用自制的氩离子激光器，激发充有稀有气体的气池中钠分子 B 态的一个单一振转能级 $(v', j')$。（这里及下文沿用光谱学的传统约定：单撇表示电子激发态中的能级，双撇表示电子基态中的能级。）原子–分子碰撞诱导布居数转移到相邻的转动态。通过观测碰撞诱导的光谱伴线来监测这种转移。伴线强度随压强的变化使人们能够确定速率常数。特别令人感兴趣的是向 $(v', j' + j)$ 与 $(v', j' - j)$ 能级的转动能量转移之间的差异。关于这一主题的第一篇论文 [10] 仅比 J. Steinfeld 发表关于 $I_2$ 的类似研究（同样使用了激光）[11] 晚几个月问世。由于转移的能量与平均动能相比很小，人们观测到具有相同 $|j|$ 的激发与退激发过程速率常数存在差异（称为倾向性，propensity），这是出人意料的。后来，通过对所涉及波函数的详细分析，这一现象得到了解释 [12]。

在做博士论文期间，我通过与邻近实验室的学生密切接触，了解了当时非常流行的分子束技术。1970 年成立的凯撒斯劳滕大学向我发出继续从事学术工作的邀请，这促使我计划在今后的研究中把分子束与激光结合起来。1973 年初，在仔细研读 R. Drullinger 和 R. N. Zare 关于分子光抽运的论文 [13] 时——尤其是其中对激发与弛豫路径的讨论（见图 3）——我意识到，在分子束的无碰撞环境中，激光激发和自发辐射之后回到最初被抽运能级的弛豫路径将会消失。因此，可以移除某个特定热布居转动态 $j''_"pump"$ 的全部布居数。在弗兰克–康登因子和光学选择定则的控制下，只有极小一部分被激光激发的分子会通过自发辐射回到 $j''_"pump"$ 附近的能级。这一考虑促成了如图 4 所示的交叉束布置。在角度 $theta.alt$ 下散射到能级 $j''_"probe"$ 的粒子由激光诱导荧光探测（见图 5），同时泵浦激光周期性地清空能级 $j''_"pump"$ 中的布居数。大多数实验涉及的能级都在 $v'' = 0$ 中。

#figcetz("3", [气相池中分子的光抽运所涉及的能级方案，示出激光激发、自发辐射以及经由碰撞的弛豫路径。], fig-19-3)

当泵浦激光关闭时，所有热布居能级都可能对向被探测能级的散射作出贡献。当泵浦激光开启时，来自被抽运能级的贡献则会缺失。泵浦激光关闭与开启两种情形下散射信号之差，把从能级 $j''_"pump"$ 到能级 $j''_"probe" = j''_"pump" + Delta j$ 的散射速率（$Delta j > 0$ 和 $Delta j < 0$ 均可能）在散射角 $theta.alt$ 下分离出来；该角度由可旋转探测器的狭窄入射狭缝的位置决定。

#figcetz("4", [用于态–态角分辨非弹性散射研究的交叉束装置，包括 Na₂ 束、Ar 束、泵浦激光以及一束用于监测在角度 $theta.alt$ 下散射到量子态 $j''_"probe"$ 的粒子通量的激光。图中未画出收集探测激光所诱导荧光的装置。], fig-19-4)

#figcetz("5", [与图 4 所示散射实验相关的能级方案。进一步讨论见正文。], fig-19-5)

我在凯撒斯劳滕为开展此类实验而建造的分子束实验室（建于我在伯克利随 C. B. Moore 从事激光诱导化学的博士后工作之后 [14, 15]）具有若干创新之处。整个装置从一开始就以激光器的核心作用为设计出发点。按照设计，一些传统上被认为绝对必需的部件甚至没有被纳入。特别是，用于探测碱金属原子或分子的热丝探测器被激光取代了。同样重要的是：测量角分布所需的探测器机械灵活性，是通过使用单模光纤并配合一种高效收集激光诱导荧光的新设计来实现的 [16]。这项工作的一项前提，是对分子束进行细致态分辨表征 [17]。

图 6 展示的很可能是第一个实现了光纤网络的原子、分子与光物理（AMO）研究实验室，当时距康宁公司制造出第一批掺锗单模光纤才过去几年。这张照片摄于 1977 年。数台激光器通过肖特/美因茨光纤研究实验室捐赠的单模光纤，与不同房间中的多个实验站相连。正是我所在大学电气工程系已故的同事 Walter Heinlein 把我介绍给了该实验室的相关研究人员。当时，把激光辐射耦合进光纤和从光纤耦合出来所需的光学元件没有一件是市售的。这张照片首次公开亮相是在 1979 年于京都举行的 ICPEAC 会议上。与相关科学报告的内容——即首条基于激光的角分辨态–态能量转移截面 [18]——相比，这张照片引起了远为浓厚得多的兴趣。基于激光的分子束散射方法证明非常成功。它带来了一系列实验，给出了完全分辨的态–态微分能量转移截面，其中“转动彩虹”是一个突出特征，参见例如 [19, 20]，甚至还包括 $m$ 选择性 [21]。

#figimg("6", "ch19_f06.png", [这张 1977 年的照片所示很可能是第一个安装了光纤网络的实验室，用于将多台激光器与各个实验站灵活连接起来。], width: 74%)

== 3　设想与挑战

受第 2 节所述工作成功的激励，我在 20 世纪 70 年代末开始考虑，在今后的工作中利用基于激光的分子态选择，在实验室里研究与大气化学相关的碰撞过程。已知高层大气中的化学反应和光解离过程可能会产生高度振激发的分子。然而，关于这种振动激发将如何改变反应速率，人们所知甚少。但问题在于，上述通过光抽运进行态选择的方法只对热布居能级有效。在分子束环境中，所感兴趣的 $v'' ≫ 1$ 能级并没有布居。要采用类似于第 2 节并在图 4 中所示的方法，就需要高效且有选择性地布居高度振激发能级中的某个单一转动能级。“高效”是实现足够高的激发分子通量以供散射研究所必需的。“选择性”则至关重要，因为反应速率可能敏感地依赖于振动能级。

进一步考虑（记录在我于 1979 年底提交的教授资格论文 [22] 中）很快得出这样的结论：直接单光子或多光子激发分子电子基态中 $v'' ≫ 1$ 的能级是不可能的。高泛频激发的跃迁矩太小，需要极强的激光脉冲。而在如此高的激光强度下，许多有害的多光子激发和电离路径会使这种方法效率低下。对于同核分子，相关跃迁矩本来就是零。

因此，很自然地得出结论：任何高效的转移方案都必须借助一个辅助的第三能级，它很可能处于电子激发态。共振或非共振拉曼散射、$pi$ 脉冲或顺序啁啾绝热通道过程都是候选方案。然而，任何驱动布居数穿过电子激发态能级的过程，都不可避免地会因自发辐射而损失布居数。这类过程不仅会降低向目标能级的转移效率；更糟糕的是，自发辐射还会破坏选择性，因为目标能级邻近的能级也会被布居。非共振拉曼散射可以减弱或避免自发辐射，但光学选择定则会阻碍从 $v'' = 0$ 的热布居转动态到达 $v'' ≫ 1$ 的能级。使用 $pi$ 脉冲同样无法达到目标，因为辐射相互作用的脉冲面积（粗略地说：平均拉比频率 $Omega = mu E \/ planck$ 与脉冲持续时间的乘积，其中 $mu$ 为跃迁偶极矩，$E$ 为激光辐射的电场）需要被精确控制。这样的转移不具备鲁棒性。转移效率会非常敏感地依赖于相关参数的微小变化。对于转动能级内不同的 $m$ 态，情况也会不同。因此，两个 $pi$ 脉冲的序列只能转移给定 $j''$ 能级中分子布居数的一小部分，这也是因为高效转移的条件只会对分子穿过激光束的极少数特定轨迹得到满足。无法获得足够高、可用于散射实验的分子通量。

得出这些结论后不久，受激发射泵浦（SEP）过程被提了出来 [23]，它在某些碰撞动力学实验中证明非常强大 [24]。然而，在大多数情况下，转移效率不超过 10%。于是，这个问题被暂时搁置，希望有朝一日会出现新的想法或新的灵感。

== 4　一个中间步骤：分子束激光器

新的灵感来自与 B. Wellegehausen 的讨论，以及阅读他关于在热管（长度约为 10 cm）中以碱金属二聚体为增益介质的光抽运激光器的论文 [25]。那项工作表明，从电子激发态能级（由热布居能级经激光抽运布居）到电子基态中许多高振动态（见图 7）的跃迁可以获得高增益。对于许多这样的跃迁，即使泵浦激光功率低至 1 mW，也观察到了激射。我粗略的心算表明，在距喷嘴下游约 1 cm 处的分子束中，尽管增益区长度仅有几毫米，增益甚至还会更大。原因在于，超声束中低振转能级上的布居分布所对应的温度约为 10 K 量级 [17]，而热管中则约为 750 K。

#figcetz("7", [光抽运二聚体激光器所涉及的能级方案，所用分子可处于热管中，也可处于分子束中。], fig-19-7)

这一结论很快促成了在支撑分子束的真空室周围设计一个初步的腔。图 8 显示了这种腔的第二代设计。分子束激光器与热管之间的一个本质区别，在于到达激光下能级（图 7 中的能级 3）的布居数所经历的弛豫过程。这种弛豫不断把布居数从激光下能级移走，是维持激光连续运转所必需的。在热管中，弛豫由碰撞主导。而在分子束中，则是由定向流动不断把处于低热布居能级（图 7 中的能级 1）的新分子输运进激光腔区域，同时把处于能级 3 的分子移出腔外。后一类分子不再经历进一步的碰撞。它们停留在高度振激发的能级上，可供碰撞实验使用。旋转双折射滤光片即可选择要布居哪个振动态。

当 Uli Hefter 和 Pat Jones 第一次尝试让分子束激光器运转起来时，那是一个极其关键的时刻。这类实验第一次尝试就成功的情形很少见。这一次，它确实在 1981 年 7 月 28 日成功了。腔已调准，分子束正在运行。一打开泵浦激光，立刻观察到了激射。激光器运转了约 15 分钟，然后熄灭了。我们花了 6 个月（！！）才让它恢复运转。完成这项任务的是 Uli Gaubatz，他是在首次观察到激光运转之后不久加入课题组的。如果没有这关键的 15 分钟来证明该概念可行，我们很可能在几个月后就会放弃，而通往实现 STIRAP 的成功之路也很可能就此中断。

#figcetz("8", [在真空室中围绕分子束构建的光学激光腔。$I_P$ 为泵浦激光，$I_"MB"$ 为分子束激光辐射。泵浦激光只有一小部分被分子束吸收，因此它再次经反射镜 M3 射出。BF 为双折射（可调谐光学）滤光片，用于控制可对电子基态中哪个振动态 $v''$ 实现激射。], fig-19-8)

结果发现，问题之一出在隔离真空区与外界的腔内窗口上的碱金属沉积（见图 8 和图 9）。经过几次反复试错的改进，问题得以克服。措施之一是把窗口加热到高温，这需要使用金属环来实现真空密封。此外，安装小管引导一股氩原子流吹离窗口，降低了碱金属原子和分子在窗口上的沉积速率。有了这些措施，分子束激光器就可以常规运转了；1986 年，我们着手确定该转移过程的性质，特别是其效率和选择性 [26]。

从首次演示激光成功运转到尝试用这种激光器进行定量布居数转移之间相隔了几年，部分原因是当时还没有可用于此类实验的装置。学生们需要先完成手头正在进行的实验。这段时间被用来进一步探索分子束激光器的物理 [27, 28]。后来，我们还利用狭缝喷嘴膨胀建造了一台以碘分子为介质的分子束激光器。对于后一体系，我们演示了启动激光运转所需的光泵浦功率阈值低至 250 nW [29]。

#figimg("9", "ch19_f09.png", [透过窗口看到的分子束激光器增益区。发红光的部分是分子束源，其上附有一个较冷（较暗）的热电偶。细黄色迹线标示泵浦激光束，它也会激发背景分子。较粗的黄色区域之所以可见，是因为辐射沿分子束流线在粒子之间扩散。增益区是两条黄色迹线的交叉处。], width: 74%)

== 5　突破

图 10 说明了如何确定分子束激光诱导的转移效率。泵浦激光把分子从 $v'' = 0$ 能级激发到 Na₂ 的 B 态中 $v' = 17$ 能级，随后发生自发辐射。在阻挡腔的情况下，通过在更下游处进行激光诱导荧光来探测目标能级（例如 $v'' = 31$）中的布居数。由于光学跃迁概率已知，并且在确认能级 1 中的布居数已被完全耗尽之后，就可以确定经由自发辐射到达 $v'' = 31$ 能级的布居数转移效率。解除对腔的阻挡后，分子束激光器得以运转，目标能级中的布居数随之增加。将布居数的增加量与已知的自发辐射转移效率相比，便得到了分子束激光诱导的转移效率。结果发现 [26]，转移效率高达 75%（比任何其他方案所能达到的都高），但距离约 100% 的目标仍相差甚远。于是问题就是：是什么把转移效率限制在约 75%？

#figcetz("10", [用于标定分子束激光从能级 1（$v'' = 0$）到能级 3（$v'' = 31$）的诱导转移效率的装置示意图（左部）。元件 B 用于阻止腔振荡。相关能级方案示于右部。除能级 1 和 3 之外，也能从能级 2 经自发辐射到达的能级统称为能级 4。向能级 3 的转移通过来自能级 5 的激光诱导荧光来探测。], fig-19-10)

铺平通往 STIRAP 之路最后一段的解决办法出人意料地简单，如图 11 所示。此前关于两步光电离中光抽运后果的工作 [30] 的结果指明了方向。图 11 的右部显示了泵浦激光的分布，以及泵浦激光开启后出现的分子束激光的分布。两个激光场的轴线重合。分子从左向右行进。分子一到达泵浦激光分布（P）的翼部，就被高效地抽运到激光上能级。然而在位置 $z_A$ 处，由已经穿过腔的分子所支持的局部分子束激光强度仍然很弱。因此，本应布居能级 3（目标能级）的辐射场 S 所诱导的受激发射还无法与自发辐射竞争。事实上，分子穿过腔的渡越时间比激光上能级——能级 2——的辐射寿命长约一个数量级。因此，只有一部分相关分子能够到达腔轴附近，在那里分子束激光才足够强，使受激发射得以成功与自发过程竞争。

#figcetz("11", [右部显示 P 激光与 S 激光轴线重合的情形，正如在图 8 的分子束激光器布置中所实现的那样。左部显示激光的 S 在 P 之前布置，亦见图 1 下部分。位置 $z_A$ 标示泵浦激光开始将分子从能级 1 抽运出去附近的位置。], fig-19-11)

最终的结论同样直截了当。尽管为实现这一方案投入了大量努力，分子束激光器方案还是不得不被放弃。除泵浦激光之外，还需要一台外部激光器来驱动受激发射过程，其轴线应置于泵浦激光轴线的上游，如图 11 左部所示。分子一进入泵浦激光分布的翼部，就应暴露在尽可能大的 S 激光强度中，以最大限度地提高受激发射成功与自发过程竞争的机会。内行的读者会意识到，上述着眼于光抽运过程的论证，尚未恰当地抓住 STIRAP 物理的一个本质部分。不过，它为把 S 束的轴线置于 P 束轴线上游、并使两者适当重叠提供了依据。

非常幸运的是，来自波兰托伦的访问学者 Piotr Rudecki 于 1987 年秋抵达，而我刚在几天前得出结论：需要采用 S 在 P 之前的布置。他想加入的那个实验当时尚未准备好。不过，他在辐射过程建模方面有一些经验。因此，我请他在我们与 Wellegehausen 合作开发的分子束激光器模拟代码基础上，按照新的几何构型进行修改。希望能从模拟研究中定量理解 S 在 P 之前构型的优势。我确实期待转移效率会超过 75%。

大约 10 天后，Rudecki 给出了结果：接近 100% 的转移。我原本预期在 90% 左右，所以我的反应是：“难以置信，请检查有没有错误。”几天后，Piotr 参加了课题组在实验室附近圆桌旁传统的午餐后咖啡讨论会，展示了新的计算结果（见图 12），并坚定地说：“没有错误——100% 是正确的。”我清楚地记得自己脱口而出的反应：“恭喜——这个结果将在学界引起轰动，并将决定我们实验室未来 10 年做什么。”

#figimg("12", "ch19_f12.png", [在如图 1 下部分所示激光布置下，能级 1 的布居数转移到能级 3（终态）的首批数值结果。下部分显示中间能级 2 中的瞬态布居数。在较晚时刻，终态布居数趋近于 1，而中间能级的最大瞬态布居数为 $10^(-3)$。], width: 62%)

几个月后，即 1988 年初，我们成功证明：在 S 在 P 之前的构型下确实可以实现非常高的布居数转移。在一篇简短的初步论文 [31] 中，我们展示了结果，但理论基础尚未清楚理顺。这个缺口由 1990 年 5 月 1 日发表在 J. Chem. Phys. 上的论文 [1] 所填补，其中 Uli Gaubatz 是主要的博士生，他注意到了我们所做的工作与 Claude Cohen-Tannoudji 的工作之间的密切联系 [32]。在提交论文 [1] 的手稿之前，一篇关于绝热条件的详细讨论已经发表 [2]。论文 [1] 至今仍是 STIRAP 的标准参考文献，事实上，使 STIRAP 独一无二的所有基本特征都在该工作中得到了实验记录和恰当的理论分析。也正是在这篇论文中，STIRAP 这一缩略词首次被引入。说到这一点，我早先就了解到，在别人给一项新技术、新方法或新过程命名之前，先给它起好名字是很重要的。论文的第一版粗稿写好后，我对学生们说，我不参加午餐后的讨论会了，而要在家里书房花一两个小时，带一个缩略词建议回来。在家里，我写下所有与这一转移过程有某种联系的物理过程或现象，取出它们的首字母或前几个字母，再以不同顺序排列。标准是：缩略词不应超过两个音节，而且发音要容易。我带着 STIRAP 这一建议回到实验室，得到了所有相关人员的认可。

我们把文献 [1] 的发表日期——1990 年 5 月 1 日——定为 STIRAP 的“生日”，并在 2015 年 9 月于凯撒斯劳滕举行的一场与会踊跃、反响良好的国际会议上庆祝了它的 25 周年 [33]。

== 6　其后的一些 STIRAP 亮点

关于 STIRAP 应用的一些最新亮点汇编可在 [7] 中找到。这里列出若干主题，每个只给出一两篇参考文献：

- 超冷分子的制备，参见例如 [34, 35]
- 降低电子电偶极矩的上限 [36]
- 控制叠加态的相位 [37, 38]
- 物质波光学的新工具 [39, 40]
- 与量子信息相关的超导电路中的布居数转移 [41, 42]
- 通过将原子送过光学腔来产生单光子 [43]
- 控制光纤网络中光的路径 [44]
- 固态环境中的布居数转移 [45, 46]
- 受控改变束缚在阱中的离子链的量子态 [47]
- 将该概念用于声波，有望改进助听器 [48]
- 在由合适波导构成的网络中控制自旋波的流动 [49]

将 STIRAP 方法用于声波 [48] 是一个特别好的例子，说明这一概念的影响有多么深远。它也强调 STIRAP 并非纯粹的量子力学过程。

此外还有一些提案，详细分析了 STIRAP 应用的可行性，例如：

- 实现量子门，例如 [50–52]
- 冷却原子束中的粒子 [53]
- 激发分子里德伯态并绕过预解离能级 [54]
- 制备高度极化的分子量子态 [55]
- 利用核同质异能素储存能量 [56]
- 空间绝热通道（SAP，在阱之间转移粒子）[57]
- 通过学习算法优化的数字脉冲序列，用以加快该过程 [58]

其中（SAP，早年也称为 CTAP——相干绝热通道输运）这一例子将是 STIRAP 概念一个特别引人入胜的演示：设想三个阱 A、B 和 C 排成一条直线且彼此紧邻。每个阱能容纳一个粒子。假设最初一个粒子在阱 A 中，而 B 和 C 为空。当阱间耦合按 STIRAP 的要求恰当变化时（例如降低它们之间的势垒，同时保持各阱中的量子态共振），粒子便从 A 中被移出，并出现在 C 中，而不会在 B 中建立显著的瞬态布居数。

== 7　结语

自 1990 年最初发表以来，STIRAP 概念在凯撒斯劳滕得到了系统的实验和理论研究（论文太多，无法一一列出），其应用也超越了典型的三能级系统。这项工作极大地受益于访问学者 Bruce W. Shore、Leonid P. Yatsenko、Razmik Unanyan、Matthew Fewell 和 Nikolay V. Vitanov 的贡献。实验进展则归功于许多优秀学生的专注工作：至少可以举出 Axel Kuhn、Stefan Schiemann、Jürgen Martin、Thomas Halfmann、Heiko Theuer 和 Frank Vewinger。博士后 George Coulston、Horst-Günter Rubahn 和 Stéphane Guérin 也对这一系列成功进展作出了重要贡献。

1990 年 3 月 1 日，我在 JILA/博尔德的学术报告会上首次公开提出这一概念（即在论文 [1] 发表之前），当时有机会与 Peter Zoller 讨论 STIRAP。正是 Peter Zoller 和 Bill Phillips 两个课题组随后分别关于物质波反射镜与分束器的理论与实验工作 [59, 60]，以及 Steve Chu 课题组关于原子干涉测量的实验工作 [39]，使 STIRAP 迅速为 AMO 学界所熟知。尽管如此，在最初论文 [1] 发表之后，仍过了 10 多年，STIRAP 才在许多实验室和不同研究领域中得到应用。

文献中确实出现过若干提案，讨论把 STIRAP 应用于多原子分子的前景。然而，它们几乎全都基于模型系统，而这些模型未能充分包含相关性质，例如以现实方式建模的（有害的）高能级密度。在涉及 HCN 分子的一项广泛模拟研究 [61] 中，仔细分析了把这些性质纳入之后的后果。据我所知，SO₂ 至今仍是实验中成功应用过 STIRAP 的最大、或者说最复杂的分子 [62]。

如第 3 节所述，STIRAP 概念是带着涉及振激发分子的反应动力学实验这一目标发展起来的。凯撒斯劳滕已完成过一项此类早期实验（Na₂($v''$) + Cl → NaCl + $chem("Na")^(ast)$ [63]）。在最近对超冷温度下双分子反应的观测中，使用 STIRAP 也至关重要 [64]。然而，最初的动机针对的是与大气化学相关的反应。这样的应用仍在等待实现。由于近来用于 $lambda < 200$ nm 波段的相干辐射源取得进展，这一局面可能很快改变。关于 H₂、N₂、O₂ 和 OH 分子的相关要求，在文献 [5] 的附录中有所讨论。

== 参考文献

#refs[
#ref(1, [U. Gaubatz, P. Rudecki, S. Schiemann, K. Bergmann, Population transfer between molecular vibrational levels by stimulated Raman Scattering with partially overlapping laser: a new concept and experimental results. J. Chem. Phys. 92, 5363–5376 (1990)])
#ref(2, [J.K. Kuklinski, U. Gaubatz, F.T. Hioe, K. Bergmann, Adiabatic population transfer in a three level system driven by delayed laser pulses. Phys. Rev. A 40, 6741–6744 (1989)])
#ref(3, [K. Bergmann, H. Theuer, B.W. Shore, Coherent population transfer among quantum states of atoms and molecules. Rev. Mod. Phys. 70, 1003–1026 (1998)])
#ref(4, [N.V. Vitanov, M. Fleischhauer, B.W. Shore, K. Bergmann, Coherent Manipulation of Atoms and Molecules by Sequential Pulses, in Advances of Atomic, Molecular, and Optical Physics, eds. by B. Bederson, H. Walther, vol 46 (Academic Press, 2001), pp. 55–190])
#ref(5, [K. Bergmann, N.V. Vitanov, B.W. Shore, Perspective—stimulated Raman adiabatic passage: the status after 25 years. J. Chem. Phys. 142, 170901 (1–20) (2015)])
#ref(6, [N.V. Vitanov, A. Rangelov, B.W. Shore, K. Bergmann, Stimulated raman adiabatic passage in physics, chemistry and beyond. Rev. Mod. Phys. 89, 015006 (1–66) (2017)])
#ref(7, [K. Bergmann (guest editor), Roadmap on STIRAP applications. J. Phys. B At. Mol. Opt. Phys. 52, 202001 (1–55) (2019)])
#ref(8, [K. Bergmann, W. Demtröder, Mass-spectrometric investigation of the primary processes in the photo dissociation of 1,3-butadiene. J. Chem. Phys. 48, 18–22 (1968)])
#ref(9, [W. Demtröder, M. McClintock, R.N. Zare, Spectroscopy of Na2 using laser-induced fluorescence. J. Chem. Phys. 51, 5495–5508 (1969)])
#ref(10, [K. Bergmann, W. Demtröder, Inelastic collision cross section for excited molecules: I. rotational energy transfer within the B1u-state of Na2 induced by collision with He. Z. Phys. 243, 1–13 (1971)])
#ref(11, [R.B. Kurzel, J.I. Steinfeld, Energy-transfer processes in monochromatically excited iodine molecules III. Quenching and multiquantum transfer from v′ = 43. J. Chem. Phys. 53, 3293–3303 (1970)])
#ref(12, [K. Bergmann, H. Klar, W. Schlecht, Asymmetries in collision induced rotational transitions. Chem. Phys. Lett. 12, 522–525 (1972)])
#ref(13, [R.E. Drullinger, R.N. Zare, Optical pumping of molecules. J. Chem. Phys. 51, 5523–5542 (1969)])
#ref(14, [K. Bergmann, C.B. Moore, Energy dependence and isotope effect for the total reaction rate of Cl + HI and Cl + HBr. J. Chem. Phys. 63, 643–649 (1975)])
#ref(15, [K. Bergmann, S.R. Leone, C.B. Moore, Effect of reagent electronic excitation on the chemical reaction Br(2P1/2,3/2) + HI. J. Chem. Phys. 63, 4161–4166 (1975)])
#ref(16, [K. Bergmann, R. Engelhardt, U. Hefter, J. Witt, A detector for state-resolved molecular beam experiments using optical fibers. J. Phys. E 12, 507–514 (1979)])
#ref(17, [K. Bergmann, U. Hefter, P. Hering, Molecular-beam diagnostic with internal state selection: velocity distribution and dimer formation in a supersonic Na/Na2 beam. Chem. Phys. 32, 329–348 (1978)])
#ref(18, [K. Bergmann, R. Engelhardt, U. Hefter, P. Hering, J. Witt, State resolved differential cross sections for rotational transitions in Na2 + Ne(He) collisions. Phys. Rev. Lett. 40, 1446–1450 (1978)])
#ref(19, [U. Hefter, P.L. Jones, A. Mattheus, J. Witt, K. Bergmann, R. Schinke, Resolution of supernumerary rotational rainbows in Na2-Ne scattering. Phys. Rev. Lett. 46, 915–918 (1981)])
#ref(20, [G. Ziegler, M. Rädle, O. Pütz, K. Jung, H. Ehrhardt, K. Bergmann, Rotational rainbows in electron-molecule scattering. Phys. Rev. Lett. 58, 2642–2645 (1987)])
#ref(21, [A. Mattheus, A. Fischer, G. Ziegler, E. Gottwald, K. Bergmann, Experimental proof of $|Delta m| << j$ propensity rule in rotationally inelastic differential scattering. Phys. Rev. Lett. 56, 712–715 (1986)])
#ref(22, [K. Bergmann, Molecular-beam experiments with internal state selection by laser optical pumping. Habilitation thesis (University of Kaiserslautern, 1979)])
#ref(23, [C. Kittrell, E. Abramson, J.L. Kinsey, S.A. McDonald, D.E. Reisner, R.W. Field, D.H. Katayama, Selective vibrational excitation by stimulated emission pumping. J. Chem. Phys. 75, 2056–2059 (1981)])
#ref(24, [J.M. Price, J.A. Mack, C.A. Rogaski, A.M. Wodtke, Vibrational state-specific self-relaxation rate constant: measurements of highly vibrationally excited O2 (v = 19–28). Chem. Phys. 176, 83–98 (1993)])
#ref(25, [B. Wellegehausen, Optically pumped cw Dimer laser. IEEE-QE 15, 1108–1130 (1979)])
#ref(26, [M. Becker, U. Gaubatz, P.L. Jones, K. Bergmann, Efficient and selective population of high vibrational levels by near resonance Raman Scattering. J. Chem. Phys. 87, 5064–5076 (1987)])
#ref(27, [P.L. Jones, U. Gaubatz, U. Hefter, B. Wellegehausen, K. Bergmann, Optically pumped sodium-dimer supersonic beam laser. Appl. Phys. Lett. 42, 222–224 (1983)])
#ref(28, [P.L. Jones, U. Gaubatz, H. Bissantz, U. Hefter, I. Colomb de Daunant, K. Bergmann, Optically-pumped supersonic beam lasers: basic concept and results. J. Opt. Soc. Am. B 6, 1386–1400 (1989)])
#ref(29, [I.C.M. Littler, S. Balle, K. Bergmann, Molecular beam Raman Laser with a 250 nW threshold pump power. Opt. Commun. 77, 390–394 (1990)])
#ref(30, [K. Bergmann, E. Gottwald, Effect of optical pumping in two step photoionization of Na2 in molecular beams. Chem. Phys. Lett. 78, 515–519 (1981)])
#ref(31, [U. Gaubatz, P. Rudecki, M. Becker, S. Schiemann, M. Külz, K. Bergmann, Population switching between vibrational levels in molecular beams. Chem. Phys. Lett. 149, 463–468 (1988)])
#ref(32, [C. Cohen-Tannoudji, S. Reynaud, Dressed-atom description of resonance fluorescence and absorption spectra of a multi-level atom in an intense laser beam. J. Phys. B 10, 345–363 (1977)])
#ref(33, [K. Bergmann (conference chair), Stimulated Raman Adiabatic Passage in Physics, Chemistry and Technology. https://www.physik.uni-kl.de/bergmann/stirap-symposium-2015/])
#ref(34, [J.G. Danzl, M.J. Mark, E. Haller, M. Gustavsson, R. Hart, J. Aldegunde, J.M. Hutson, H.-C. Naegerl, An ultracold high-density sample of rovibronic ground-state molecules in an optical lattice. Nat. Phys. 6, 265–270 (2010)])
#ref(35, [K.K. Ni, S. Ospelkaus, M.H.G. de Miranda, A. Pe’er, B. Neyenhuis, J.J. Zirbel, S. Kotochigova, P.S. Julienne, D.S. Jin, J. Ye, A high phase-space-density gas of polar molecules. Science 322, 231–235 (2008)])
#ref(36, [V. Andreev, D.G. Ang, D. DeMille, J.M. Doyle, G. Gabrielse, J. Haefner, N.R. Hutzler, Z. Lasner, C. Meisenhelder, B.R. O’Leary, C.D. Panda, A.D. West, E.P. West, X. Wu, Improved limit on the electric dipole moment of the electron. Nature 562, 355–364 (2018)])
#ref(37, [R.G. Unanyan, M. Fleischhauer, K. Bergmann, B.W. Shore, Robust creation and phase-sensitive probing of superposition states via stimulated Raman adiabatic passage (STIRAP) with degenerate dark states. Opt. Commun. 155, 144–154 (1998)])
#ref(38, [F. Vewinger, B.W. Shore, K. Bergmann, Superposition of Degenerated Atomic Quantum States: Preparation and Detection in Atomic Beams, eds. by E. Arimondo, P.R. Berman, C.C. Lin. Advances in Atomic, Molecular and Optical Physics, vol. 58 (Academic Press, USA, 2010), pp. 113–172])
#ref(39, [M. Weitz, B. Young, S. Chu, Atomic interferometer based on adiabatic population transfer. Phys. Rev. Lett. 73, 2563–2566 (1994)])
#ref(40, [H. Theuer, R.G. Unanyan, C. Habscheid, K. Klein, K. Bergmann, Novel laser-controlled variable matter wave beamsplitter. Opt. Expr. 4, 77–83 (1999)])
#ref(41, [K.S. Kumar, A. Vepsäläinen, S. Danilin, G. S. Paraoanu, Stimulated Raman adiabatic passage in a three-level superconducting circuit. Nat. Commun. 7, 10628 (1–6) (2016)])
#ref(42, [H.K. Zhu, C. Song, W.Y. Liu, G.M. Xue, F.F. Su, H. Deng, Ye Tian, D.N. Zhen, Siyuan Han, Y.P. Zhong, H. Wang, Yu-xi Liu, S.P. Zhao, Coherent population transfer between uncoupled or weakly coupled states in ladder-type superconducting quitrits. Nat. Commun. 7, 11019 (1–6) (2016)])
#ref(43, [A. Kuhn, M. Hennrich, G. Rempe, Deterministic single-photon source for distributed quantum networking. Phys. Rev. Lett. 89, 067901 (1–4) (2002)])
#ref(44, [S. Longhi, G. Della Valle, M. Ornigotti, P. Laporta, Coherent tunneling by adiabatic passage in an optical waveguide system. Phys. Rev. B. 76, 201101 (1–4) 2007])
#ref(45, [J. Klein, F. Beil, T. Halfmann, Robust population transfer by stimulated Raman adiabatic passage in a Pr3 + :Y2SiO5 crystal. Phys. Rev. Lett. 99, 113003 (1–4) (2007)])
#ref(46, [D.A. Golter, H. Wang, Optically driven rabi oscillations and adiabatic passage of single electron spins in diamond. Phys. Rev. Lett. 112, (1–5) 116403 (2014)])
#ref(47, [J.L. Sørensen, D. Møller, T. Iversen, J.B. Thomsen, F. Jensen, P. Staanum, D. Voigt, M. Drewsen, Efficient coherent internal state transfer in trapped ions using stimulated Raman adiabatic passage. New J. Phys. 8, 261 (1–10) (2006)])
#ref(48, [Y.X. Shen, Y.G. Peng, D.G. Zhao, X.C. Chen, J. Zhu, X.F. Zhu, One-way localized adiabatic passage in an acoustic system. Phys. Rev. Lett. 122, 094501 (1–7) (2019)])
#ref(49, [P. Pirro, B. Hillebrands, The magnonic STIRAP process. J. Phys. B At. Mol. Opt. Phys. 52, 202001 (22–23) (2019)])
#ref(50, [R.G. Unanyan, M. Fleischhauer, Geometric phase gate without dynamical phase. Phys. Rev. A 69, 050302 (1–4) (2004)])
#ref(51, [D. Möller, J.L. Sörensen, J.B. Thomson, M. Drewsen, Efficient qubit detection using alkaline-earth-metal ions and a double stimulated Raman adiabatic passage. Phys. Rev. A 76, 062321 (1–12) (2007)])
#ref(52, [B. Rousseaux, S. Guérin, N.V. Vitanov, Arbitrary qudit gates by adiabatic passage. Phys. Rev. A 87, 032328 (1–4) (2013)])
#ref(53, [M.G. Raizen, D. Budker, S.M. Rochester, J. Narevicius, E. Narevicius, Magnetooptical cooling of atoms. Opt. Lett. 39, 4502–4505 (2014)])
#ref(54, [T. J. Barnum, D. D. Grimes, R.W. Field, Populating Rydberg states of molecules by STIRAP. J. Phys. B At. Mol. Opt. Phys. 52, 202001 (43–44) (2019)])
#ref(55, [S. Rochester, S. Pustelny, K. Szymanski, M. Raizen, M. Auzinsh, D. Budker, Efficient polarization of high-angular-momentum systems. Phys. Rev. A 94, 043416 (1–12) (2016)])
#ref(56, [W.T. Liao, A. Pálffy, C. H. Keitel, A three-beam setup for coherently controlling nuclear state populations. Phys. Rev. C 87, 054609 (1–12) (2013)])
#ref(57, [R. Menchon-Enrich, A. Benseny, V. Ahufinger, A.D. Greentree, T. Busch, J. Mompart, Spatial adiabatic passage: a review of recent progress. Rep. Prog. Phys. 79, 074401 (1–31) (2016)])
#ref(58, [I. Poarelle, L. Moro, E. Prati, Digitally stimulated Raman passage by deep reinforcement learning. Phys. Lett. A 384, 126266 (1–10) (2020)])
#ref(59, [P. Marte, P. Zoller, J.L. Hall, Coherent atomic mirrors and beam splitters by adiabatic passage in multilevel systems. Phys. Rev. A 44, R4118–R4121 (1991)])
#ref(60, [L.S. Goldner, C. Gerz, R.J. Spreeuw, S.L. Rolston, C.I. Westbrook, W.D. Phillips, P. Marte, P. Zoller, Momentum transfer in laser-cooled cesium by adiabatic passage in a light field. Phys. Rev. Lett. 72, 997–1000 (1994)])
#ref(61, [W. Jakubetz, Limitations of STIRAP-like population transfer in extended systems: The three-level system embedded in a web of background states. J. Chem. Phys. 137, 224312 (1–16) (2012)])
#ref(62, [T. Halfmann, K. Bergmann, Coherent population transfer and dark resonances in SO2. J. Chem. Phys. 104, 7068–7072 (1996)])
#ref(63, [P. Dittmann, F.P. Pesl, J. Martin, G. Coulston, G.Z. He, K. Bergmann, The effect of vibrational excitation (3 ≤ v” ≤ 19) on the chemiluminescent channel of the reaction Na2(v”) + Cl → NaCl + $chem("Na")^(ast)$(3p). J. Chem. Phys. 97, 9472–9475 (1992)])
#ref(64, [M.G. Hu, Y. Liu, D.D. Grimes, Y.-W. Lin, A.H. George, R. Vexlau, N. Bouloufa-Maafa, O. Dulieu, T. Rosenband, K.-K. Ni, Direct observation of bimolecular reactions of ultracold KRb molecules. Science 366, 1111–1115 (2019)])
]
