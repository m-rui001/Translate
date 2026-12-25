// 图 9.29  Cornell RCS 中 2300 圈后的四幅相空间分布：(x',x)、(y',y)、(dp/p, phase)、(y,x)
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 10.53cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#let W = 1181
#let H = 829
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let purp = rgb("#6a3d9a")
// 确定性线性同余随机数（0..2^31-1）
#let lcg(seed) = calc.rem(seed * 1103515245 + 12345, 2147483648)
#let rnd(seed) = lcg(seed) / 2147483648
// 近似高斯：两个均匀分布之和（范围 -1..1，集中在 0）
#let gauss(seed) = rnd(seed * 2 + 11) + rnd(seed * 2 + 12) - 1
// 通用四面板轴框：返回 map (x,y)->像素
#let axes(ox, oy, ow, oh, xr, yr, xt, yt, xlab, ylab) = {
  let X(v) = ox + (v - xr.at(0)) / (xr.at(1) - xr.at(0)) * ow
  let Y(v) = oy + oh - (v - yr.at(0)) / (yr.at(1) - yr.at(0)) * oh
  draw.rect(P(ox, oy), P(ox + ow, oy + oh), stroke: (paint: black, thickness: 0.9pt), fill: none)
  for (v, lab) in xt {
    draw.line(P(X(v), oy + oh), P(X(v), oy + oh - 7), stroke: 0.6pt)
    draw.line(P(X(v), oy), P(X(v), oy + 7), stroke: 0.6pt)
    draw.content(P(X(v), oy + oh + 18), anchor: "center", text(9pt)[#lab])
  }
  for (v, lab) in yt {
    draw.line(P(ox, Y(v)), P(ox + 7, Y(v)), stroke: 0.6pt)
    draw.line(P(ox + ow, Y(v)), P(ox + ow - 7, Y(v)), stroke: 0.6pt)
    draw.content(P(ox - 8, Y(v)), anchor: "east", text(9pt)[#lab])
  }
  draw.content(P(ox + ow / 2, oy + oh + 40), anchor: "center", text(10.5pt)[#xlab])
  draw.content(P(ox - 52, oy + oh / 2), anchor: "center", text(10.5pt, rotate(-90deg)[#ylab]))
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ============ (a) 左上：x' [rad] vs x [m] ============
  let aX(xv) = 128 + (xv + 0.08) / 0.14 * 420
  let aY(yv) = 342 - (yv + 0.01) / 0.02 * 310
  axes(128, 32, 420, 310, (-0.08, 0.06), (-0.01, 0.01),
    ((-0.08, [-0.08]), (-0.06, [-0.06]), (-0.04, [-0.04]), (-0.02, [-0.02]), (0, [0]), (0.02, [0.02]), (0.04, [0.04]), (0.06, [0.06])),
    ((-0.01, [-0.01]), (-0.008, [-0.008]), (-0.006, [-0.006]), (-0.004, [-0.004]), (-0.002, [-0.002]), (0, [0]), (0.002, [0.002]), (0.004, [0.004]), (0.006, [0.006]), (0.008, [0.008]), (0.01, [0.01])),
    [x [m]], [$x'$ [rad]])
  // 密集核心（斜向椭圆高斯）
  for i in range(520) {
    let gx = gauss(101 + i * 3)
    let gy = gauss(201 + i * 5)
    let xv = 0.004 + 0.012 * gx
    let yv = 0.12 * xv + 0.0011 * gy
    draw.circle(P(aX(xv), aY(yv)), radius: 1.6 * u, fill: purp, stroke: none)
  }
  // 稀疏晕（沿正相关方向延伸）
  for i in range(180) {
    let t = gauss(301 + i * 7)
    let xv = 0.035 * t
    let yv = 0.12 * xv + 0.0032 * gauss(401 + i * 3)
    draw.circle(P(aX(xv), aY(yv)), radius: 1.4 * u, fill: purp, stroke: none)
  }
  // 左下尾点与少量离群点
  for p in ((-0.066, -0.0093), (-0.055, -0.0078), (-0.041, -0.0052), (-0.036, -0.0068), (-0.02, -0.0059), (0.042, 0.0083)) {
    draw.circle(P(aX(p.at(0)), aY(p.at(1))), radius: 1.6 * u, fill: purp, stroke: none)
  }

  // ============ (b) 右上：y' [rad] vs y [m] ============
  let bX(xv) = 700 + (xv + 0.06) / 0.12 * 430
  let bY(yv) = 342 - (yv + 0.015) / 0.03 * 310
  axes(700, 32, 430, 310, (-0.06, 0.06), (-0.015, 0.015),
    ((-0.06, [-0.06]), (-0.04, [-0.04]), (-0.02, [-0.02]), (0, [0]), (0.02, [0.02]), (0.04, [0.04]), (0.06, [0.06])),
    ((-0.015, [-0.015]), (-0.01, [-0.01]), (-0.005, [-0.005]), (0, [0]), (0.005, [0.005]), (0.01, [0.01]), (0.015, [0.015])),
    [y [m]], [$y'$ [rad]])
  // 中空椭圆环：中心 (0.004,-0.001)，半轴 a=0.022, b=0.004，倾角 -23°
  let th = -23deg
  for i in range(560) {
    let t = rnd(501 + i * 3) * 2 * calc.pi
    let rr = 1 + 0.28 * gauss(601 + i * 5)
    let ex = 0.022 * rr * calc.cos(t)
    let ey = 0.0042 * rr * calc.sin(t)
    let xv = 0.006 + ex * calc.cos(th) - ey * calc.sin(th)
    let yv = -0.0006 + ex * calc.sin(th) + ey * calc.cos(th)
    draw.circle(P(bX(xv), bY(yv)), radius: 1.5 * u, fill: purp, stroke: none)
  }
  // 外部弥散晕（椭圆高斯，沿同一倾角）
  for i in range(320) {
    let ex = 0.036 * gauss(701 + i * 7)
    let ey = 0.008 * gauss(801 + i * 5)
    let xv = 0.004 + ex * calc.cos(th) - ey * calc.sin(th)
    let yv = 0.0002 + ex * calc.sin(th) + ey * calc.cos(th)
    draw.circle(P(bX(xv), bY(yv)), radius: 1.3 * u, fill: purp, stroke: none)
  }
  // 左上与右下长尾
  for i in range(70) {
    let s = rnd(901 + i * 3) * 2 - 1
    let xv = 0.006 - 0.038 * s
    let yv = -0.0005 + 0.010 * s + 0.0015 * gauss(951 + i * 3)
    draw.circle(P(bX(xv), bY(yv)), radius: 1.3 * u, fill: purp, stroke: none)
  }

  // ============ (c) 左下：dp/p vs phase [rad] ============
  let cX(xv) = 138 + (xv - 1.8) / 1.6 * 420
  let cY(yv) = 762 - (yv + 0.01) / 0.016 * 310
  axes(138, 452, 420, 310, (1.8, 3.4), (-0.01, 0.006),
    ((2, [2]), (2.2, [2.2]), (2.4, [2.4]), (2.6, [2.6]), (2.8, [2.8]), (3, [3]), (3.2, [3.2]), (3.4, [3.4])),
    ((-0.01, [-0.01]), (-0.008, [-0.008]), (-0.006, [-0.006]), (-0.004, [-0.004]), (-0.002, [-0.002]), (0, [0]), (0.002, [0.002]), (0.004, [0.004]), (0.006, [0.006])),
    [相位 [rad]], [dp/p])
  // 中空透镜壳：中心 phase=2.72，半轴 a=0.40，b=0.0014，沿抛物线弯曲
  for i in range(600) {
    let t = rnd(1001 + i * 3) * 2 * calc.pi
    let rr = 1 + 0.22 * gauss(1101 + i * 5)
    let px = 2.70 + 0.40 * rr * calc.cos(t)
    let py = -0.0007 + 0.0015 * rr * calc.sin(t) - 0.0009 * calc.cos(t) + 0.0005 * calc.cos(t) * calc.cos(t)
    draw.circle(P(cX(px), cY(py)), radius: 1.5 * u, fill: purp, stroke: none)
  }
  // 弥散背景
  for i in range(380) {
    let px = 2.66 + 0.5 * gauss(1201 + i * 7)
    let py = -0.0004 + 0.0028 * gauss(1301 + i * 5) - 0.0012 * (px - 2.7)
    draw.circle(P(cX(px), cY(py)), radius: 1.3 * u, fill: purp, stroke: none)
  }
  // 稀疏离群点
  for i in range(40) {
    let px = 2.2 + 1.0 * rnd(1401 + i * 3)
    let py = -0.0005 + 0.006 * gauss(1451 + i * 3) - 0.0015 * (px - 2.7)
    draw.circle(P(cX(px), cY(py)), radius: 1.3 * u, fill: purp, stroke: none)
  }

  // ============ (d) 右下：y [m] vs x [m] ============
  let dX(xv) = 712 + (xv + 0.08) / 0.14 * 430
  let dY(yv) = 762 - (yv + 0.06) / 0.12 * 310
  axes(712, 452, 430, 310, (-0.08, 0.06), (-0.06, 0.06),
    ((-0.08, [-0.08]), (-0.06, [-0.06]), (-0.04, [-0.04]), (-0.02, [-0.02]), (0, [0]), (0.02, [0.02]), (0.04, [0.04]), (0.06, [0.06])),
    ((-0.06, [-0.06]), (-0.04, [-0.04]), (-0.02, [-0.02]), (0, [0]), (0.02, [0.02]), (0.04, [0.04]), (0.06, [0.06])),
    [x [m]], [y [m]])
  // 竖直长条密集区（x≈0，y: −0.2..0.2 的椭圆高斯）
  for i in range(650) {
    let xv = -0.003 + 0.008 * gauss(1501 + i * 3)
    let yv = 0.002 + 0.020 * gauss(1601 + i * 5)
    draw.circle(P(dX(xv), dY(yv)), radius: 1.5 * u, fill: purp, stroke: none)
  }
  // 稀疏外晕
  for i in range(90) {
    let xv = -0.003 + 0.032 * gauss(1701 + i * 7)
    let yv = 0.0 + 0.040 * gauss(1801 + i * 3)
    draw.circle(P(dX(xv), dY(yv)), radius: 1.3 * u, fill: purp, stroke: none)
  }
})
