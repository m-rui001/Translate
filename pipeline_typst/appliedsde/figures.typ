// ============================================================
//  《应用随机微分方程》示意图（CeTZ 中文重绘）
//  仅重绘原书中的示意图/框图；数据图保留原书紧边界裁图。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let fs = 8pt
#let c-line = luma(45)
#let c-fill = rgb("#e8eef4")
#let c-acc = rgb("#2d6493")

// ---------------- 图 3.1 爱因斯坦布朗粒子模型 ----------------
#let fig31 = canvas({
  import draw: *
  // 坐标轴
  line((-3.2, 0), (3.4, 0), stroke: 0.6pt + luma(120), mark: (end: "stealth", fill: luma(120)))
  // 概率密度钟形曲线 φ(Δ)
  let pts = range(0, 80).map(i => {
    let x = -2.4 + 4.8 * i / 79
    (x, 1.55 * calc.exp(-x * x / 0.75))
  })
  line(..pts, stroke: 1.1pt + c-acc)
  // Δ 位移箭头与区间
  line((-0.9, 2.0), (0.9, 2.0), stroke: 0.8pt + c-line, mark: (end: "stealth", fill: c-line))
  content((0, 2.28), anchor: "south", text(size: fs, fill: c-line)[位移 $Delta$])
  line((-0.9, 2.0), (-0.9, 1.62), stroke: 0.5pt + luma(120))
  line((0.9, 2.0), (0.9, 1.62), stroke: 0.5pt + luma(120))
  // 粒子
  circle((-1.7, 0), radius: 0.10, fill: c-line)
  circle((1.7, 0), radius: 0.10, fill: c-line)
  content((-1.7, -0.34), anchor: "north", text(size: fs, fill: c-line)[$t$])
  content((1.7, -0.34), anchor: "north", text(size: fs, fill: c-line)[$t + tau$])
  content((0, 1.45), anchor: "south", text(size: fs, fill: c-acc)[$phi(Delta)$])
  content((2.15, 0.32), anchor: "west", text(size: fs, fill: luma(70))[时间间隔 $tau$ 内])
})

// ---------------- 图 3.3 朗之万布朗运动模型 ----------------
#let fig33 = canvas({
  import draw: *
  // 液体区域
  rect((-3.4, -1.7), (3.4, 1.9), fill: rgb("#f3f6f9"), stroke: 0.6pt + luma(140), radius: 0.08)
  // 粒子与速度
  circle((0, 0), radius: 0.42, fill: c-fill, stroke: 0.8pt + c-line)
  content((0, 0), anchor: "center", text(size: fs, fill: c-line)[粒子])
  line((0.45, 0), (1.7, 0), mark: (end: "stealth", fill: c-line), stroke: 0.8pt + c-line)
  content((1.1, 0.25), anchor: "south", text(size: fs)[速度 $bold(v)$])
  // 随机力（来自周围碰撞）
  let arrows = ((-1.7, 1.25), (-2.15, 0.15), (-1.55, -1.0), (0.2, 1.25), (1.45, 1.15), (2.15, -0.55), (0.7, -1.2), (-0.75, -1.25))
  for (x, y) in arrows {
    let len = calc.sqrt(x * x + y * y)
    let ux = x / len; let uy = y / len
    line((x, y), (x - 0.72 * ux, y - 0.72 * uy), stroke: 0.6pt + c-acc, mark: (start: "stealth", fill: c-acc))
  }
  content((-1.95, 0.55), anchor: "east", text(size: 7.4pt, fill: c-acc)[碰撞产生的\ 随机力])
  // 摩擦力
  line((-0.75, -0.35), (-2.0, -0.35), stroke: 0.8pt + rgb("#a05a2c"), mark: (end: "stealth", fill: rgb("#a05a2c")))
  content((-1.45, -0.6), anchor: "north", text(size: 7.4pt, fill: rgb("#a05a2c"))[摩擦力使运动减慢])
  // 运动方向提示
  content((0, -1.45), anchor: "north", text(size: 7.4pt, fill: luma(70))[液体中的悬浮粒子受随机碰撞与摩擦作用])
})

// ---------------- 图 3.4 RC 电路 ----------------
#let fig34 = canvas({
  import draw: *
  // 主回路
  let xl = -2.6; let xr = 2.4; let yt = 1.2; let yb = -1.2
  line((xl, yb), (xl, yt), stroke: 1pt + c-line)
  line((xl, yt), (-1.0, yt), stroke: 1pt + c-line)
  line((0.2, yt), (xr, yt), stroke: 1pt + c-line)
  line((xr, yt), (xr, yb), stroke: 1pt + c-line)
  line((xr, yb), (0.9, yb), stroke: 1pt + c-line)
  line((-0.3, yb), (xl, yb), stroke: 1pt + c-line)
  // 电阻（矩形）
  rect((-1.0, yt - 0.22), (0.2, yt + 0.22), fill: white, stroke: 1pt + c-line)
  content((-0.4, yt + 0.45), anchor: "south", text(size: fs)[电阻 $R$])
  // 电容（两竖线）
  line((-0.3, yb - 0.35), (-0.3, yb + 0.35), stroke: 1pt + c-line)
  line((0.9, yb - 0.35), (0.9, yb + 0.35), stroke: 1pt + c-line)
  content((0.3, yb - 0.5), anchor: "north", text(size: fs)[电容 $C$])
  // 电压源
  circle((xl, 0), radius: 0.42, fill: white, stroke: 1pt + c-line)
  content((xl, 0), anchor: "center", text(size: 9pt)[$w(t)$])
  // 输出端子 A B
  content((xr, yt + 0.28), anchor: "south", text(size: fs)[A])
  content((xr, yb - 0.28), anchor: "north", text(size: fs)[B])
  content((xr + 0.45, 0), anchor: "west", text(size: fs)[$v(t)$])
  // 输出端口标记
  circle((xr, yt), radius: 0.05, fill: c-line)
  circle((xr, yb), radius: 0.05, fill: c-line)
})

// ---------------- 图 3.5 汽车动力学模型 ----------------
#let fig35 = canvas({
  import draw: *
  // 车身
  rect((-1.5, -0.75), (1.5, 0.75), fill: rgb("#e6edf4"), stroke: 1pt + c-line, radius: 0.16)
  // 车头与车窗
  line((0.65, -0.75), (0.65, 0.75), stroke: 0.6pt + luma(120))
  rect((-0.9, -0.52), (0.35, 0.52), fill: white, stroke: 0.5pt + luma(120), radius: 0.05)
  content((-2.15, 0), anchor: "east", text(size: fs, fill: luma(70))[车])
  // 未知力 w1, w2
  line((-0.4, 0.75), (-0.4, 1.75), stroke: 0.8pt + c-acc, mark: (end: "stealth", fill: c-acc))
  content((-0.4, 1.95), anchor: "south", text(size: fs, fill: c-acc)[$w_1 (t)$])
  line((0.9, -0.75), (0.9, -1.75), stroke: 0.8pt + c-acc, mark: (end: "stealth", fill: c-acc))
  content((0.9, -1.95), anchor: "north", text(size: fs, fill: c-acc)[$w_2 (t)$])
  content((0, 0), anchor: "center", text(size: fs)[$m$])
})

// ---------------- 图 3.6 智能手机局部/世界坐标 ----------------
#let fig36 = canvas({
  import draw: *
  // 世界坐标轴（左下）
  let ow = (-3.2, -1.7)
  line(ow, (ow.at(0) + 1.1, ow.at(1)), stroke: 0.8pt + luma(80), mark: (end: "stealth", fill: luma(80)))
  line(ow, (ow.at(0), ow.at(1) + 1.1), stroke: 0.8pt + luma(80), mark: (end: "stealth", fill: luma(80)))
  content((ow.at(0) + 1.2, ow.at(1)), anchor: "west", text(size: 7.6pt)[$x_W$])
  content((ow.at(0), ow.at(1) + 1.2), anchor: "south", text(size: 7.6pt)[$y_W$])
  content((ow.at(0) + 0.25, ow.at(1) - 0.3), anchor: "north", text(size: 7.6pt)[$z_W$])
  // 手机（倾斜矩形）
  line((-1.4, -0.4), (0.5, 0.65), stroke: 1pt + c-line)
  line((0.5, 0.65), (1.5, -0.55), stroke: 1pt + c-line)
  line((1.5, -0.55), (-0.4, -1.6), stroke: 1pt + c-line)
  line((-0.4, -1.6), (-1.4, -0.4), stroke: 1pt + c-line)
  rect((-0.95, -0.95), (0.85, 0.15), fill: rgb("#dce8f4"), stroke: 0.5pt + luma(140), radius: 0.04)
  content((0.0, -0.4), anchor: "center", text(size: fs, fill: luma(50))[智能手机])
  // 局部坐标
  line((0.0, -0.4), (1.25, -0.05), stroke: 0.8pt + c-acc, mark: (end: "stealth", fill: c-acc))
  line((0.0, -0.4), (-0.55, 0.65), stroke: 0.8pt + c-acc, mark: (end: "stealth", fill: c-acc))
  content((1.3, -0.0), anchor: "west", text(size: 7.6pt, fill: c-acc)[$x_L$])
  content((-0.55, 0.78), anchor: "north", text(size: 7.6pt, fill: c-acc)[$y_L$])
  content((-0.2, -0.05), anchor: "east", text(size: 7.6pt, fill: c-acc)[$z_L$])
  // 重力方向
  line((2.2, 1.25), (2.2, 0.15), stroke: 0.9pt + c-line, mark: (end: "stealth", fill: c-line))
  content((2.35, 0.7), anchor: "west", text(size: fs)[重力 $bold(g)$])
})

// ---------------- 图 3.7 含噪声单摆 ----------------
#let fig37 = canvas({
  import draw: *
  // 悬挂横线
  line((-1.8, 1.55), (1.8, 1.55), stroke: 1pt + c-line)
  for x in (-1.6, -1.2, -0.8, -0.4, 0, 0.4, 0.8, 1.2, 1.6) {
    line((x, 1.55), (x - 0.12, 1.72), stroke: 0.5pt + luma(110))
  }
  // 摆杆
  line((0, 1.55), (1.35, -0.65), stroke: 1pt + c-line)
  circle((1.35, -0.65), radius: 0.20, fill: rgb("#c9d6e3"), stroke: 0.8pt + c-line)
  // 竖直参考线与角度
  line((0, 1.55), (0, -0.75), stroke: 0.5pt + luma(130), dash: "dashed")
  content((0.06, -0.62), anchor: "west", text(size: fs)[$theta$])
  // 重力
  line((1.35, -0.65), (1.35, -1.65), stroke: 0.8pt + c-line, mark: (end: "stealth", fill: c-line))
  content((1.45, -1.25), anchor: "west", text(size: fs)[$g$])
  // 随机噪声力
  line((1.35, -0.65), (2.35, -0.25), stroke: 0.8pt + c-acc, mark: (end: "stealth", fill: c-acc))
  content((2.4, -0.2), anchor: "west", text(size: fs, fill: c-acc)[$w(t)$])
})

// ---------------- 图 10.1 汽车动态与测量模型 ----------------
#let fig101 = canvas({
  import draw: *
  // (a) 动态模型
  content((-2.7, 1.75), anchor: "south", text(size: fs)[(a) 动态模型])
  rect((-4.5, -0.55), (-2.7, 0.45), fill: rgb("#e6edf4"), stroke: 0.9pt + c-line, radius: 0.1)
  line((-3.25, 0.45), (-3.25, 1.3), stroke: 0.7pt + c-acc, mark: (end: "stealth", fill: c-acc))
  content((-3.25, 1.42), anchor: "south", text(size: 7.6pt, fill: c-acc)[$w_1 (t)$])
  line((-4.0, -0.55), (-4.0, -1.35), stroke: 0.7pt + c-acc, mark: (end: "stealth", fill: c-acc))
  content((-4.0, -1.47), anchor: "north", text(size: 7.6pt, fill: c-acc)[$w_2 (t)$])
  // (b) 测量模型
  content((2.0, 1.75), anchor: "south", text(size: fs)[(b) 测量模型])
  rect((0.5, -0.55), (2.3, 0.45), fill: rgb("#e6edf4"), stroke: 0.9pt + c-line, radius: 0.1)
  // 雷达波
  line((3.15, 0.25), (2.65, 0.25), stroke: 0.6pt + c-acc, mark: (end: "stealth", fill: c-acc))
  line((3.25, 0.0), (2.65, 0.0), stroke: 0.6pt + c-acc, mark: (end: "stealth", fill: c-acc))
  line((3.15, -0.25), (2.65, -0.25), stroke: 0.6pt + c-acc, mark: (end: "stealth", fill: c-acc))
  content((3.35, 0), anchor: "west", text(size: 7.6pt, fill: c-acc)[$(y_1, y_2)$])
})
