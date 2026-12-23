// 全书插图（CeTZ 重绘与紧裁剪位图）
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#2b2b2b")
#let bblue = rgb("#1e4d7b")
#let bred = rgb("#a8322a")
#let bgreen = rgb("#1e7a46")
#let borange = rgb("#b9770e")
#let bgray = luma(110)

// ---------- CeTZ 绘图助手 ----------
#let bbox(x, y, w, h, body, fill: white, size: 7.8pt, stroke-col: ink, dashed: false) = {
  draw.rect(
    (x - w / 2, y - h / 2), (x + w / 2, y + h / 2),
    fill: fill,
    stroke: if dashed { (paint: stroke-col, thickness: 0.65pt, dash: "dashed") } else { (paint: stroke-col, thickness: 0.65pt) },
    radius: 0.03,
  )
  draw.content((x, y), text(size: size, fill: ink, body), anchor: "center")
}

#let bsum(x, y, r: 0.16, filled: false, mark: none) = {
  draw.circle((x, y), radius: r, fill: if filled { ink } else { white }, stroke: 0.65pt + ink)
  if not filled {
    // 十字
    draw.line((x - r * 0.55, y), (x + r * 0.55, y), stroke: 0.6pt + ink)
    draw.line((x, y - r * 0.55), (x, y + r * 0.55), stroke: 0.6pt + ink)
  }
  if mark != none {
    draw.content((x + r * 1.35, y + r * 0.55), text(size: 7pt, fill: ink, mark), anchor: "center")
  }
}

#let bline(pts, stroke: 0.7pt + ink, arrow: true, dashed: false, scale: 0.42) = {
  let st = if dashed { (paint: stroke.paint, thickness: stroke.thickness, dash: "dashed") } else { stroke }
  if arrow {
    draw.line(..pts, stroke: st, mark: (end: "stealth", scale: scale))
  } else {
    draw.line(..pts, stroke: st)
  }
}

#let bcurve(pts, stroke: 0.7pt + ink, arrow: true, scale: 0.42) = {
  let marks = if arrow { (end: "stealth", scale: scale) } else { none }
  draw.bezier(..pts, stroke: stroke, mark: marks)
}

#let arw(a, b, stroke: 0.7pt + ink, dashed: false, scale: 0.42, arrow: true) = bline((a, b), stroke: stroke, dashed: dashed, scale: scale, arrow: arrow)

#let calabel(x, y, body, size: 7.2pt, fill: ink, anchor: "center") = {
  draw.content((x, y), text(size: size, fill: fill, body), anchor: anchor)
}

// 小圆点节点（分支）
#let bdot(x, y) = draw.circle((x, y), radius: 0.045, fill: ink)

// =====================================================================
// 第 1 章
// =====================================================================
#let fig-1-1() = canvas(length: 0.88cm, {
  let rows = (
    ([第 1 章　序曲：新视角], bblue),
    ([第 2 章　初识自抗扰控制], bblue),
    ([第 3 章　线性自抗扰控制], bblue),
    ([第 4 章　时域与频域之间], bblue),
    ([第 5 章　直观之旅], bblue),
    ([第 6 章　扩展与修正], bblue),
    ([第 7 章　间奏：环顾四周], bblue),
    ([第 8 章　离散时间线性自抗扰控制], bgreen),
    ([第 9 章　实践中的若干问题], bgreen),
    ([第 10 章　软件实现], bgreen),
    ([第 11 章　应用实例], bgreen),
    ([第 12 章　终曲：展望未来], bgreen),
    ([附录 A　线性自抗扰控制速查手册], borange),
    ([附录 B　Simulink 中的自抗扰控制实现概览], borange),
  )
  let step = 0.62
  let yrow(k) = -k * step
  // 头顶标题
  draw.content((-4.6, 0.78), text(size: 7.6pt, weight: "bold", fill: bblue)[初次读者], anchor: "center")
  draw.content((-4.6, 0.44), text(size: 6.6pt, fill: bblue)[（“我是谁？”）], anchor: "center")
  draw.content((0.0, 0.78), text(size: 7.8pt, weight: "bold", fill: ink)[本书目录], anchor: "center")
  draw.content((5.2, 0.78), text(size: 7.6pt, weight: "bold", fill: bblue)[回头读者], anchor: "center")
  draw.content((5.2, 0.44), text(size: 6.6pt, fill: bblue)[（“我要查什么？”）], anchor: "center")
  // 目录条目
  for (k, r) in rows.enumerate() {
    let (t, c) = r
    draw.content((0.0, yrow(k)), text(size: 6.2pt, fill: c, t), anchor: "center")
  }
  // 左栏：新手 / 已有基础 / 已熟悉
  bbox(-4.6, yrow(1.7), 1.5, 0.5, [新手], size: 7.2pt)
  bbox(-4.6, yrow(4.7), 1.5, 0.5, [已有基础], size: 7.2pt)
  bbox(-4.6, yrow(9.0), 1.5, 0.5, [已熟悉], size: 7.2pt)
  // 新手 → 第 2 章
  arw((-3.85, yrow(1.7)), (-3.05, yrow(1.7)), arrow: false)
  arw((-3.05, yrow(1.7)), (-3.05, yrow(1)), arrow: false)
  arw((-3.05, yrow(1)), (-2.2, yrow(1)), arrow: true)
  // 已有基础 → 第 3 章
  arw((-3.85, yrow(4.7)), (-2.88, yrow(4.7)), arrow: false)
  arw((-2.88, yrow(4.7)), (-2.88, yrow(2)), arrow: false)
  arw((-2.88, yrow(2)), (-2.2, yrow(2)), arrow: true)
  // 已熟悉 → 第 8 章
  arw((-3.85, yrow(9.0)), (-2.7, yrow(9.0)), arrow: false)
  arw((-2.7, yrow(9.0)), (-2.7, yrow(7)), arrow: false)
  arw((-2.7, yrow(7)), (-2.2, yrow(7)), arrow: true)
  calabel(-4.6, yrow(10.05), [直接进入实践篇], size: 6.2pt, fill: bgray)
  // 右栏：回头读者路径
  let ret(y0, target, label, col) = {
    bbox(5.3, y0, 2.15, 0.44, label, size: 6.4pt, stroke-col: col)
    arw((4.22, y0), (4.0, y0), arrow: false, stroke: 0.65pt + col)
    arw((4.0, y0), (4.0, yrow(target)), arrow: false, stroke: 0.65pt + col)
    arw((4.0, yrow(target)), (2.25, yrow(target)), arrow: true, stroke: 0.65pt + col)
  }
  ret(yrow(2.55), 2, [基本原理（第 3 章）], bblue)
  ret(yrow(4.15), 5, [扩展与变体（第 6 章）], bblue)
  ret(yrow(6.15), 7, [离散实现（第 8 章）], bgreen)
  ret(yrow(8.15), 9, [仿真与 C 代码（第 10 章）], bgreen)
  ret(yrow(10.0), 10, [实验案例（第 11 章）], bgreen)
  ret(yrow(11.9), 12, [参数与公式（附录 A）], borange)
  // 底部分组图例与提示
  draw.content((-4.4, yrow(14.0)), text(size: 6.2pt, fill: bgray)[由浅入深：从第 2 章起顺序阅读], anchor: "center")
  draw.content((-4.4, yrow(14.7)), text(size: 6.2pt, fill: bgray)[蓝：原理篇　绿：实践篇　橙：附录], anchor: "center")
})

// =====================================================================
// 第 2 章
// =====================================================================
#let fig-2-1() = canvas(length: 0.8cm, {
  // 水箱
  draw.rect((-1.4, -1.5), (1.4, 1.2), stroke: 0.8pt + ink, fill: white)
  draw.rect((-1.36, -1.46), (1.36, -0.35), fill: rgb("#dbe9f4"), stroke: none)
  draw.line((-1.36, -0.35), (1.36, -0.35), stroke: 0.9pt + bblue)
  // 入口管与阀门
  draw.line((-3.3, 1.55), (-1.4, 1.55), (-1.4, 0.95), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.4))
  let vx = -2.35
  draw.line((vx - 0.16, 1.43), (vx - 0.16, 1.67), stroke: 0.7pt + ink)
  draw.line((vx + 0.16, 1.43), (vx + 0.16, 1.67), stroke: 0.7pt + ink)
  draw.line((vx - 0.16, 1.43), (vx + 0.16, 1.67), stroke: 0.8pt + ink)
  draw.circle((vx, 1.55), radius: 0.07, fill: white, stroke: 0.6pt + ink)
  calabel(vx, 1.95, [$v$], size: 7.6pt)
  calabel(-2.9, 1.8, [$q_"in"$], size: 7.4pt)
  // 出口管
  draw.line((1.4, -1.2), (3.0, -1.2), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.4))
  calabel(2.55, -0.93, [$q_"out"$], size: 7.4pt)
  // 扰动输入
  draw.line((0.45, 1.95), (0.45, 1.23), stroke: 0.75pt + bred, mark: (end: "stealth", scale: 0.4))
  calabel(0.8, 1.85, [$q_d$], size: 7.4pt, fill: bred)
  // 液位标注
  draw.line((1.55, -1.5), (1.55, -0.35), stroke: 0.6pt + bblue, mark: (both: "stealth", scale: 0.35))
  calabel(1.82, -0.92, [$h$], size: 7.6pt, fill: bblue)
  draw.line((0.2, -0.35), (0.2, -0.68), stroke: 0.5pt + bblue)
  draw.circle((0.2, -0.35), radius: 0.16, fill: white, stroke: 0.7pt + bblue)
  calabel(0.0, -0.92, [浮子液位传感器], size: 6.2pt, fill: bblue)
  calabel(0.0, -1.28, [水箱], size: 7pt, fill: luma(90))
  // 截面积标注
  draw.line((-1.4, -1.72), (1.4, -1.72), stroke: 0.5pt + ink, mark: (both: "stealth", scale: 0.3))
  calabel(0.0, -1.98, [截面积 $A$], size: 6.6pt)
})

#let fig-2-3() = canvas(length: 0.85cm, {
  bbox(-2.1, 0, 0.95, 0.55, [$b_0$])
  bsum(-0.95, 0)
  bbox(0.25, 0, 0.85, 0.55, [$integral$])
  arw((-3.15, 0), (-2.58, 0))
  calabel(-3.35, 0.0, [$u(t)$], size: 7.8pt)
  arw((-1.63, 0), (-1.12, 0))
  arw((-0.79, 0), (-0.18, 0))
  arw((0.68, 0), (1.75, 0))
  calabel(1.05, 0.22, [$dot(h)(t)$], size: 7.2pt)
  calabel(1.95, 0.0, [$y(t)$], size: 7.8pt)
  arw((-0.95, 1.15), (-0.95, 0.17))
  calabel(-0.62, 1.05, [$f(t)$], size: 7.8pt)
  calabel(-0.72, -0.05, [+], size: 6.6pt)
  calabel(-0.42, 0.12, [+], size: 6.6pt)
})

#let fig-2-5() = canvas(length: 0.82cm, {
  // 输入端
  draw.circle((-3.9, 0.05), radius: 0.3, fill: white, stroke: 0.7pt + ink)
  calabel(-3.9, 0.05, [$V_"in"$], size: 7pt)
  calabel(-3.9, 0.62, [+], size: 7pt)
  calabel(-3.9, -0.55, [−], size: 7pt)
  // 上下母线
  draw.line((-3.9, 0.35), (-3.9, 1.25), stroke: 0.8pt + ink)
  draw.line((-3.9, -0.25), (-3.9, -1.1), stroke: 0.8pt + ink)
  draw.line((-3.9, 1.25), (-1.75, 1.25), stroke: 0.8pt + ink)
  draw.line((-3.9, -1.1), (3.15, -1.1), stroke: 0.8pt + ink)
  // 高边开关
  draw.line((-1.75, 1.25), (-1.45, 1.25), stroke: 0.8pt + ink)
  draw.line((-1.45, 1.25), (-0.72, 1.45), stroke: 0.85pt + ink)
  draw.line((-0.72, 1.25), (-0.62, 1.25), stroke: 0.8pt + ink)
  calabel(-1.2, 1.85, [高边开关], size: 6.5pt)
  // 开关节点
  draw.circle((-0.62, 1.25), radius: 0.055, fill: ink)
  draw.line((-0.62, 1.25), (0.05, 1.25), stroke: 0.8pt + ink)
  // 低边开关
  draw.line((-0.62, 1.25), (-0.62, 0.42), stroke: 0.8pt + ink)
  draw.line((-0.62, 0.42), (-0.38, -0.28), stroke: 0.85pt + ink)
  draw.line((-0.62, -0.5), (-0.62, -1.1), stroke: 0.8pt + ink)
  draw.circle((-0.62, -0.5), radius: 0.05, fill: white, stroke: 0.6pt + ink)
  calabel(-1.28, -0.15, [低边开关], size: 6.5pt)
  // 电感
  let coils = 4
  let x0 = 0.05
  let cw = 0.26
  for k in range(coils) {
    draw.arc((x0 + k * cw, 1.25), start: 0deg, stop: 180deg, radius: cw / 2, stroke: 0.9pt + ink)
  }
  calabel(x0 + coils * cw / 2, 1.75, [$L$], size: 7.6pt)
  draw.line((x0 + coils * cw, 1.25), (2.0, 1.25), stroke: 0.8pt + ink)
  // 电容支路
  draw.circle((2.0, 1.25), radius: 0.055, fill: ink)
  draw.line((2.0, 1.25), (2.0, 0.25), stroke: 0.8pt + ink)
  draw.line((1.7, 0.25), (2.3, 0.25), stroke: 1.1pt + ink)
  draw.line((1.7, 0.0), (2.3, 0.0), stroke: 1.1pt + ink)
  draw.line((2.0, 0.0), (2.0, -1.1), stroke: 0.8pt + ink)
  calabel(1.55, 0.12, [$C$], size: 7.6pt)
  // 负载支路
  draw.line((2.0, 1.25), (3.0, 1.25), stroke: 0.8pt + ink)
  draw.circle((3.0, 1.25), radius: 0.055, fill: ink)
  draw.line((3.0, 1.25), (3.0, 0.72), stroke: 0.8pt + ink)
  let zz = 5
  for k in range(zz) {
    let ya = 0.72 - k * 0.22
    let yb = ya - 0.11
    let yc = ya - 0.22
    let dx = if calc.even(k) { 0.18 } else { -0.18 }
    draw.line((3.0, ya), (3.0 + dx, yb), stroke: 0.8pt + ink)
    draw.line((3.0 + dx, yb), (3.0, yc), stroke: 0.8pt + ink)
  }
  draw.line((3.0, -0.38), (3.0, -1.1), stroke: 0.8pt + ink)
  calabel(3.42, 0.12, [$R$], size: 7.6pt)
  calabel(3.4, 0.85, [负载], size: 6.4pt)
  // 输出
  draw.line((3.0, 1.25), (3.75, 1.25), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.4))
  calabel(4.08, 1.25, [+], size: 7.2pt)
  calabel(3.75, -1.1, [−], size: 7.2pt)
  calabel(4.05, 0.15, [$v_"out"$], size: 7.4pt)
  calabel(0.9, -1.4, [同步降压 DC-DC 变换器], size: 6.4pt, fill: luma(90))
})

#let fig-2-6() = canvas(length: 0.85cm, {
  bbox(-2.6, 0, 0.95, 0.55, [$b_0$])
  bsum(-1.45, 0)
  bbox(-0.35, 0, 0.85, 0.55, [$integral$])
  bbox(0.95, 0, 0.85, 0.55, [$integral$])
  arw((-3.65, 0), (-3.08, 0))
  calabel(-3.85, 0.0, [$u(t)$], size: 7.8pt)
  arw((-2.13, 0), (-1.62, 0))
  arw((-1.29, 0), (-0.78, 0))
  arw((0.08, 0), (0.53, 0))
  arw((1.38, 0), (2.25, 0))
  calabel(1.72, 0.22, [$dot(dot(y))(t)$], size: 7.2pt)
  calabel(2.5, 0.0, [$y(t)$], size: 7.8pt)
  arw((-1.45, 1.15), (-1.45, 0.17))
  calabel(-1.1, 1.05, [$f(t)$], size: 7.8pt)
  calabel(-1.22, -0.05, [+], size: 6.6pt)
  calabel(-0.92, 0.12, [+], size: 6.6pt)
})

#let fig-2-7() = canvas(length: 1.05cm, {
  // 外框
  draw.rect((-4.45, -2.05), (1.25, 1.72), stroke: (paint: bblue, thickness: 0.8pt, dash: "dashed"), radius: 0.08, fill: none)
  draw.content((-4.35, 1.92), text(size: 8pt, weight: "bold", fill: bblue, "ADRC"), anchor: "west")
  // 被控对象
  bbox(3.6, 0.55, 1.55, 0.9, [被控对象], size: 8pt)
  // 对象输入求和点
  bsum(2.0, 0.55, r: 0.17)
  calabel(1.68, 0.39, [+], size: 6.6pt)
  calabel(2.0, 0.28, [+], size: 6.6pt)
  // 总扰动
  arw((2.0, 1.8), (2.0, 0.73), stroke: 0.75pt + bred)
  calabel(2.75, 1.72, [$f$（总扰动）], size: 6.8pt, fill: bred)
  // 外环控制器
  bbox(-3.2, 0.8, 1.7, 0.54, [外环状态反馈], size: 7.2pt)
  // 内环补偿
  bbox(-0.5, 0.55, 1.95, 0.54, [内环：扰动补偿], size: 7.2pt)
  // 观测器
  bbox(-0.2, -1.15, 2.45, 0.52, [扩张状态观测器（ESO）], size: 7.2pt)
  calabel(-3.2, 1.25, [外环], size: 6.3pt, fill: bgray)
  calabel(-0.5, 0.98, [内环], size: 6.3pt, fill: bgray)
  // 参考输入
  arw((-5.3, 0.8), (-4.07, 0.8))
  calabel(-4.85, 1.08, [$r(t)$], size: 7.8pt)
  // u0
  arw((-2.35, 0.8), (-1.9, 0.8), arrow: false)
  arw((-1.9, 0.8), (-1.9, 0.55), arrow: false)
  arw((-1.9, 0.55), (-1.52, 0.55))
  calabel(-2.05, 0.95, [$u_0$], size: 7.2pt)
  // u -> plant sum
  arw((0.5, 0.55), (1.81, 0.55))
  calabel(1.12, 0.78, [$u(t)$], size: 7.6pt)
  // plant output
  arw((4.38, 0.55), (5.35, 0.55))
  calabel(4.95, 0.8, [$y(t)$], size: 7.8pt)
  // y -> observer
  draw.circle((4.9, 0.55), radius: 0.05, fill: ink)
  arw((4.9, 0.55), (4.9, -1.15), arrow: false)
  arw((4.9, -1.15), (1.05, -1.15))
  calabel(5.12, -0.35, [$y$], size: 7.2pt)
  // u -> observer
  draw.circle((0.85, 0.55), radius: 0.055, fill: ink)
  arw((0.85, 0.55), (0.85, -0.82))
  calabel(1.12, -0.38, [$u$], size: 7.2pt)
  // observer -> outer (estimated states)
  arw((-1.1, -0.82), (-1.1, 0.16), arrow: false)
  arw((-1.1, 0.16), (-3.2, 0.16), arrow: false)
  arw((-3.2, 0.16), (-3.2, 0.44))
  calabel(-2.25, -0.04, [估计状态 $hat(x)_1, dots, hat(x)_N$], size: 6.8pt)
  // observer -> inner (estimated disturbance)
  arw((-0.2, -0.82), (-0.2, 0.22))
  calabel(0.15, -0.48, [$hat(f)$], size: 7.2pt)
  // optional output feedback (dashed)
  draw.circle((4.9, 1.05), radius: 0.045, fill: ink)
  arw((4.9, 0.55), (4.9, 1.52), arrow: false, dashed: true, stroke: 0.6pt + bgray)
  arw((4.9, 1.52), (-3.2, 1.52), arrow: false, dashed: true, stroke: 0.6pt + bgray)
  arw((-3.2, 1.52), (-3.2, 1.16), dashed: true, stroke: 0.6pt + bgray)
  calabel(-1.1, 1.63, [输出反馈（可选）], size: 6.2pt, fill: bgray)
})

// =====================================================================
// 第 3 章
// =====================================================================
#let fig-3-table1() = {
  let hdr = ([项目], [一阶低通], [二阶低通])
  let rows = (
    ([传递函数], [$y(s)/u(s) = K/(T s + 1)$], [$y(s)/u(s) = K/(T^2 s^2 + 2 D T s + 1)$]),
    ([微分方程], [$dot(y)(t) = underbrace(-1/T dot y(t), f(t)) + K/T dot u(t)$], [$dot(dot(y))(t) = underbrace(-(2 D)/T dot dot(y)(t) - 1/T^2 dot y(t), f(t)) + K/T^2 dot u(t)$]),
    ([对象模型参数], [$b_0 = K/T$ 且 $N = 1$], [$b_0 = K/T^2$ 且 $N = 2$]),
  )
  table(
    columns: (auto, 1fr, 1fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 5pt, y: 5pt),
    align: (left + horizon, center + horizon, center + horizon),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    ..hdr.map(h => text(weight: "bold", h)),
    ..rows.flatten(),
  )
}

#let fig-3-1() = canvas(length: 0.9cm, {
  bsum(-2.7, 0)
  bbox(-0.7, 0, 1.5, 0.8, [控制器], size: 8pt)
  bbox(2.3, 0, 1.6, 0.85, [被控对象], size: 8pt)
  arw((-4.1, 0), (-2.88, 0))
  calabel(-3.95, 0.25, [$r$], size: 7.8pt)
  arw((-2.5, 0), (-1.47, 0))
  arw((0.07, 0), (1.48, 0))
  calabel(0.78, 0.25, [$u$], size: 7.8pt)
  arw((3.12, 0), (4.3, 0))
  calabel(3.72, 0.25, [$y$], size: 7.8pt)
  // 反馈
  draw.circle((3.75, 0), radius: 0.05, fill: ink)
  arw((3.75, 0), (3.75, -1.35), arrow: false)
  arw((3.75, -1.35), (-2.7, -1.35), arrow: false)
  arw((-2.7, -1.35), (-2.7, -0.18))
  calabel(-2.42, -0.3, [−], size: 7pt)
  // 扰动
  arw((2.3, -1.5), (2.3, -0.45))
  calabel(2.55, -1.2, [$d$], size: 7.8pt)
  calabel(2.3, 0.72, [对象], size: 6.3pt, fill: bgray)
})

#let fig-3-2() = canvas(length: 0.88cm, {
  bbox(-2.4, 0, 0.9, 0.55, [$b_0$])
  bsum(-1.3, 0)
  bbox(-0.25, 0, 0.8, 0.55, [$integral$])
  bbox(1.05, 0, 0.8, 0.55, [$integral$])
  calabel(1.55, 0, [$dots.v$], size: 8pt)
  bbox(2.35, 0, 0.8, 0.55, [$integral$])
  arw((-3.4, 0), (-2.88, 0))
  calabel(-3.55, 0.0, [$u(t)$], size: 7.8pt)
  arw((-1.93, 0), (-1.47, 0))
  arw((-1.12, 0), (-0.68, 0))
  arw((0.18, 0), (0.63, 0))
  arw((1.48, 0), (1.93, 0))
  arw((2.78, 0), (3.55, 0))
  calabel(3.25, 0.22, [$y(t)$], size: 7.8pt)
  arw((-1.3, 1.15), (-1.3, 0.17))
  calabel(-0.95, 1.05, [$f(t)$], size: 7.8pt)
  calabel(-1.05, -0.05, [+], size: 6.6pt)
  calabel(-0.78, 0.12, [+], size: 6.6pt)
  calabel(0.4, -0.52, [$N$ 个积分器级联], size: 6.4pt, fill: bgray)
})

#let fig-3-3() = canvas(length: 0.86cm, {
  // 上行
  calabel(-4.6, 1.1, [$u_0$], size: 7.8pt)
  bsum(-3.4, 1.1)
  bbox(-1.9, 1.1, 0.9, 0.52, [$1/b_0$], size: 8pt)
  bsum(0.0, 1.1)
  bbox(1.75, 1.1, 1.5, 0.6, [积分器链 $1/s^N$], size: 7.2pt)
  arw((-4.15, 1.1), (-3.58, 1.1))
  arw((-3.22, 1.1), (-2.38, 1.1))
  arw((-1.42, 1.1), (-0.18, 1.1))
  arw((0.18, 1.1), (0.98, 1.1))
  arw((2.52, 1.1), (3.35, 1.1))
  calabel(3.0, 1.32, [$y(t)$], size: 7.8pt)
  arw((-3.4, 2.15), (-3.4, 1.28))
  calabel(-3.0, 2.02, [$hat(f)(t)$], size: 7.8pt)
  calabel(-3.15, 1.05, [−], size: 6.8pt)
  arw((0.0, 2.15), (0.0, 1.28))
  calabel(0.5, 2.02, [$f(t)$], size: 7.8pt)
  calabel(0.2, 1.3, [+], size: 6.8pt)
  calabel(-0.77, 0.98, [+], size: 6.8pt)
  calabel(-1.9, 1.55, [受扰积分器链（3.2）], size: 6.4pt, fill: bgray)
  // 中间等价箭头
  arw((0.0, 0.55), (0.0, -0.45), stroke: 0.8pt + bblue)
  calabel(1.75, 0.05, [理想估计时近似等价], size: 6.6pt, fill: bblue)
  // 下行
  calabel(-4.6, -0.95, [$u_0$], size: 7.8pt)
  bbox(0.2, -0.95, 1.6, 0.6, [积分器链 $1/s^N$], size: 7.2pt)
  arw((-4.15, -0.95), (-0.68, -0.95))
  arw((1.08, -0.95), (2.25, -0.95))
  calabel(2.65, -0.72, [$y(t)$], size: 7.8pt)
  calabel(2.05, -1.48, [单位增益积分器链（3.4）], size: 6.4pt, fill: bgray)
})

#let fig-3-4() = canvas(length: 0.86cm, {
  bsum(-3.5, 0.2)
  bbox(-1.7, 0.2, 0.78, 0.55, [$integral$])
  bbox(0.25, 0.2, 0.78, 0.55, [$integral$])
  calabel(1.25, 0.2, [$dots.v$], size: 8pt)
  bbox(2.15, 0.2, 0.78, 0.55, [$integral$])
  arw((-4.6, 0.2), (-3.68, 0.2))
  calabel(-4.55, 0.48, [$u_0(t)$], size: 7.8pt)
  arw((-3.32, 0.2), (-2.12, 0.2))
  arw((-1.3, 0.2), (-0.15, 0.2))
  arw((0.65, 0.2), (0.9, 0.2))
  arw((1.6, 0.2), (1.75, 0.2))
  arw((2.55, 0.2), (3.35, 0.2))
  calabel(3.15, 0.48, [$y$], size: 7.8pt)
  // 状态标注
  calabel(-0.55, 0.65, [$y = x_1$], size: 6.8pt)
  calabel(0.3, 0.88, [$dot(y) = x_2$], size: 6.8pt)
  calabel(2.75, 0.9, [$y^((N-1)) = x_N$], size: 6.8pt)
  // 反馈支路
  let ybus = -1.75
  draw.circle((-0.55, 0.2), radius: 0.05, fill: ink)
  arw((-0.55, 0.2), (-0.55, -0.75), arrow: false)
  bbox(-0.55, -1.0, 0.62, 0.42, [$k_1$], size: 7.4pt)
  arw((-0.55, -1.22), (-0.55, ybus), arrow: false)
  draw.circle((1.05, 0.2), radius: 0.05, fill: ink)
  arw((1.05, 0.2), (1.05, -0.75), arrow: false)
  bbox(1.05, -1.0, 0.62, 0.42, [$k_2$], size: 7.4pt)
  arw((1.05, -1.22), (1.05, ybus), arrow: false)
  draw.circle((3.05, 0.2), radius: 0.05, fill: ink)
  arw((3.05, 0.2), (3.05, -0.75), arrow: false)
  bbox(3.05, -1.0, 0.62, 0.42, [$k_N$], size: 7.4pt)
  arw((3.05, -1.22), (3.05, ybus), arrow: false)
  arw((3.05, ybus), (-3.5, ybus), arrow: false)
  arw((-3.5, ybus), (-3.5, 0.04))
  calabel(-3.22, -0.05, [−], size: 7pt)
  calabel(-0.2, ybus - 0.32, [线性状态反馈控制器], size: 6.6pt, fill: bblue)
})

#let fig-3-5() = canvas(length: 0.92cm, {
  // 被控对象
  bbox(2.5, 0.9, 1.7, 0.85, [被控对象（3.2）], size: 7.6pt)
  arw((2.5, 1.95), (2.5, 1.35), stroke: 0.75pt + bred)
  calabel(2.9, 1.85, [$f(t)$], size: 7pt, fill: bred)
  // 求和点
  bsum(-1.2, 0.9, r: 0.17)
  // r -> k1 -> sum
  arw((-5.4, 1.7), (-4.6, 1.7))
  calabel(-5.3, 1.98, [$r(t)$], size: 7.8pt)
  bbox(-4.1, 1.7, 0.8, 0.5, [$k_1$], size: 7.8pt)
  arw((-3.7, 1.7), (-1.2, 1.7), arrow: false)
  arw((-1.2, 1.7), (-1.2, 1.08))
  calabel(-0.95, 1.55, [+], size: 6.8pt)
  // sum -> 1/b0 -> plant
  arw((-1.02, 0.9), (-0.42, 0.9))
  bbox(0.1, 0.9, 0.85, 0.52, [$1/b_0$], size: 8pt)
  arw((0.53, 0.9), (1.63, 0.9))
  calabel(1.08, 1.12, [$u(t)$], size: 7.6pt)
  arw((3.35, 0.9), (4.65, 0.9))
  calabel(4.25, 1.12, [$y(t)$], size: 7.8pt)
  calabel(4.3, 0.52, [对象输出], size: 6.1pt, fill: bgray)
  // 观测器
  bbox(1.4, -0.95, 3.2, 0.8, [扩张状态观测器（ESO）], size: 6.9pt)
  // u -> ESO
  draw.circle((0.85, 0.9), radius: 0.05, fill: ink)
  arw((0.85, 0.9), (0.85, -0.5), arrow: false)
  arw((0.85, -0.5), (-0.5, -0.5), arrow: false)
  arw((-0.5, -0.5), (-0.5, -0.95), arrow: false)
  arw((-0.5, -0.95), (-0.2, -0.95))
  calabel(1.08, -0.35, [$u$], size: 7.2pt)
  // y -> ESO
  draw.circle((4.5, 0.9), radius: 0.05, fill: ink)
  arw((4.5, 0.9), (4.5, -0.95), arrow: false)
  arw((4.5, -0.95), (3.0, -0.95))
  calabel(4.78, -0.25, [$y$], size: 7.2pt)
  // ESO -> 状态反馈 k^T -> sum
  arw((0.7, -0.55), (0.7, 0.3), arrow: false)
  arw((0.7, 0.3), (-3.3, 0.3), arrow: false)
  bbox(-3.3, 0.62, 0.95, 0.46, [$bold(k)^T$], size: 7.6pt)
  arw((-3.3, 0.3), (-3.3, 0.39), arrow: false)
  arw((-3.3, 0.85), (-3.3, 0.9), arrow: false)
  arw((-3.3, 0.9), (-1.38, 0.9))
  calabel(-1.05, 0.68, [−], size: 7pt)
  // ESO -> fhat -> sum
  arw((1.6, -0.525), (1.6, -0.12), arrow: false)
  arw((1.6, -0.12), (-1.2, -0.12), arrow: false)
  arw((-1.2, -0.12), (-1.2, 0.72))
  calabel(-0.98, 0.28, [−], size: 7pt)
  calabel(-2.3, 0.06, [$hat(x)_1, dots, hat(x)_N$], size: 6.4pt)
  calabel(-2.35, -0.38, [$hat(x)_(N+1) = hat(f)$], size: 6.4pt)
})

#let fig-3-6() = canvas(length: 0.92cm, {
  // 被控对象
  bbox(2.85, 0.5, 1.5, 0.82, [实际对象], size: 7.8pt)
  bsum(0.2, 0.5, r: 0.16)
  // 外环控制器
  bbox(-2.7, 0.95, 1.45, 0.55, [状态反馈 $bold(k)^T$], size: 7.4pt)
  // r
  arw((-5.0, 0.95), (-3.43, 0.95))
  calabel(-4.75, 1.22, [$r(t)$], size: 7.8pt)
  // u0
  arw((-1.97, 0.95), (-0.7, 0.95), arrow: false)
  arw((-0.7, 0.95), (-0.7, 0.5), arrow: false)
  arw((-0.7, 0.5), (0.04, 0.5))
  calabel(-0.9, 0.74, [$u_0$], size: 7.2pt)
  // fhat 补偿进入求和点（自观测器）
  arw((0.2, -0.775), (0.2, 0.34))
  calabel(0.5, 0.8, [$-hat(f)$], size: 7.0pt, fill: bred)
  // 内环增益 1/b0
  bbox(1.05, 0.5, 0.7, 0.48, [$1/b_0$], size: 7.8pt)
  // 扰动 f
  arw((2.85, 1.55), (2.85, 0.9))
  calabel(3.2, 1.4, [$f(t)$], size: 7.4pt, fill: bred)
  // 输出
  arw((3.6, 0.5), (4.95, 0.5))
  calabel(4.6, 0.76, [$y(t)$], size: 7.8pt)
  // 内环虚拟对象虚线框
  draw.rect((-0.75, -0.32), (3.95, 1.3), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.06, fill: none)
  calabel(-0.35, 1.12, [内环：虚拟对象], size: 6.2pt, fill: bblue)
  // 观测器
  bbox(1.3, -1.05, 2.6, 0.55, [ESO], size: 7.6pt)
  // y 反馈到外环和观测器
  draw.circle((4.35, 0.5), radius: 0.05, fill: ink)
  arw((4.35, 0.5), (4.35, -1.05), arrow: false)
  arw((4.35, -1.05), (2.6, -1.05))
  arw((4.35, 0.5), (4.35, -0.14), arrow: false)
  arw((4.35, -0.14), (-2.7, -0.14), arrow: false)
  arw((-2.7, -0.14), (-2.7, 0.67))
  calabel(-1.3, 0.03, [估计状态 $hat(bold(x))$], size: 6.3pt)
  calabel(4.6, -0.38, [$y$], size: 7pt)
  // u 到观测器
  draw.circle((1.75, 0.5), radius: 0.05, fill: ink)
  arw((1.75, 0.5), (1.75, -0.775))
  calabel(1.98, -0.35, [$u$], size: 7pt)
})

// =====================================================================
// 第 4 章
// =====================================================================
#let fig-4-1() = canvas(length: 0.78cm, {
  // 对象
  bbox(3.3, 0.6, 1.6, 0.85, [被控对象], size: 8pt)
  // 对象输入端求和（扰动 d）
  bsum(1.9, 0.6, r: 0.16)
  arw((1.9, 1.65), (1.9, 0.77))
  calabel(2.35, 1.5, [$d(t)$], size: 7.8pt)
  calabel(2.12, 0.5, [+], size: 6.6pt)
  arw((2.06, 0.6), (2.48, 0.6))
  arw((4.12, 0.6), (5.15, 0.6))
  calabel(4.7, 0.86, [$y(t)$], size: 7.8pt)
  // 控制器求和点
  bsum(-2.9, 0.6, r: 0.16)
  // r -> ks -> 求和
  arw((-5.1, 0.6), (-4.55, 0.6))
  calabel(-4.88, 0.86, [$r(t)$], size: 7.8pt)
  bbox(-4.15, 0.6, 0.65, 0.48, [$k_s$], size: 7.8pt)
  arw((-3.82, 0.6), (-3.08, 0.6))
  calabel(-3.0, 0.38, [+], size: 6.8pt)
  // 求和 -> u -> 对象
  arw((-2.72, 0.6), (-1.4, 0.6))
  calabel(-2.0, 0.86, [$u(t)$], size: 7.6pt)
  arw((-1.4, 0.6), (1.72, 0.6))
  // 观测器
  bbox(1.5, -1.15, 3.2, 0.85, [观测器（含扰动模型）], size: 7.2pt)
  // y -> 观测器
  draw.circle((4.55, 0.6), radius: 0.05, fill: ink)
  arw((4.55, 0.6), (4.55, -1.15), arrow: false)
  arw((4.55, -1.15), (3.1, -1.15))
  // u -> 观测器
  draw.circle((0.6, 0.6), radius: 0.05, fill: ink)
  arw((0.6, 0.6), (0.6, -0.72))
  calabel(0.85, -0.35, [$u$], size: 7pt)
  // kc 反馈回路（估计对象状态）
  arw((0.9, -0.72), (0.9, -0.3), arrow: false)
  arw((0.9, -0.3), (-2.9, -0.3), arrow: false)
  bbox(-2.9, -0.03, 0.8, 0.42, [$bold(k)_c^T$], size: 7.2pt)
  arw((-2.9, -0.3), (-2.9, -0.24), arrow: false)
  arw((-2.9, 0.18), (-2.9, 0.45))
  calabel(-2.6, 0.3, [−], size: 7pt)
  calabel(-0.9, -0.15, [$hat(bold(x))$], size: 6.6pt)
  // kd 反馈回路（估计扰动状态）
  arw((1.6, -0.72), (1.6, 1.45), arrow: false)
  arw((1.6, 1.45), (-2.9, 1.45), arrow: false)
  bbox(-2.9, 1.12, 0.8, 0.42, [$bold(k)_d^T$], size: 7.2pt)
  arw((-2.9, 1.45), (-2.9, 1.33), arrow: false)
  arw((-2.9, 0.91), (-2.9, 0.75))
  calabel(-2.6, 0.98, [−], size: 7pt)
  calabel(1.0, 1.3, [$hat(bold(x))_d$], size: 6.6pt)
})

#let fig-4-2() = canvas(length: 0.84cm, {
  draw.rect((-4.9, -1.35), (2.85, 1.35), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.08, fill: none)
  calabel(-4.55, 1.12, [ADRC], size: 7.6pt, fill: bblue)
  bbox(3.3, 0.5, 1.6, 0.85, [被控对象], size: 8pt)
  bbox(-3.6, 0.5, 2.05, 0.58, [$C_"PF"^"NR"(s)$], size: 8pt)
  bsum(-1.35, 0.5, r: 0.16)
  bbox(0.15, 0.5, 1.55, 0.58, [$C_"FB"(s)$], size: 8pt)
  arw((-5.2, 0.5), (-4.62, 0.5))
  calabel(-5.0, 0.78, [$r(s)$], size: 7.8pt)
  arw((-2.58, 0.5), (-1.53, 0.5))
  arw((-1.19, 0.5), (-0.61, 0.5))
  arw((0.93, 0.5), (2.48, 0.5))
  calabel(1.8, 0.78, [$u(s)$], size: 7.8pt)
  arw((4.1, 0.5), (5.25, 0.5))
  calabel(4.8, 0.78, [$y(s)$], size: 7.8pt)
  calabel(-1.12, 0.25, [−], size: 7pt)
  // 反馈
  draw.circle((4.6, 0.5), radius: 0.05, fill: ink)
  arw((4.6, 0.5), (4.6, -0.95), arrow: false)
  arw((4.6, -0.95), (-1.35, -0.95), arrow: false)
  arw((-1.35, -0.95), (-1.35, 0.32))
})

#let fig-4-3() = canvas(length: 0.82cm, {
  draw.rect((-4.75, -1.15), (2.55, 1.35), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.08, fill: none)
  calabel(-4.4, 1.12, [ADRC], size: 7.6pt, fill: bblue)
  bbox(3.3, 0.9, 1.55, 0.82, [被控对象], size: 8pt)
  // r 分支
  arw((-5.2, 0.9), (-4.15, 0.9))
  calabel(-4.95, 1.18, [$r(s)$], size: 7.8pt)
  draw.circle((-4.15, 0.9), radius: 0.05, fill: ink)
  bbox(-2.75, 0.9, 1.65, 0.55, [$C_"PF"(s)$], size: 8pt)
  arw((-4.15, 0.9), (-3.6, 0.9))
  arw((-1.9, 0.9), (-0.83, 0.9))
  bsum(-0.65, 0.9, r: 0.16)
  bbox(0.55, 0.9, 1.5, 0.55, [$C_"FB"(s)$], size: 8pt)
  arw((-0.47, 0.9), (-0.23, 0.9))
  arw((1.32, 0.9), (1.95, 0.9))
  bsum(2.12, 0.9, r: 0.16)
  arw((2.3, 0.9), (2.5, 0.9))
  arw((4.1, 0.9), (5.25, 0.9))
  calabel(4.8, 1.16, [$y(s)$], size: 7.8pt)
  // 前馈支路
  arw((-4.15, 0.9), (-4.15, -0.35), arrow: false)
  arw((-4.15, -0.35), (-1.95, -0.35), arrow: false)
  bbox(-0.95, -0.35, 1.65, 0.52, [$C_"FF"(s)$], size: 8pt)
  arw((-0.12, -0.35), (2.12, -0.35), arrow: false)
  arw((2.12, -0.35), (2.12, 0.72))
  calabel(2.35, -0.12, [+], size: 7pt)
  calabel(0.52, 0.22, [−], size: 7pt)
  // 反馈
  draw.circle((4.6, 0.9), radius: 0.05, fill: ink)
  arw((4.6, 0.9), (4.6, -0.95), arrow: false)
  arw((4.6, -0.95), (-0.65, -0.95), arrow: false)
  arw((-0.65, -0.95), (-0.65, 0.72))
})

// =====================================================================
// 第 5 章
// =====================================================================
#let fig-5-table1() = {
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 4.5pt, y: 4.5pt),
    align: (center + horizon, center + horizon, center + horizon, center + horizon),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    [],
    text(weight: "bold", [来自 $r$（参考信号）]),
    text(weight: "bold", [来自 $d$（扰动）]),
    text(weight: "bold", [来自 $n$（噪声）]),
    text(weight: "bold", [到 $y$]),
    [$G_(y r)(s) = (P dot (C_"FF" + C_"FB" C_"PF"))/(1 + P C_"FB")$],
    [$G_(y d)(s) = P/(1 + P C_"FB")$],
    [$G_(y n)(s) = 1/(1 + P C_"FB")$],
    text(weight: "bold", [到 $u$]),
    [$G_(u r)(s) = (C_"FF" + C_"FB" C_"PF")/(1 + P C_"FB")$],
    [$G_(u d)(s) = (-P C_"FB")/(1 + P C_"FB")$],
    [$G_(u n)(s) = (-C_"FB")/(1 + P C_"FB")$],
  )
}

#let fig-5-3() = canvas(length: 0.86cm, {
  bbox(-1.7, 0.5, 2.15, 0.85, [连续时间 ADRC], size: 7.2pt)
  bsum(0.55, 0.5, r: 0.16)
  bbox(2.25, 0.5, 1.5, 0.85, [对象 $P(s)$], size: 8pt)
  bsum(3.65, 0.5, r: 0.16)
  arw((-4.9, 0.5), (-2.72, 0.5))
  calabel(-4.65, 0.78, [$r(t)$], size: 7.8pt)
  arw((-0.68, 0.5), (0.37, 0.5))
  calabel(-0.1, 0.78, [$u(t)$], size: 7.6pt)
  arw((0.73, 0.5), (1.48, 0.5))
  arw((3.02, 0.5), (3.47, 0.5))
  arw((3.83, 0.5), (4.75, 0.5))
  calabel(4.4, 0.78, [$y(t)$], size: 7.8pt)
  // 扰动 d
  arw((0.55, 1.7), (0.55, 0.68))
  calabel(0.98, 1.55, [$d(t)$], size: 7.6pt, fill: bred)
  calabel(0.76, 0.44, [+], size: 6.8pt)
  // 噪声 n
  arw((3.65, 1.7), (3.65, 0.68))
  calabel(4.12, 1.55, [$n(t)$], size: 7.6pt, fill: bred)
  calabel(3.86, 0.44, [+], size: 6.8pt)
  // 反馈
  draw.circle((4.3, 0.5), radius: 0.05, fill: ink)
  arw((4.3, 0.5), (4.3, -1.2), arrow: false)
  arw((4.3, -1.2), (-1.7, -1.2), arrow: false)
  arw((-1.7, -1.2), (-1.7, 0.06))
  calabel(1.4, -1.0, [反馈测量输出], size: 6.3pt, fill: bgray)
})

#let fig-5-5() = canvas(length: 0.82cm, {
  draw.rect((-4.65, -1.05), (0.88, 1.3), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-4.35, 1.08, [ADRC], size: 7.4pt, fill: bblue)
  // 前馈/前置滤波与反馈控制器
  arw((-5.15, 0.85), (-4.12, 0.85))
  calabel(-4.9, 1.12, [$r$], size: 7.8pt)
  draw.circle((-4.12, 0.85), radius: 0.05, fill: ink)
  bbox(-3.25, 0.85, 1.3, 0.5, [$C_"PF"$], size: 7.6pt)
  arw((-4.12, 0.85), (-3.9, 0.85))
  arw((-2.6, 0.85), (-2.3, 0.85))
  bsum(-2.12, 0.85, r: 0.15)
  bbox(-0.95, 0.85, 1.25, 0.5, [$C_"FB"$], size: 7.6pt)
  arw((-1.97, 0.85), (-1.58, 0.85))
  arw((-0.32, 0.85), (0.18, 0.85))
  bsum(0.35, 0.85, r: 0.15)
  arw((0.5, 0.85), (0.88, 0.85))
  // 前馈 CFF
  arw((-4.12, 0.85), (-4.12, -0.35), arrow: false)
  arw((-4.12, -0.35), (-2.98, -0.35), arrow: false)
  bbox(-2.3, -0.35, 1.25, 0.48, [$C_"FF"$], size: 7.6pt)
  arw((-1.67, -0.35), (0.35, -0.35), arrow: false)
  arw((0.35, -0.35), (0.35, 0.7))
  calabel(0.55, -0.12, [+], size: 6.8pt)
  calabel(0.08, 0.25, [+], size: 6.8pt)
  calabel(-1.86, 0.62, [−], size: 6.8pt)
  // u -> d 求和 -> 对象
  bsum(1.25, 0.85, r: 0.15)
  arw((0.88, 0.85), (1.1, 0.85))
  calabel(0.92, 0.32, [$u$], size: 7pt)
  bbox(2.55, 0.85, 1.35, 0.75, [对象 $P(s)$], size: 7.8pt)
  arw((1.4, 0.85), (1.87, 0.85))
  arw((1.25, 1.75), (1.25, 1.0))
  calabel(1.68, 1.62, [$d$], size: 7.6pt, fill: bred)
  calabel(1.46, 0.8, [+], size: 6.8pt)
  bsum(3.7, 0.85, r: 0.15)
  arw((3.22, 0.85), (3.55, 0.85))
  arw((3.85, 0.85), (4.75, 0.85))
  calabel(4.42, 1.1, [$y$], size: 7.8pt)
  arw((3.7, 1.75), (3.7, 1.0))
  calabel(4.12, 1.62, [$n$], size: 7.6pt, fill: bred)
  calabel(3.9, 0.8, [+], size: 6.8pt)
  // 反馈
  draw.circle((4.35, 0.85), radius: 0.05, fill: ink)
  arw((4.35, 0.85), (4.35, -0.95), arrow: false)
  arw((4.35, -0.95), (-2.12, -0.95), arrow: false)
  arw((-2.12, -0.95), (-2.12, 0.68))
})

// =====================================================================
// 第 6 章
// =====================================================================
#let fig-6-3() = canvas(length: 0.78cm, {
  draw.rect((-6.0, -1.65), (1.2, 2.1), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-5.65, 1.9, [ADRC+], size: 7.6pt, fill: bblue)
  bbox(-5.25, 1.35, 1.35, 0.52, [轨迹发生器], size: 6.8pt)
  bsum(-3.35, 1.35, r: 0.15)
  bbox(-2.05, 1.35, 1.15, 0.5, [$bold(k)^T bold(1)$], size: 7.2pt)
  bbox(-0.55, 1.35, 0.75, 0.5, [$1/b_0$], size: 7.6pt)
  bbox(2.55, 1.35, 1.65, 0.8, [被控对象（3.2）], size: 7.4pt)
  arw((-4.55, 1.35), (-3.52, 1.35))
  arw((-3.2, 1.35), (-2.65, 1.35))
  arw((-1.47, 1.35), (-0.95, 1.35))
  arw((-0.17, 1.35), (1.7, 1.35))
  calabel(0.8, 1.58, [$u(t)$], size: 7.4pt)
  arw((3.4, 1.35), (4.4, 1.35))
  calabel(4.05, 1.58, [$y(t)$], size: 7.6pt)
  arw((2.55, 2.25), (2.55, 1.78), stroke: 0.75pt + bred)
  calabel(2.98, 2.12, [$f(t)$], size: 7.2pt, fill: bred)
  calabel(-4.65, 1.08, [$bold(r)(t)$], size: 7.2pt)
  // 观测器
  bbox(1.15, -0.95, 2.85, 0.75, [扩张状态观测器 ESO], size: 7.2pt)
  // u -> ESO
  draw.circle((0.85, 1.35), radius: 0.05, fill: ink)
  arw((0.85, 1.35), (0.85, -0.2), arrow: false)
  arw((0.85, -0.2), (-0.35, -0.2), arrow: false)
  arw((-0.35, -0.2), (-0.35, -0.95), arrow: false)
  arw((-0.35, -0.95), (-0.28, -0.95))
  calabel(1.05, 0.05, [$u$], size: 6.8pt)
  // y -> ESO
  draw.circle((4.0, 1.35), radius: 0.05, fill: ink)
  arw((4.0, 1.35), (4.0, -0.95), arrow: false)
  arw((4.0, -0.95), (2.58, -0.95))
  calabel(4.25, 0.3, [$y$], size: 6.8pt)
  // ESO -> sum (−)
  arw((0.45, -0.58), (0.45, 0.3), arrow: false)
  arw((0.45, 0.3), (-3.35, 0.3), arrow: false)
  arw((-3.35, 0.3), (-3.35, 1.18))
  calabel(-3.05, 0.86, [−], size: 6.8pt)
  calabel(-1.6, 0.12, [$hat(bold(x))(t)$], size: 6.5pt)
})

#let fig-6-5() = canvas(length: 0.86cm, {
  bbox(-5.2, 1.05, 1.35, 0.6, [轨迹发生器], size: 7.0pt)
  bbox(-3.35, 1.05, 1.6, 0.55, [$1/k_1 dot bold(k)^T bold(1)$], size: 7.0pt)
  draw.rect((-2.0, 0.15), (0.75, 1.85), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-1.7, 1.67, [ADRC], size: 7.2pt, fill: bblue)
  bbox(-0.62, 1.05, 1.05, 0.85, [传递函数\ 实现], size: 6.8pt)
  bbox(2.25, 1.05, 1.45, 0.8, [被控对象], size: 7.8pt)
  arw((-4.52, 1.05), (-4.17, 1.05))
  calabel(-4.38, 1.35, [$bold(r)(t)$], size: 6.8pt)
  arw((-2.55, 1.05), (-1.17, 1.05))
  calabel(-1.95, 1.4, [$bold(r)(t)$ 的\ 参考输入], size: 6.2pt)
  arw((0.13, 1.05), (1.5, 1.05))
  calabel(0.8, 1.32, [$u(t)$], size: 7.2pt)
  arw((3.0, 1.05), (4.15, 1.05))
  calabel(3.8, 1.32, [$y(t)$], size: 7.4pt)
  // 反馈
  draw.circle((3.65, 1.05), radius: 0.05, fill: ink)
  arw((3.65, 1.05), (3.65, -0.45), arrow: false)
  arw((3.65, -0.45), (-0.62, -0.45), arrow: false)
  arw((-0.62, -0.45), (-0.62, 0.62))
})

#let fig-6-6() = canvas(length: 0.82cm, {
  draw.rect((-5.15, -1.6), (2.2, 2.05), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-4.8, 1.82, [非线性 ADRC], size: 7.4pt, fill: bblue)
  bbox(3.35, 0.85, 1.5, 0.82, [被控对象], size: 7.8pt)
  bsum(1.55, 0.85, r: 0.15)
  bbox(-3.95, 1.25, 1.35, 0.58, [非线性 TD], size: 7.0pt)
  bbox(-1.65, 1.25, 1.55, 0.58, [非线性 NLSEF], size: 7.0pt)
  bbox(0.15, 1.25, 0.72, 0.48, [$1/b_0$], size: 7.4pt)
  bbox(0.75, -0.95, 2.5, 0.62, [非线性 NESO], size: 7.0pt)
  arw((-5.1, 1.25), (-4.65, 1.25))
  calabel(-4.9, 1.52, [$r(t)$], size: 7.2pt)
  arw((-3.27, 1.25), (-2.45, 1.25))
  calabel(-2.85, 1.52, [$hat(bold(r))(t)$], size: 6.6pt)
  arw((-0.87, 1.25), (-0.23, 1.25))
  calabel(-0.5, 1.52, [$u_0$], size: 6.8pt)
  arw((0.52, 1.25), (1.38, 1.25))
  arw((1.73, 0.85), (2.6, 0.85))
  calabel(1.95, 1.1, [$u(t)$], size: 7.2pt)
  calabel(1.3, 0.66, [+], size: 6.4pt)
  arw((1.55, 1.75), (1.55, 1.0), stroke: 0.7pt + bred)
  calabel(1.95, 1.62, [$f$], size: 7pt, fill: bred)
  arw((4.12, 0.85), (5.15, 0.85))
  calabel(4.75, 1.1, [$y(t)$], size: 7.4pt)
  // y -> NESO
  draw.circle((4.5, 0.85), radius: 0.05, fill: ink)
  arw((4.5, 0.85), (4.5, -0.95), arrow: false)
  arw((4.5, -0.95), (3.25, -0.95))
  calabel(4.75, 0.15, [$y$], size: 6.6pt)
  // u -> NESO
  draw.circle((0.75, 1.25), radius: 0.05, fill: ink)
  arw((0.75, 1.25), (0.75, 0.0), arrow: false)
  arw((0.75, 0.0), (0.75, -0.64))
  calabel(0.95, 0.3, [$u$], size: 6.6pt)
  // NESO -> NLSEF
  arw((0.2, -0.64), (0.2, 0.55), arrow: false)
  arw((0.2, 0.55), (-1.65, 0.55), arrow: false)
  arw((-1.65, 0.55), (-1.65, 0.96))
  calabel(-1.15, 0.35, [$hat(x)_1, dots, hat(x)_(N+1)$], size: 6.2pt)
  calabel(-1.2, 0.78, [−], size: 6.4pt)
})

#let fig-6-7() = canvas(length: 0.84cm, {
  bsum(-2.75, 1.0, r: 0.15)
  bbox(-1.15, 1.0, 1.55, 0.55, [$-rho dot op("sign")(dot)$], size: 7.0pt)
  bbox(0.95, 1.0, 0.72, 0.52, [$integral$], size: 7.6pt)
  bbox(2.45, 1.0, 0.72, 0.52, [$integral$], size: 7.6pt)
  arw((-4.1, 1.0), (-2.92, 1.0))
  calabel(-3.85, 1.28, [$r(t)$], size: 7.4pt)
  arw((-2.6, 1.0), (-1.93, 1.0))
  arw((-0.37, 1.0), (0.59, 1.0))
  arw((1.31, 1.0), (2.09, 1.0))
  arw((2.81, 1.0), (3.75, 1.0))
  calabel(3.45, 1.28, [$hat(r)(t)$], size: 7.2pt)
  calabel(1.45, 1.38, [$dot(hat(r))(t)$], size: 6.8pt)
  calabel(0.1, 1.38, [$dot.double(hat(r))(t)$], size: 6.8pt)
  // rhat 反馈
  draw.circle((3.35, 1.0), radius: 0.045, fill: ink)
  arw((3.35, 1.0), (3.35, -1.5), arrow: false)
  arw((3.35, -1.5), (-2.75, -1.5), arrow: false)
  arw((-2.75, -1.5), (-2.75, 0.83))
  // 非线性项反馈
  draw.circle((1.55, 1.0), radius: 0.045, fill: ink)
  arw((1.55, 1.0), (1.55, -0.65), arrow: false)
  arw((1.55, -0.65), (0.75, -0.65), arrow: false)
  bbox(0.0, -0.65, 1.35, 0.48, [$(s dot |s|)\/(2 rho)$], size: 6.8pt)
  arw((-0.69, -0.65), (-2.25, -0.65), arrow: false)
  arw((-2.25, -0.65), (-2.25, 0.2), arrow: false)
  arw((-2.25, 0.2), (-2.75, 0.83))
  // 符号标注
  calabel(-2.45, 1.18, [−], size: 6.8pt)
  calabel(-2.55, 0.38, [+], size: 6.8pt)
  calabel(-2.05, 0.5, [+], size: 6.8pt)
})

#let fig-6-8() = canvas(length: 0.86cm, {
  bbox(-3.2, 0.9, 1.55, 0.7, [非线性 TD], size: 7.4pt)
  bbox(0.6, 1.45, 1.85, 0.55, [轨迹发生器\ 或前馈通道], size: 6.6pt)
  bbox(0.6, 0.35, 1.85, 0.55, [参考信号及其\ 一二阶导数], size: 6.6pt)
  arw((-5.0, 0.9), (-4.0, 0.9))
  calabel(-4.65, 1.18, [$r(t) = sin(2.5 t)$], size: 6.8pt)
  arw((-2.4, 1.05), (-0.35, 1.45), arrow: false)
  arw((-0.35, 1.45), (-0.35, 1.45), arrow: false)
  arw((-0.35, 1.45), (0.6, 1.45))
  arw((-2.4, 0.75), (-0.35, 0.35), arrow: false)
  arw((-0.35, 0.35), (0.6, 0.35))
  calabel(-1.3, 1.52, [$hat(r)(t)$], size: 6.8pt)
  calabel(-1.35, 0.14, [$dot(hat(r))(t)$], size: 6.8pt)
  arw((2.6, 0.9), (3.6, 0.9))
  calabel(3.1, 1.16, [控制器], size: 6.6pt)
  calabel(0.6, -0.52, [$rho = 20$：估计尽量逼近真实信号], size: 6.4pt, fill: bgray)
})

#let fig-6-9() = canvas(length: 0.86cm, {
  bbox(-3.2, 0.9, 1.55, 0.7, [非线性 TD], size: 7.4pt)
  bbox(0.6, 1.45, 1.85, 0.55, [平滑暂态过程], size: 6.8pt)
  bbox(0.6, 0.35, 1.85, 0.55, [速度参考信号], size: 6.8pt)
  arw((-5.0, 0.9), (-4.0, 0.9))
  calabel(-4.55, 1.18, [阶跃 $r(t)$], size: 6.8pt)
  arw((-2.4, 1.05), (0.6, 1.45))
  arw((-2.4, 0.75), (0.6, 0.35))
  calabel(-1.3, 1.52, [$hat(r)(t)$], size: 6.8pt)
  calabel(-1.35, 0.14, [$dot(hat(r))(t)$], size: 6.8pt)
  arw((2.6, 1.45), (3.6, 1.45))
  arw((2.6, 0.35), (3.6, 0.35))
  calabel(4.05, 0.9, [被控对象], size: 6.6pt)
  calabel(0.6, -0.52, [$rho = 0.4$：只要求实际可实现], size: 6.4pt, fill: bgray)
})

#let fig-6-12() = canvas(length: 0.8cm, {
  draw.rect((-4.4, -1.55), (1.0, 1.55), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-4.1, 1.35, [基于误差的 ADRC], size: 6.8pt, fill: bblue)
  bsum(-3.55, 0.9, r: 0.16)
  bbox(2.55, 0.9, 1.55, 0.8, [被控对象], size: 7.8pt)
  arw((-5.15, 0.9), (-3.73, 0.9))
  calabel(-4.9, 1.18, [$r(t)$], size: 7.4pt)
  arw((-3.37, 0.9), (-2.35, 0.9))
  calabel(-2.85, 1.18, [$e(t)$], size: 7.2pt)
  bbox(-1.65, 0.9, 1.2, 0.5, [$bold(k)^T bold(1)$], size: 7.2pt)
  bbox(-0.25, 0.9, 0.72, 0.5, [$1/b_0$], size: 7.6pt)
  arw((-1.05, 0.9), (-0.63, 0.9))
  arw((0.11, 0.9), (1.75, 0.9))
  calabel(0.92, 1.16, [$u(t)$], size: 7.2pt)
  arw((3.32, 0.9), (4.55, 0.9))
  calabel(4.15, 1.16, [$y(t)$], size: 7.6pt)
  arw((2.55, 1.85), (2.55, 1.32), stroke: 0.7pt + bred)
  calabel(2.95, 1.72, [$f^*(t)$], size: 6.8pt, fill: bred)
  // 观测器
  bbox(1.0, -0.95, 2.75, 0.7, [扩张状态观测器 ESO], size: 7.0pt)
  // e -> ESO
  draw.circle((-3.0, 0.9), radius: 0.05, fill: ink)
  arw((-3.0, 0.9), (-3.0, -0.95), arrow: false)
  arw((-3.0, -0.95), (-0.4, -0.95))
  calabel(-2.1, -0.7, [$e$], size: 6.8pt)
  // u -> ESO
  draw.circle((0.8, 0.9), radius: 0.05, fill: ink)
  arw((0.8, 0.9), (0.8, -0.6))
  calabel(1.02, -0.1, [$u$], size: 6.6pt)
  // ESO -> k^T1
  arw((0.3, -0.6), (0.3, 0.25), arrow: false)
  arw((0.3, 0.25), (-1.65, 0.25), arrow: false)
  arw((-1.65, 0.25), (-1.65, 0.63))
  calabel(-0.85, 0.08, [$hat(bold(x))(t)$], size: 6.4pt)
  // 反馈 y -> sum
  draw.circle((4.15, 0.9), radius: 0.05, fill: ink)
  arw((4.15, 0.9), (4.15, -1.35), arrow: false)
  arw((4.15, -1.35), (-3.55, -1.35), arrow: false)
  arw((-3.55, -1.35), (-3.55, 0.72))
  calabel(-3.25, 0.5, [−], size: 6.8pt)
})

#let fig-6-15() = canvas(length: 0.86cm, {
  draw.rect((-2.85, 0.18), (-0.35, 1.45), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-2.55, 1.26, [基于误差的 ADRC], size: 6.4pt, fill: bblue)
  bbox(-1.6, 0.82, 1.55, 0.55, [$C_"FB"(s)$], size: 8pt)
  bsum(-3.45, 0.82, r: 0.16)
  bbox(2.3, 0.82, 1.5, 0.8, [被控对象], size: 7.8pt)
  arw((-5.0, 0.82), (-3.63, 0.82))
  calabel(-4.75, 1.1, [$r(s)$], size: 7.6pt)
  arw((-3.27, 0.82), (-2.38, 0.82))
  calabel(-2.85, 1.05, [$e(s)$], size: 7.0pt)
  arw((-0.82, 0.82), (1.53, 0.82))
  calabel(0.4, 1.08, [$u(s)$], size: 7.2pt)
  arw((3.07, 0.82), (4.35, 0.82))
  calabel(3.9, 1.08, [$y(s)$], size: 7.6pt)
  calabel(-3.15, 0.55, [−], size: 6.8pt)
  draw.circle((3.75, 0.82), radius: 0.05, fill: ink)
  arw((3.75, 0.82), (3.75, -1.15), arrow: false)
  arw((3.75, -1.15), (-3.45, -1.15), arrow: false)
  arw((-3.45, -1.15), (-3.45, 0.64))
})

#let fig-6-16() = canvas(length: 0.86cm, {
  draw.rect((-2.35, 0.18), (0.2, 1.45), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-2.05, 1.26, [基于误差的 ADRC], size: 6.4pt, fill: bblue)
  bbox(-1.05, 0.82, 1.55, 0.55, [$C_"FB"(s)$], size: 8pt)
  bbox(-4.35, 0.82, 1.35, 0.55, [$F(s)$], size: 8pt)
  bsum(-2.65, 0.82, r: 0.16)
  bbox(2.4, 0.82, 1.45, 0.8, [被控对象], size: 7.8pt)
  arw((-5.55, 0.82), (-5.05, 0.82))
  calabel(-5.3, 1.1, [$r(s)$], size: 7.4pt)
  arw((-3.68, 0.82), (-2.82, 0.82))
  arw((-2.48, 0.82), (-1.84, 0.82))
  calabel(-2.1, 1.05, [$e(s)$], size: 6.8pt)
  arw((-0.27, 0.82), (1.65, 0.82))
  calabel(0.72, 1.08, [$u(s)$], size: 7.0pt)
  arw((3.13, 0.82), (4.35, 0.82))
  calabel(3.9, 1.08, [$y(s)$], size: 7.4pt)
  calabel(-2.35, 0.55, [−], size: 6.8pt)
  calabel(-3.6, 1.45, [前置滤波器], size: 6.2pt, fill: bgray)
  draw.circle((3.75, 0.82), radius: 0.05, fill: ink)
  arw((3.75, 0.82), (3.75, -1.15), arrow: false)
  arw((3.75, -1.15), (-2.65, -1.15), arrow: false)
  arw((-2.65, -1.15), (-2.65, 0.64))
})

// =====================================================================
// 第 8 章
// =====================================================================
#let fig-8-table1() = {
  let h = ([形式], [基于输出], [基于误差], [特点])
  let rows = (
    ([状态空间], [8.1 节], [8.4.1 节], [可识别性：对应连续时间 ADRC 原始结构。控制信号限幅：灵活，内建抗积分饱和。运行时占用：存储变量最少，但系数与运算最多。]),
    ([传递函数], [8.2 节], [8.4.2 节], [可识别性：等价于带反馈控制器与前置滤波器的经典数字控制。控制信号限幅：仅通过钳位积分器。运行时占用：存储变量最多，系数与代数运算减少。]),
    ([双反馈 TF], [8.3 节], [8.4.3 节], [可识别性：用传递函数完全复现状态空间，但结构不常见。控制信号限幅：灵活，内建抗积分饱和。运行时占用：存储变量、系数与代数运算均最少。]),
  )
  table(
    columns: (auto, auto, auto, 1fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 4.5pt, y: 4pt),
    align: (left + top, center + top, center + top, left + top),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    ..h.map(x => text(weight: "bold", x)),
    ..rows.flatten(),
  )
}

#let fig-8-table2() = {
  let cell(m, a, v) = [#m 次乘法\ #a 次加法\ #v 个变量]
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 4.5pt, y: 4pt),
    align: (center + horizon, center + horizon, center + horizon, center + horizon),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    text(weight: "bold", [阶次]), text(weight: "bold", [状态空间]), text(weight: "bold", [传递函数]), text(weight: "bold", [双反馈 TF]),
    text(weight: "bold", [一阶]), cell(11, 10, 2), cell(7, 6, 4), cell(7, 6, 2),
    text(weight: "bold", [二阶]), cell(19, 18, 3), cell(11, 10, 6), cell(10, 9, 3),
    text(weight: "bold", [$N$ 阶]), cell($N^2 + 5 N + 5$, $N^2 + 5 N + 4$, $N + 1$), cell($4 N + 3$, $4 N + 2$, $2 N + 2$), cell($3 N + 4$, $3 N + 3$, $N + 1$),
  )
}

// 图 8.1 离散时间预测观测器
#let fig-8-1() = canvas(length: 0.84cm, {
  bbox(-4.15, 0.85, 1.1, 0.62, [$bold(b)_d$], size: 7.8pt)
  bsum(-2.35, 0.85, r: 0.15)
  bbox(-0.95, 0.85, 1.05, 0.62, [$z^(-1)$], size: 7.6pt)
  bbox(1.25, 0.85, 1.05, 0.62, [$bold(c)_d^T$], size: 7.8pt)
  bsum(2.55, 1.95, r: 0.15)
  bbox(0.9, 1.95, 1.05, 0.62, [$bold(l)_p$], size: 7.8pt)
  bbox(-1.35, -0.65, 1.35, 0.62, [$bold(A)_d$], size: 7.8pt)
  // u 输入
  arw((-5.35, 1.85), (-5.35, 0.85), arrow: false)
  arw((-5.35, 0.85), (-4.7, 0.85))
  calabel(-4.95, 1.55, [$u(k)$], size: 7.2pt)
  arw((-3.6, 0.85), (-2.5, 0.85))
  arw((-2.2, 0.85), (-1.475, 0.85))
  arw((-0.425, 0.85), (0.725, 0.85))
  bdot(0.15, 0.85)
  arw((1.775, 0.85), (2.55, 0.85), arrow: false)
  arw((2.55, 0.85), (2.55, 1.8))
  calabel(2.95, 1.32, [$hat(y)(k)$], size: 6.8pt)
  // y 输入
  arw((2.55, 2.75), (2.55, 2.1))
  calabel(2.95, 2.45, [$y(k)$], size: 7.2pt)
  calabel(2.25, 1.7, [−], size: 7.2pt)
  // l_p 输出到求和节点
  arw((2.4, 1.95), (1.425, 1.95))
  arw((0.375, 1.95), (-2.35, 1.95), arrow: false)
  arw((-2.35, 1.95), (-2.35, 1.0))
  calabel(-2.1, 1.62, [+], size: 6.8pt)
  // 状态估计分支
  arw((0.15, 0.85), (0.15, -0.65), arrow: false)
  bdot(0.15, -0.65)
  arw((0.15, -0.65), (-0.675, -0.65))
  arw((0.15, -0.65), (0.15, -1.6))
  calabel(0.55, -1.38, [$hat(bold(x))_p (k)$], size: 6.8pt)
  // A_d 反馈
  arw((-2.025, -0.65), (-3.25, -0.65), arrow: false)
  arw((-3.25, -0.65), (-3.25, 0.2), arrow: false)
  arw((-3.25, 0.2), (-2.35, 0.2), arrow: false)
  arw((-2.35, 0.2), (-2.35, 0.7))
})

// 图 8.2 离散时间当前观测器（预测 + 校正）
#let fig-8-2() = canvas(length: 0.84cm, {
  bbox(-4.3, 0.8, 1.15, 0.62, [$bold(b)_d$], size: 7.8pt)
  bsum(-2.9, 0.8, r: 0.15)
  bbox(-1.5, 0.8, 1.05, 0.62, [$z^(-1)$], size: 7.6pt)
  bbox(1.1, 0.8, 1.15, 0.62, [$bold(c)_d^T$], size: 7.8pt)
  bsum(2.55, 0.8, r: 0.15)
  bbox(1.4, -0.65, 1.05, 0.62, [$bold(l)_c$], size: 7.8pt)
  bsum(-0.2, -0.65, r: 0.15)
  bbox(-2.25, -0.65, 1.35, 0.62, [$bold(A)_d$], size: 7.8pt)
  // u 输入
  arw((-5.5, 1.75), (-5.5, 0.8), arrow: false)
  arw((-5.5, 0.8), (-4.875, 0.8))
  calabel(-4.95, 1.55, [$u(k)$], size: 7.2pt)
  arw((-3.725, 0.8), (-3.05, 0.8))
  arw((-2.75, 0.8), (-2.025, 0.8))
  arw((-0.975, 0.8), (-0.2, 0.8), arrow: false)
  bdot(-0.2, 0.8)
  arw((0.525, 0.8), (1.975, 0.8))
  // y 与校正
  arw((2.55, 2.0), (2.55, 0.95))
  calabel(2.82, 1.75, [$y(k)$], size: 7.2pt)
  calabel(2.25, 0.55, [−], size: 7.2pt)
  arw((2.55, 0.65), (2.55, -0.65), arrow: false)
  arw((2.55, -0.65), (1.925, -0.65))
  arw((0.875, -0.65), (-0.05, -0.65))
  // 预测状态下传至校正求和
  arw((-0.2, 0.8), (-0.2, -0.5))
  // 输出 xhat 与 A_d 反馈
  arw((-0.35, -0.65), (-0.85, -0.65), arrow: false)
  bdot(-0.85, -0.65)
  arw((-0.85, -0.65), (-1.575, -0.65))
  arw((-0.85, -0.65), (-0.85, -1.6))
  calabel(-0.35, -1.38, [$hat(bold(x))(k)$], size: 6.8pt)
  arw((-2.925, -0.65), (-3.35, -0.65), arrow: false)
  arw((-3.35, -0.65), (-3.35, 0.25), arrow: false)
  arw((-3.35, 0.25), (-2.9, 0.25), arrow: false)
  arw((-2.9, 0.25), (-2.9, 0.65))
})

// 图 8.3 精简形式离散时间当前观测器
#let fig-8-3() = canvas(length: 0.86cm, {
  bbox(-3.9, 0.9, 2.3, 0.62, [$bold(b)_d - bold(l)_c bold(c)_d^T bold(b)_d$], size: 6.4pt)
  bsum(-1.95, 0.9, r: 0.15)
  bbox(-0.45, 0.9, 1.1, 0.62, [$z^(-1)$], size: 7.6pt)
  bsum(1.3, 0.9, r: 0.15)
  bbox(2.5, 0.9, 1.05, 0.62, [$bold(l)_c$], size: 7.8pt)
  bbox(-0.15, -0.55, 2.3, 0.62, [$bold(A)_d - bold(l)_c bold(c)_d^T bold(A)_d$], size: 6.4pt)
  // u 输入
  arw((-5.55, 1.85), (-5.55, 0.9), arrow: false)
  arw((-5.55, 0.9), (-5.05, 0.9))
  calabel(-5.1, 1.58, [$u(k)$], size: 7.2pt)
  arw((-2.75, 0.9), (-2.1, 0.9))
  arw((-1.8, 0.9), (-1.0, 0.9))
  arw((0.1, 0.9), (1.15, 0.9))
  // l_c 与 y 输入
  arw((1.975, 0.9), (1.45, 0.9))
  arw((3.35, 2.0), (3.35, 0.9), arrow: false)
  arw((3.35, 0.9), (3.025, 0.9))
  calabel(3.75, 1.75, [$y(k)$], size: 7.2pt)
  // 输出 xhat 与 A_ESO 反馈
  arw((1.3, 0.75), (1.3, -1.45))
  bdot(1.3, -0.55)
  arw((1.3, -0.55), (1.0, -0.55))
  calabel(1.68, -1.25, [$hat(bold(x))(k)$], size: 6.8pt)
  arw((-1.3, -0.55), (-2.55, -0.55), arrow: false)
  arw((-2.55, -0.55), (-2.55, 0.35), arrow: false)
  arw((-2.55, 0.35), (-1.95, 0.35), arrow: false)
  arw((-1.95, 0.35), (-1.95, 0.75))
})

// 图 8.4 离散时间状态空间形式 ADRC 控制回路
#let fig-8-4() = canvas(length: 0.86cm, {
  draw.rect((-5.5, -1.65), (2.65, 1.72), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-4.6, 1.52, [ADRC], size: 7.4pt, fill: bblue)
  bbox(-4.1, 1.0, 0.8, 0.46, [$k_1$], size: 7.4pt)
  bsum(-2.55, 1.0, r: 0.16)
  bbox(-1.1, 1.0, 0.95, 0.5, [$1\/b_0$], size: 7.8pt)
  bbox(2.75, 1.0, 1.7, 0.88, [被控对象], size: 7.8pt)
  bbox(0.75, -1.05, 3.3, 0.78, [离散 ESO（8.5）], size: 7.4pt)
  // r 与控制器
  arw((-6.1, 1.0), (-4.5, 1.0))
  calabel(-5.8, 0.7, [$r(k)$], size: 7.2pt)
  arw((-3.7, 1.0), (-2.71, 1.0), arrow: false)
  arw((-2.71, 1.0), (-2.55, 1.0), arrow: false)
  arw((-2.39, 1.0), (-1.575, 1.0))
  arw((-0.625, 1.0), (1.9, 1.0))
  calabel(0.45, 1.27, [$u(k)$], size: 7.0pt)
  arw((3.6, 1.0), (4.85, 1.0))
  calabel(4.45, 1.27, [$y(k)$], size: 7.4pt)
  arw((2.75, 2.02), (2.75, 1.44), stroke: 0.7pt + bred)
  calabel(3.12, 1.85, [$f$], size: 6.8pt, fill: bred)
  // ESO 输出到求和节点
  arw((-0.55, -0.66), (-0.55, 0.12), arrow: false)
  arw((-0.55, 0.12), (-2.55, 0.12), arrow: false)
  arw((-2.55, 0.12), (-2.55, 0.84))
  calabel(-2.3, 0.55, [−], size: 7.0pt)
  calabel(-1.6, 0.32, [$−bold(k)^T bold(1) hat(bold(x))(k)$], size: 6.2pt)
  // u(k-1) 延迟输入 ESO
  bdot(0.35, 1.0)
  arw((0.35, 1.0), (0.35, 0.3), arrow: false)
  bbox(0.35, 0.08, 0.55, 0.38, [$z^(-1)$], size: 6.8pt)
  arw((0.35, -0.11), (0.35, -0.66))
  calabel(0.78, -0.35, [$u(k-1)$], size: 6.2pt)
  // y(k) 输入 ESO
  bdot(4.25, 1.0)
  arw((4.25, 1.0), (4.25, -1.05), arrow: false)
  arw((4.25, -1.05), (2.4, -1.05))
  calabel(4.55, -0.75, [$y(k)$], size: 6.8pt)
})

// 图 8.7 传递函数形式
#let fig-8-7() = canvas(length: 0.9cm, {
  draw.rect((-5.35, -1.35), (2.65, 1.45), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-4.85, 1.18, [ADRC], size: 7.4pt, fill: bblue)
  bbox(-3.7, 0.45, 1.7, 0.58, [$C_"PF"(z)$], size: 8.2pt)
  bsum(-1.65, 0.45, r: 0.16)
  bbox(-0.2, 0.45, 1.8, 0.58, [$C_"FB"(z)$], size: 8.2pt)
  bbox(2.85, 0.45, 1.55, 0.85, [被控对象], size: 7.8pt)
  arw((-6.0, 0.45), (-4.55, 0.45))
  calabel(-5.72, 0.74, [$r(k)$], size: 7.4pt)
  arw((-2.85, 0.45), (-1.81, 0.45))
  arw((-1.49, 0.45), (-1.1, 0.45))
  arw((0.7, 0.45), (2.075, 0.45))
  calabel(1.38, 0.73, [$u(k)$], size: 7.2pt)
  arw((3.625, 0.45), (4.8, 0.45))
  calabel(4.35, 0.73, [$y(k)$], size: 7.4pt)
  calabel(-1.4, 0.2, [−], size: 6.8pt)
  bdot(4.05, 0.45)
  arw((4.05, 0.45), (4.05, -1.05), arrow: false)
  arw((4.05, -1.05), (-1.65, -1.05), arrow: false)
  arw((-1.65, -1.05), (-1.65, 0.27))
})

// 图 8.8 双反馈传递函数形式的控制回路
#let fig-8-8() = canvas(length: 0.82cm, {
  draw.rect((-6.0, -1.65), (1.4, 2.72), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-5.5, 2.46, [ADRC], size: 7.4pt, fill: bblue)
  bbox(-5.0, 1.2, 1.05, 0.52, [$k_1\/b_0$], size: 7.4pt)
  bsum(-3.5, 1.2, r: 0.15)
  bbox(-0.25, 1.2, 1.15, 0.55, [限幅器], size: 7.2pt)
  bbox(2.75, 1.2, 1.7, 0.85, [被控对象], size: 7.8pt)
  bbox(-3.5, -1.25, 1.55, 0.56, [$C_("FB" y)(z)$], size: 7.2pt)
  bbox(-1.35, 2.2, 1.55, 0.56, [$C_("FB" u)(z)$], size: 7.2pt)
  // 主通路
  arw((-6.55, 1.2), (-5.525, 1.2))
  calabel(-6.3, 1.48, [$r(k)$], size: 7.2pt)
  arw((-4.475, 1.2), (-3.65, 1.2))
  arw((-3.35, 1.2), (-0.825, 1.2))
  calabel(-2.1, 1.48, [$u(k)$], size: 7.2pt)
  arw((0.325, 1.2), (1.9, 1.2))
  calabel(1.38, 1.48, [$u_"lim"(k)$], size: 7.2pt)
  arw((3.6, 1.2), (4.8, 1.2))
  calabel(4.35, 1.48, [$y(k)$], size: 7.4pt)
  calabel(-3.22, 0.96, [+], size: 6.8pt)
  // C_FBy：y 反馈（负号）
  bdot(4.3, 1.2)
  arw((4.3, 1.2), (4.3, -1.25), arrow: false)
  arw((4.3, -1.25), (-2.725, -1.25))
  arw((-4.275, -1.25), (-4.7, -1.25), arrow: false)
  arw((-4.7, -1.25), (-4.7, 0.5), arrow: false)
  arw((-4.7, 0.5), (-3.5, 0.5), arrow: false)
  arw((-3.5, 0.5), (-3.5, 1.05))
  calabel(-3.25, 0.78, [−], size: 6.8pt)
  // C_FBu：u_lim 反馈（正号）
  bdot(0.95, 1.2)
  arw((0.95, 1.2), (0.95, 2.2), arrow: false)
  arw((0.95, 2.2), (-0.575, 2.2))
  arw((-2.125, 2.2), (-3.5, 2.2), arrow: false)
  arw((-3.5, 2.2), (-3.5, 1.35))
  calabel(-3.22, 1.8, [+], size: 6.8pt)
  calabel(-2.75, 2.44, [$u_"lim"$ 反馈], size: 6.0pt, fill: bgray)
})

// 图 8.10 基于误差的离散时间状态空间形式 ADRC
#let fig-8-10() = canvas(length: 0.88cm, {
  bsum(-5.6, 1.2, r: 0.15)
  bbox(-2.65, 1.2, 1.35, 0.5, [$mat(bold(k)^T, 1)$], size: 7.0pt)
  bbox(-0.55, 1.2, 0.8, 0.5, [$1\/b_0$], size: 7.4pt)
  bbox(1.18, 1.2, 1.05, 0.55, [限幅器], size: 7.2pt)
  bbox(3.32, 1.2, 1.65, 0.85, [被控对象], size: 7.8pt)
  bbox(-1.1, -1.0, 3.9, 0.78, [离散 ESO（8.43）], size: 7.2pt)
  // r 与 e
  arw((-6.75, 1.2), (-5.75, 1.2))
  calabel(-6.45, 1.48, [$r(k)$], size: 7.2pt)
  arw((-5.45, 1.2), (-4.85, 1.2), arrow: false)
  arw((-4.85, 1.2), (-4.85, -1.0), arrow: false)
  arw((-4.85, -1.0), (-3.05, -1.0))
  calabel(-4.3, 1.5, [$e(k)$], size: 6.8pt)
  // 控制器链
  arw((-2.8, -0.61), (-2.8, 0.95))
  calabel(-2.1, 0.35, [$hat(bold(x))(k)$], size: 6.4pt)
  arw((-1.975, 1.2), (-0.95, 1.2))
  arw((-0.15, 1.2), (0.655, 1.2))
  calabel(0.25, 1.5, [$u(k)$], size: 6.5pt)
  arw((1.705, 1.2), (2.495, 1.2))
  calabel(2.1, 1.5, [$u_"lim"$], size: 6.6pt)
  arw((4.145, 1.2), (5.35, 1.2))
  calabel(4.6, 1.48, [$y(k)$], size: 7.2pt)
  arw((3.32, 2.15), (3.32, 1.63), stroke: 0.7pt + bred)
  calabel(3.72, 1.98, [$f$], size: 6.8pt, fill: bred)
  // u_lim(k-1) 经 z^-1 负反馈到 ESO
  bdot(2.15, 1.2)
  arw((2.15, 1.2), (2.15, -1.0), arrow: false)
  arw((2.15, -1.0), (2.0, -1.0))
  bbox(1.7, -1.0, 0.6, 0.42, [$z^(-1)$], size: 6.6pt)
  arw((1.4, -1.0), (0.85, -1.0))
  calabel(1.65, -0.66, [−$u_"lim"$], size: 6.2pt)
  // y 反馈形成 e
  bdot(5.05, 1.2)
  arw((5.05, 1.2), (5.05, 2.55), arrow: false)
  arw((5.05, 2.55), (-5.6, 2.55), arrow: false)
  arw((-5.6, 2.55), (-5.6, 1.35))
  calabel(-5.35, 1.85, [−], size: 6.8pt)
  calabel(-0.5, 2.3, [$y$ 反馈形成 $e = r - y$], size: 6.0pt, fill: bgray)
})

// 图 8.11 基于误差的传递函数形式
#let fig-8-11() = canvas(length: 0.86cm, {
  draw.rect((-2.45, 0.45), (-0.35, 1.64), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-1.65, 1.38, [基于误差的 ADRC], size: 6.0pt, fill: bblue)
  bbox(-1.4, 0.8, 1.4, 0.56, [$C_"FB"(z)$], size: 8.0pt)
  bsum(-3.6, 0.8, r: 0.15)
  bbox(2.55, 0.8, 1.6, 0.85, [被控对象], size: 7.8pt)
  arw((-5.6, 0.8), (-3.76, 0.8))
  calabel(-5.3, 1.08, [$r(k)$], size: 7.2pt)
  arw((-3.44, 0.8), (-2.1, 0.8))
  calabel(-2.8, 1.08, [$e(k)$], size: 6.8pt)
  arw((-0.7, 0.8), (1.75, 0.8))
  calabel(0.55, 1.08, [$u(k)$], size: 7.0pt)
  arw((3.35, 0.8), (4.4, 0.8))
  calabel(4.0, 1.08, [$y(k)$], size: 7.2pt)
  calabel(-3.33, 0.55, [−], size: 6.8pt)
  bdot(3.9, 0.8)
  arw((3.9, 0.8), (3.9, -1.1), arrow: false)
  arw((3.9, -1.1), (-3.6, -1.1), arrow: false)
  arw((-3.6, -1.1), (-3.6, 0.65))
})

// 图 8.12 基于误差的双反馈传递函数形式
#let fig-8-12() = canvas(length: 0.84cm, {
  draw.rect((-4.95, -1.35), (0.65, 2.98), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-4.45, 2.72, [基于误差的 ADRC], size: 6.2pt, fill: bblue)
  bsum(-5.75, 1.2, r: 0.15)
  bbox(-3.9, 1.2, 1.5, 0.56, [$C_("FB" y)(z)$], size: 7.2pt)
  bsum(-1.9, 1.2, r: 0.15)
  bbox(-0.2, 1.2, 1.1, 0.55, [限幅器], size: 7.2pt)
  bbox(2.5, 1.2, 1.7, 0.85, [被控对象], size: 7.8pt)
  bbox(-0.45, 2.35, 1.5, 0.56, [$C_("FB" u)(z)$], size: 7.2pt)
  // r 与 e
  arw((-6.75, 1.2), (-5.9, 1.2))
  calabel(-6.45, 1.48, [$r(k)$], size: 7.2pt)
  arw((-5.6, 1.2), (-4.65, 1.2))
  calabel(-5.0, 1.5, [$e(k)$], size: 6.8pt)
  arw((-3.15, 1.2), (-2.05, 1.2))
  arw((-1.75, 1.2), (-0.75, 1.2))
  calabel(-1.1, 1.48, [$u(k)$], size: 7.0pt)
  arw((0.35, 1.2), (1.65, 1.2))
  calabel(0.7, 1.5, [$u_"lim"$], size: 6.8pt)
  arw((3.35, 1.2), (4.5, 1.2))
  calabel(4.1, 1.48, [$y(k)$], size: 7.2pt)
  calabel(-1.62, 0.96, [+], size: 6.8pt)
  calabel(-5.48, 1.35, [+], size: 6.8pt)
  // C_FBu 上反馈
  bdot(1.0, 1.2)
  arw((1.0, 1.2), (1.0, 2.35), arrow: false)
  arw((1.0, 2.35), (0.3, 2.35))
  arw((-1.2, 2.35), (-1.9, 2.35), arrow: false)
  arw((-1.9, 2.35), (-1.9, 1.35))
  calabel(-1.62, 1.8, [+], size: 6.8pt)
  // y 反馈到误差求和
  bdot(4.0, 1.2)
  arw((4.0, 1.2), (4.0, -1.0), arrow: false)
  arw((4.0, -1.0), (-5.75, -1.0), arrow: false)
  arw((-5.75, -1.0), (-5.75, 1.05))
  calabel(-5.5, 0.96, [−], size: 6.8pt)
  calabel(-1.9, -0.7, [$y$ 反馈形成 $e = r - y$], size: 6.0pt, fill: bgray)
})

// =====================================================================
// 第 9 章
// =====================================================================
#let fig-9-table1() = {
  table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 5pt, y: 4pt),
    align: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    text(weight: "bold", [指标]),
    text(weight: "bold", [$k_"ESO" = 5$]),
    text(weight: "bold", [$k_"ESO" = 5$, HGO]),
    text(weight: "bold", [$k_"ESO" = 10$]),
    text(weight: "bold", [$k_"ESO" = 10$, HGO]),
    [MAD], [0.03840], [0.02761], [0.15555], [0.11585],
    [RMS], [0.04815], [0.03462], [0.19501], [0.14534],
  )
}

// 图 9.1 带控制信号限幅的离散时间状态空间形式 ADRC
#let fig-9-1() = canvas(length: 0.86cm, {
  draw.rect((-5.5, -1.7), (2.12, 1.75), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-5.1, 1.5, [ADRC], size: 7.4pt, fill: bblue)
  bbox(-4.1, 1.0, 0.8, 0.46, [$k_1$], size: 7.4pt)
  bsum(-2.55, 1.0, r: 0.16)
  bbox(-1.35, 1.0, 0.95, 0.5, [$1\/b_0$], size: 7.8pt)
  bbox(0.55, 1.0, 1.1, 0.55, [限幅器], size: 7.2pt)
  bbox(3.1, 1.0, 1.7, 0.85, [被控对象], size: 7.8pt)
  bbox(0.5, -1.05, 2.95, 0.78, [ESO], size: 7.8pt)
  // 主通路
  arw((-6.1, 1.0), (-4.5, 1.0))
  calabel(-5.8, 0.7, [$r(k)$], size: 7.2pt)
  arw((-3.7, 1.0), (-2.71, 1.0))
  arw((-2.39, 1.0), (-1.825, 1.0))
  arw((-0.875, 1.0), (0.0, 1.0))
  calabel(-0.4, 1.28, [$u(k)$], size: 7.0pt)
  arw((1.1, 1.0), (2.25, 1.0))
  calabel(1.82, 1.28, [$u_"lim"(k)$], size: 7.0pt)
  arw((3.95, 1.0), (5.1, 1.0))
  calabel(4.65, 1.28, [$y(k)$], size: 7.4pt)
  arw((3.1, 2.02), (3.1, 1.44), stroke: 0.7pt + bred)
  calabel(3.47, 1.85, [$f$], size: 6.8pt, fill: bred)
  // ESO 输出到求和节点
  arw((-0.55, -0.66), (-0.55, 0.12), arrow: false)
  arw((-0.55, 0.12), (-2.55, 0.12), arrow: false)
  arw((-2.55, 0.12), (-2.55, 0.84))
  calabel(-2.3, 0.55, [−], size: 7.0pt)
  calabel(-1.65, 0.34, [$−bold(k)^T bold(1) hat(bold(x))(k)$], size: 6.2pt)
  // 受限控制信号 u_lim(k-1) 经 z^-1 反馈到 ESO
  bdot(1.55, 1.0)
  arw((1.55, 1.0), (1.55, 0.34), arrow: false)
  bbox(1.55, 0.15, 0.55, 0.38, [$z^(-1)$], size: 6.8pt)
  arw((1.55, -0.04), (1.55, -0.66))
  calabel(0.72, 0.42, [$u_"lim"(k-1)$], size: 6.0pt)
  // y(k) 反馈到 ESO
  bdot(4.25, 1.0)
  arw((4.25, 1.0), (4.25, -1.05), arrow: false)
  arw((4.25, -1.05), (1.975, -1.05))
  calabel(4.55, -0.7, [$y(k)$], size: 6.8pt)
})

// 图 9.9 带纯滞后对象的离散时间 ADRC 控制回路
#let fig-9-9() = canvas(length: 0.86cm, {
  draw.rect((-4.9, -1.55), (2.35, 1.72), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-4.0, 1.47, [ADRC＋延迟], size: 7.0pt, fill: bblue)
  bbox(-4.05, 1.0, 0.8, 0.46, [$k_1$], size: 7.4pt)
  bsum(-2.65, 1.0, r: 0.16)
  bbox(-1.45, 1.0, 0.95, 0.5, [$1\/b_0$], size: 7.8pt)
  bbox(-0.55, -0.95, 3.0, 0.78, [ESO（9.6）], size: 7.4pt)
  bbox(3.55, 1.0, 1.8, 0.88, [带纯滞后对象], size: 7.4pt)
  // 主通路
  arw((-5.5, 1.0), (-4.45, 1.0))
  calabel(-5.2, 0.7, [$r(k)$], size: 7.2pt)
  arw((-3.65, 1.0), (-2.81, 1.0))
  arw((-2.49, 1.0), (-1.925, 1.0))
  arw((-0.975, 1.0), (2.65, 1.0))
  calabel(0.35, 1.28, [$u(k)$], size: 7.0pt)
  arw((4.45, 1.0), (5.45, 1.0))
  calabel(5.1, 1.28, [$y(k)$], size: 7.4pt)
  arw((3.55, 2.03), (3.55, 1.44), stroke: 0.7pt + bred)
  calabel(3.93, 1.87, [$f$], size: 6.8pt, fill: bred)
  // ESO 输出到求和节点
  arw((-0.55, -0.56), (-0.55, 0.12), arrow: false)
  arw((-0.55, 0.12), (-2.65, 0.12), arrow: false)
  arw((-2.65, 0.12), (-2.65, 0.84))
  calabel(-2.4, 0.55, [−], size: 7.0pt)
  calabel(-1.75, 0.34, [$−bold(k)^T bold(1) hat(bold(x))(k)$], size: 6.2pt)
  // u 分支经 z^-n_d 延迟后输入 ESO
  bdot(0.95, 1.0)
  arw((0.95, 1.0), (0.95, 0.37), arrow: false)
  bbox(0.95, 0.15, 0.9, 0.44, [$z^(-n_d)$], size: 7.0pt)
  arw((0.95, -0.07), (0.95, -0.56))
  calabel(0.2, -0.32, [$u(k-1-n_d)$], size: 6.0pt)
  // y(k) 反馈到 ESO
  bdot(4.7, 1.0)
  arw((4.7, 1.0), (4.7, -0.95), arrow: false)
  arw((4.7, -0.95), (0.95, -0.95))
  calabel(5.02, -0.55, [$y(k)$], size: 6.8pt)
})

// =====================================================================
// 第 11 章
// =====================================================================
#let fig-11-table1() = {
  let rows = (
    ([加热器 1], [控制输入], [$u$]),
    ([温度传感器 1], [被控变量], [$y$]),
    ([温度传感器 1（模型）], [被控变量], [$y_m$]),
    ([加热器 2], [扰动输入], [$u_d$]),
    ([温度传感器 2], [扰动输出], [$y_d$]),
  )
  table(
    columns: (auto, auto, auto),
    stroke: 0.45pt + luma(185),
    inset: (x: 6pt, y: 4pt),
    align: (left + horizon, center + horizon, center + horizon),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    [*元件*], [*指定作用*], [*符号*],
    ..rows.flatten(),
  )
}

#let fig-11-table2() = {
  let rows = (
    ([电容 $C_1$], [330 μF], [ESR $r_(C 1)$], [150 mΩ]),
    ([电容 $C_2$], [66 μF], [ESR $r_(C 2)$], [2 mΩ]),
    ([电感 $L$], [4.8 μH], [ESR $r_L + r_"CS"$（电流检测）], [40 mΩ]),
    ([负载电阻 $R_"Load"$（基本负载）], [7.5 Ω], [负载电阻 $R_"Load"$（满载）], [1.6 Ω]),
  )
  table(
    columns: (auto, auto, auto, auto),
    stroke: 0.45pt + luma(185),
    inset: (x: 5pt, y: 4pt),
    align: (left + horizon, center + horizon, left + horizon, center + horizon),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    [*描述与符号*], [*数值*], [*描述与符号*], [*数值*],
    ..rows.flatten(),
  )
}

// 图 11.3 TCLab 用离散时间 ADRC（状态空间实现，带限幅与观测器延迟同步）
#let fig-11-3() = canvas(length: 0.84cm, {
  draw.rect((-5.5, -1.7), (2.15, 1.75), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-4.5, 1.5, [ADRC＋延迟], size: 7.0pt, fill: bblue)
  bbox(-4.1, 1.0, 0.8, 0.46, [$k_1$], size: 7.4pt)
  bsum(-2.55, 1.0, r: 0.16)
  bbox(-1.35, 1.0, 0.95, 0.5, [$1\/b_0$], size: 7.8pt)
  bbox(0.55, 1.0, 1.1, 0.55, [限幅器], size: 7.2pt)
  bbox(3.25, 1.0, 1.7, 0.85, [对象], size: 7.8pt)
  bbox(0.45, -1.05, 2.9, 0.78, [ESO], size: 7.8pt)
  bbox(3.25, 2.15, 1.7, 0.55, [扰动发生器], size: 7.2pt)
  // 主通路
  arw((-6.1, 1.0), (-4.5, 1.0))
  calabel(-5.8, 0.7, [$r(k)$], size: 7.2pt)
  arw((-3.7, 1.0), (-2.71, 1.0))
  arw((-2.39, 1.0), (-1.825, 1.0))
  arw((-0.875, 1.0), (0.0, 1.0))
  arw((1.1, 1.0), (2.4, 1.0))
  calabel(1.95, 1.28, [$u(k)$], size: 7.0pt)
  arw((4.1, 1.0), (5.15, 1.0))
  calabel(4.7, 1.28, [$y(k)$], size: 7.4pt)
  // 扰动发生器输入对象
  arw((3.25, 1.875), (3.25, 1.425), stroke: 0.7pt + bred)
  calabel(3.62, 1.66, [$d$], size: 6.8pt, fill: bred)
  // ESO 输出反馈
  arw((-0.55, -0.66), (-0.55, 0.12), arrow: false)
  arw((-0.55, 0.12), (-2.55, 0.12), arrow: false)
  arw((-2.55, 0.12), (-2.55, 0.84))
  calabel(-2.3, 0.55, [−], size: 7.0pt)
  calabel(-1.65, 0.34, [$−bold(k)^T bold(1) hat(bold(x))(k)$], size: 6.2pt)
  // 受限输出经 z^-n_d 延迟到 ESO
  bdot(1.55, 1.0)
  arw((1.55, 1.0), (1.55, 0.36), arrow: false)
  bbox(1.55, 0.14, 0.78, 0.42, [$z^(-n_d)$], size: 7.0pt)
  arw((1.55, -0.07), (1.55, -0.66))
  calabel(0.55, 0.45, [$u(k-1-n_d)$], size: 6.0pt)
  // y(k) 反馈到 ESO
  bdot(4.35, 1.0)
  arw((4.35, 1.0), (4.35, -1.05), arrow: false)
  arw((4.35, -1.05), (1.9, -1.05))
  calabel(4.65, -0.7, [$y(k)$], size: 6.8pt)
})

// 图 11.9 DC-DC 变换器用离散时间 ADRC（双反馈传递函数形式，带限幅）
#let fig-11-9() = canvas(length: 0.84cm, {
  draw.rect((-4.95, -1.6), (-0.05, 2.68), stroke: (paint: bblue, thickness: 0.75pt, dash: "dashed"), radius: 0.07, fill: none)
  calabel(-4.5, 2.44, [ADRC], size: 7.2pt, fill: bblue)
  bbox(-4.5, 1.2, 1.0, 0.5, [$k_1\/b_0$], size: 7.4pt)
  bsum(-3.2, 1.2, r: 0.15)
  bbox(0.5, 1.2, 1.0, 0.55, [限幅器], size: 7.2pt)
  bbox(3.0, 1.2, 1.7, 0.85, [变换器], size: 7.8pt)
  bbox(-3.0, -1.2, 1.5, 0.56, [$C_("FB" y)(z)$], size: 7.2pt)
  bbox(-0.75, 2.2, 1.5, 0.56, [$C_("FB" u)(z)$], size: 7.2pt)
  // 主通路
  arw((-6.2, 1.2), (-5.0, 1.2))
  calabel(-5.9, 1.48, [$r(k)$], size: 7.2pt)
  arw((-4.0, 1.2), (-3.35, 1.2))
  arw((-3.05, 1.2), (-0.0, 1.2))
  arw((1.0, 1.2), (2.15, 1.2))
  calabel(1.72, 1.5, [$u(k)$], size: 7.0pt)
  arw((3.85, 1.2), (5.0, 1.2))
  calabel(4.55, 1.48, [$y(k)$], size: 7.4pt)
  calabel(-2.92, 0.96, [+], size: 6.8pt)
  // C_FBy：y 反馈（负号）
  bdot(4.35, 1.2)
  arw((4.35, 1.2), (4.35, -1.2), arrow: false)
  arw((4.35, -1.2), (-2.25, -1.2))
  arw((-3.75, -1.2), (-4.25, -1.2), arrow: false)
  arw((-4.25, -1.2), (-4.25, 0.5), arrow: false)
  arw((-4.25, 0.5), (-3.2, 0.5), arrow: false)
  arw((-3.2, 0.5), (-3.2, 1.05))
  calabel(-2.95, 0.78, [−], size: 6.8pt)
  // C_FBu：限幅后输出反馈（正号）
  bdot(1.4, 1.2)
  arw((1.4, 1.2), (1.4, 2.2), arrow: false)
  arw((1.4, 2.2), (0.0, 2.2))
  arw((-1.5, 2.2), (-3.2, 2.2), arrow: false)
  arw((-3.2, 2.2), (-3.2, 1.35))
  calabel(-2.92, 1.8, [+], size: 6.8pt)
})

// =====================================================================
// 第 12 章
// =====================================================================
#let fig-12-table1() = {
  let rows = (
    ([连续时间状态空间形式], [3.1.5 节], [附录 A.1]),
    ([连续时间传递函数形式], [4.2 节], [附录 A.3（另见 A.2）]),
    ([连续时间基于误差状态空间形式], [6.4.1 节], [附录 A.4.1]),
    ([连续时间基于误差传递函数形式], [6.4.2 节], [附录 A.4.2]),
    ([离散时间状态空间形式], [8.1 节], [附录 A.5]),
    ([离散时间传递函数形式], [8.2 节], [附录 A.6]),
    ([离散时间双反馈传递函数形式], [8.3 节], [附录 A.7]),
    ([离散时间基于误差 ADRC（所有形式）], [8.4 节], [附录 A.8]),
  )
  table(
    columns: (1fr, auto, auto),
    stroke: 0.45pt + luma(185),
    inset: (x: 5pt, y: 4pt),
    align: (left + horizon, center + horizon, center + horizon),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    [*线性 ADRC 变体*], [*对应章节*], [*附录细节*],
    ..rows.flatten(),
  )
}

// 图 12.1 本书讨论的 ADRC 变体总览
#let fig-12-1() = canvas(length: 0.86cm, {
  let bx(x, y, w, h, body, size: 7.0pt) = {
    draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: white, stroke: 0.65pt + ink, radius: 0.05)
    draw.content((x, y), text(size: size, fill: ink, body), anchor: "center")
  }
  calabel(0, 2.72, [ADRC 变体总览], size: 8.2pt)
  bx(-2.2, 2.15, 3.8, 0.46, [连续时间], size: 7.8pt)
  bx(2.2, 2.15, 3.8, 0.46, [离散时间], size: 7.8pt)
  bx(-2.2, 1.05, 3.8, 0.82, [连续时间状态空间形式 #linebreak() 附录 A.1])
  bx(2.2, 1.05, 3.8, 0.82, [离散时间状态空间形式 #linebreak() 附录 A.5])
  bx(-2.2, -0.25, 3.8, 1.02, [连续时间传递函数形式 #linebreak() 输出：A.2、A.3 #linebreak() 误差：A.4.2])
  bx(2.2, -0.25, 3.8, 1.02, [离散时间传递函数形式 #linebreak() 输出：A.6、A.7 #linebreak() 误差：A.8.2、A.8.3])
  bx(-2.2, -1.55, 3.8, 0.82, [连续时间基于误差 #linebreak() 状态空间形式：A.4.1])
  bx(2.2, -1.55, 3.8, 0.82, [离散时间基于误差 #linebreak() 状态空间形式：A.8.1])
  arw((-2.2, 1.92), (-2.2, 1.47))
  arw((2.2, 1.92), (2.2, 1.47))
  arw((-2.2, 0.64), (-2.2, 0.27))
  arw((2.2, 0.64), (2.2, 0.27))
  arw((-2.2, -0.77), (-2.2, -1.13))
  arw((2.2, -0.77), (2.2, -1.13))
  calabel(0, -2.18, [状态空间 / 传递函数 / 基于输出或误差], size: 5.8pt, fill: bgray)
})
