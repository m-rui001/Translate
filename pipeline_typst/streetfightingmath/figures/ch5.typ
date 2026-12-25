// ============================================================
//  第 5 章插图：分数变化、轨道、近似平面、时空图、余弦幂
//  使用 CeTZ 0.5.3 重绘
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#let ink = luma(36)
#let soft = luma(115)
#let accent = rgb("#1f4e79")
#let light = rgb("#eef3f8")
#let mid = rgb("#cfdbe8")
#let dark = rgb("#9fb6cc")

// ---------- 5.2.1 分数修正矩形 ----------
#let fraction-rect() = canvas(length: 1cm, {
  let w = 1.8
  let h = 1.45
  let dx = 0.16
  let dy = 0.11
  // 主矩形 1 × 1
  set-style(stroke: (paint: ink, thickness: 0.9pt), fill: light)
  rect((0, 0), (w, h))
  // 右侧细带 0.05
  set-style(fill: mid)
  rect((w, 0), (w + dx, h))
  // 顶部细带 0.03
  rect((0, h), (w, h + dy))
  // 右上小角
  set-style(fill: dark)
  rect((w, h), (w + dx, h + dy))
  set-style(stroke: none)
  content((w / 2, h / 2), [$1$])
  content((w + dx + 0.15, h / 2), [$0.05$], anchor: "west")
  content((w / 2, h + dy + 0.18), [$0.03$])
  content((w + dx + 0.12, h + dy + 0.08), [$approx 0$], anchor: "west")
  // 底部标注宽
  set-style(stroke: (paint: soft, thickness: 0.55pt))
  line((0, -0.18), (w, -0.18), mark: (start: ">", end: ">"))
  line((w, -0.28), (w + dx, -0.28))
  set-style(stroke: none)
  content((w / 2, -0.38), [$1$])
  content((w + dx / 2, -0.38), [$0.05$])
  content((w / 2 + 0.6, -0.66), [$(1+0.05)(1+0.03)$])
})

// ---------- 5.3.3 分数变化链 ----------
#let fraction-flow() = canvas(length: 1cm, {
  let y = 0.25
  let box(x, body) = {
    set-style(stroke: (paint: ink, thickness: 0.85pt), fill: light)
    rect((x - 0.32, y - 0.28), (x + 0.32, y + 0.28))
    set-style(stroke: none)
    content((x, y), body)
  }
  let arrow(x0, x1) = {
    set-style(stroke: (paint: ink, thickness: 0.8pt), fill: none)
    line((x0, y), (x1, y), mark: (end: "stealth", scale: 0.55))
  }
  // 输入 (Δr)/r → [-2] → ΔI/I 近似 → [1/4] → ΔT/T 近似
  set-style(stroke: none)
  content((-5.2, y), text(size: 9pt, $(Delta r)/r$))
  arrow(-4.65, -3.85)
  box(-3.45, text(size: 9pt, $-2$))
  content((-3.45, y - 0.62), text(size: 8.5pt, $I ∝ r^(-2)$))
  arrow(-3.05, -2.55)
  content((-2.42, y), text(size: 9pt, $(Delta I)/I approx -2 (Delta r)/r$), anchor: "west")
  arrow(0.05, 0.55)
  box(0.95, text(size: 9pt, $1\/4$))
  content((0.95, y - 0.62), text(size: 8.5pt, $T ∝ I^(1\/4)$))
  arrow(1.35, 1.85)
  content((1.98, y), text(size: 9pt, $(Delta T)/T approx -1\/2 (Delta r)/r$), anchor: "west")
})

// ---------- 5.3.3 椭圆轨道（太阳在焦点） ----------
#let orbit-sun() = canvas(length: 1cm, {
  let a = 1.75
  let c = 0.62
  let b = calc.sqrt(a * a - c * c) // 满足 a² = b² + c²，焦点位于 (c, 0)
  let l = b * b / a // 半通径 = 过焦点的竖直弦的一半
  // 轨道
  set-style(stroke: (paint: ink, thickness: 0.9pt), fill: none)
  circle((0, 0), radius: (a, b))
  // 长轴（虚线）
  set-style(stroke: (paint: soft, thickness: 0.5pt, dash: ("dot", 2pt)))
  line((-a, 0), (a, 0))
  // 通径 l：过焦点的竖直虚线
  line((c, 0), (c, -l))
  // 太阳（右焦点）
  set-style(fill: ink, stroke: none)
  circle((c, 0), radius: 0.065)
  // 轨道上的点与向径 r
  let th = 135deg
  let ex = a * calc.cos(th)
  let ey = b * calc.sin(th)
  set-style(stroke: (paint: ink, thickness: 0.8pt))
  line((c, 0), (ex, ey))
  set-style(fill: ink, stroke: none)
  circle((ex, ey), radius: 0.055)
  // 0° 方向线与真近点角弧
  set-style(stroke: (paint: soft, thickness: 0.55pt))
  line((c, 0), (a + 0.12, 0))
  let phi = calc.atan2(ey, ex - c)
  arc((c, 0), start: 0deg, stop: phi, radius: 0.42, anchor: "origin")
  set-style(stroke: none)
  content((c + 0.20, 0.63), [$theta$])
  content((a + 0.30, 0.16), [$0 degree$], anchor: "west")
  content((ex, ey + 0.22), [$r$])
  content((-a * 0.56, 0.20), [$r_"max"$])
  content((c + 0.20, -0.16), [$r_"min"$], anchor: "north-west")
  content((c + 0.18, -0.52), ["太阳"], anchor: "north-west")
  content((c - 0.10, -l / 2), [$l$], anchor: "east")
})

#let orbit-center() = canvas(length: 1cm, {
  let a = 1.55
  let b = 1.12
  set-style(stroke: (paint: ink, thickness: 0.85pt), fill: none)
  circle((0, 0), radius: (a, b))
  set-style(fill: ink, stroke: none)
  circle((0, 0), radius: 0.06)
  set-style(stroke: (paint: ink, thickness: 0.7pt))
  line((0, 0), (-a * 0.86, b * 0.51), mark: (end: ">"))
  line((0, 0), (a * 0.92, -b * 0.39), mark: (end: ">"))
  set-style(stroke: none)
  content((-a * 0.6, 0.68), [$r_"min"$])
  content((a * 0.52, -0.5), [$r_"max"$])
})

// ---------- 5.3.4 近似平面 ----------
#let approx-plane() = canvas(length: 1.35cm, {
  let labc(pos, body, angle: 0deg) = content(pos, box(fill: white, inset: 1pt, text(size: 8.5pt, body)), angle: angle)
  // 对数坐标：u=log z 为横轴，v=log n 为纵轴，原点对应 z=1,n=1
  set-style(stroke: (paint: ink, thickness: 0.75pt))
  line((-2.3, 0), (2.15, 0), mark: (end: ">"))
  line((0, -2.2), (0, 2.15), mark: (end: ">"))
  set-style(stroke: (paint: soft, thickness: 0.6pt, dash: (2.5pt, 2pt)))
  line((-2.1, -2.1), (2.1, 2.1)) // n=z
  line((-2.1, 2.1), (2.1, -2.1)) // nz=1
  // 边界曲线 n ln z = 1：v = -ln u (u>0)
  set-style(stroke: (paint: accent, thickness: 0.85pt), fill: none)
  let pts = range(0, 51).map(i => {
    let u = 0.24 + (2.0 - 0.24) * i / 50
    (u, -calc.ln(u))
  })
  line(..pts)
  // 轴与边界标签（白底避免压线）
  labc((2.22, 0.16), [$z$])
  labc((-0.20, 2.25), [$n$])
  labc((0.55, 0.25), [$n=1$])
  labc((-0.32, 0.55), [$z=1$], angle: 90deg)
  labc((1.65, 1.62), [$n\/z = 1$], angle: 45deg)
  labc((-1.62, 1.60), [$n z = 1$], angle: -45deg)
  // 各区域中的最简近似
  labc((-1.45, 1.18), [$e^(n z)$])
  labc((-1.35, 0.12), [$1 + n z$])
  labc((1.12, 0.52), [$z^n e^(n\/z)$])
  labc((1.05, 0.18), [$z^n$])
  labc((1.02, -0.62), [$z^n$])
  labc((1.28, -1.42), [$1 + n ln z$])
})

// ---------- 5.4 时空图 ----------
#let spacetime-well() = canvas(length: 1cm, {
  set-style(stroke: (paint: ink, thickness: 0.75pt))
  line((0, 0), (0, 2.4), mark: (end: ">"))
  line((0, 0), (4.4, 0), mark: (end: ">"))
  set-style(stroke: none)
  content((-0.12, 2.28), [$t$], anchor: "east")
  content((4.55, -0.06), [深度], anchor: "west")
  // 石头轨迹：t ∝ sqrt(depth)
  set-style(stroke: (paint: ink, thickness: 0.95pt))
  let pts = range(0, 61).map(i => {
    let dep = 3.75 * i / 60
    (dep, 1.95 * calc.sqrt(dep / 3.75))
  })
  line(..pts)
  // 点线部分：继续下落与声波前
  set-style(stroke: (paint: ink, thickness: 0.6pt, dash: ("dot", 2pt)))
  line((3.75, 1.95), (4.25, 2.18))
  line((2.75, 2.0), (3.75, 1.95))
  // 4 s 水平参考线
  set-style(stroke: (paint: soft, thickness: 0.55pt, dash: (2.5pt, 2pt)))
  line((0, 2.05), (3.2, 2.05))
  set-style(stroke: none)
  content((-0.12, 2.05), [$4 "s"$], anchor: "east")
  // 竖直位置标记 h0, h1, h
  set-style(stroke: (paint: soft, thickness: 0.55pt))
  for (x, lab) in ((3.3, [$h_1$]), (3.75, [$h$]), (3.95, [$h_0$])) {
    line((x, 0), (x, -0.12))
    set-style(stroke: none)
    content((x, -0.34), text(size: 7.5pt, lab))
    set-style(stroke: (paint: soft, thickness: 0.55pt))
  }
  // 标注
  set-style(stroke: none)
  content((3.55, 2.35), [石头])
  content((3.15, 1.78), [声波前])
  content((0.35, 0.2), [$t_0$])
})

// ---------- 5.5 余弦高次幂 ----------
#let cos-powers() = canvas(length: 1cm, {
  set-style(stroke: (paint: ink, thickness: 0.7pt))
  line((-1.9, 0), (1.9, 0), mark: (end: ">"))
  line((0, 0), (0, 1.25), mark: (end: ">"))
  // 若干 n 的 (cos t)^n
  let nlist = (1, 2, 3, 4, 5)
  for (idx, n) in nlist.enumerate() {
    let shade = luma(125 - idx * 17)
    set-style(stroke: (paint: shade, thickness: if n == 5 { 1.05pt } else { 0.75pt }))
    let pts = range(0, 101).map(i => {
      let t = -calc.pi / 2 + calc.pi * i / 100
      let c = calc.cos(t)
      (1.6 * t / (calc.pi / 2), if c > 0 { calc.pow(c, n) } else { 0 })
    })
    line(..pts)
  }
  set-style(stroke: none)
  content((-0.1, -0.25), [$0$])
  content((-1.65, -0.25), [$-pi\/2$])
  content((1.65, -0.25), [$pi\/2$])
  content((0.98, 0.72), [$cos t$])
})
