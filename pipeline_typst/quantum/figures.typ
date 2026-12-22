// ============================================================
//  《量子计算讲义》插图：用 CeTZ 0.5.3 重绘全部电路与示意图
//  所有坐标单位为 cm；中文注释说明结构。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

// ---------- 通用绘图小工具 ----------
// 画导线
#let wire(y, x0, x1, thickness: 0.65pt) = line((x0, y), (x1, y), stroke: (paint: luma(20), thickness: thickness))

// 量子门方框（白色填充以遮住其后的导线）
#let gate-box(x, y, w, h, label, size: 8pt) = {
  rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: white, stroke: (paint: luma(20), thickness: 0.7pt))
  content((x, y), text(size: size, label), anchor: "center")
}

// 控点（实心圆点）
#let cdot(x, y, r: 0.085) = circle((x, y), radius: r, fill: luma(15), stroke: none)

// 受控非目标（圆圈加十字）
#let target-plus(x, y, r: 0.19) = {
  circle((x, y), radius: r, fill: white, stroke: (paint: luma(20), thickness: 0.7pt))
  line((x - r, y), (x + r, y), stroke: (paint: luma(20), thickness: 0.65pt))
  line((x, y - r), (x, y + r), stroke: (paint: luma(20), thickness: 0.65pt))
}

// 测量方框（小仪表）
#let measure-box(x, y, w: 0.62, h: 0.42, label: "测量", size: 5.6pt) = {
  rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: white, stroke: (paint: luma(20), thickness: 0.65pt), radius: 0.03)
  content((x, y), text(size: size, label), anchor: "center")
}

// 交换门记号（交叉线两端 ×）
#let swap-mark(x, y0, y1) = {
  // 竖线连接上下两条导线，端点为 ×
  line((x, y0 + 0.12), (x, y1 - 0.12), stroke: (paint: luma(20), thickness: 0.65pt))
  for yy in (y0, y1) {
    line((x - 0.11, yy - 0.11), (x + 0.11, yy + 0.11), stroke: (paint: luma(20), thickness: 0.75pt))
    line((x - 0.11, yy + 0.11), (x + 0.11, yy - 0.11), stroke: (paint: luma(20), thickness: 0.75pt))
  }
}

// ---------- 图 2.1：制备 EPR 对的最简电路 ----------
#let fig-epr() = canvas(length: 1cm, {
  wire(1.55, -0.55, 5.25)
  wire(0.85, -0.55, 5.25)
  content((-0.85, 1.55), [$|0⟩$], anchor: "east")
  content((-0.85, 0.85), [$|0⟩$], anchor: "east")
  gate-box(0.75, 1.55, 0.62, 0.56, [$H$], size: 9pt)
  // CNOT：上为控制位，下为目标位
  cdot(2.45, 1.55)
  line((2.45, 1.55), (2.45, 0.85), stroke: (paint: luma(20), thickness: 0.65pt))
  target-plus(2.45, 0.85)
  gate-box(3.85, 0.85, 0.56, 0.56, [$Z$], size: 9pt)
})

// ---------- 图 2.2：Deutsch-Jozsa 算法（n = 3） ----------
#let fig-deutsch-jozsa() = canvas(length: 1cm, {
  let ys = (2.55, 1.75, 0.95)
  for y in ys { wire(y, -0.45, 7.95) }
  // 输入 |0>
  for y in ys { content((-0.8, y), [$|0⟩$], anchor: "east") }
  // 第一层 Hadamard
  for y in ys { gate-box(0.55, y, 0.58, 0.52, [$H$], size: 8.5pt) }
  // 神谕 O_{x,±} 跨三条导线
  rect((1.55, 0.42), (3.45, 3.08), fill: white, stroke: (paint: luma(20), thickness: 0.7pt))
  content((2.5, 1.75), [$O_(x, plus.minus)$], anchor: "center")
  // 第二层 Hadamard
  for y in ys { gate-box(4.25, y, 0.58, 0.52, [$H$], size: 8.5pt) }
  // 仅中间一条导线测量
  measure-box(5.35, 1.75)
})

// ---------- 图 4.1：3 比特量子傅里叶变换电路 ----------
#let fig-qft3() = canvas(length: 1cm, {
  let ys = (2.75, 1.95, 1.15)
  for y in ys { wire(y, -0.45, 7.6) }
  content((-0.8, 2.75), [$|k_1⟩$], anchor: "east")
  content((-0.8, 1.95), [$|k_2⟩$], anchor: "east")
  content((-0.8, 1.15), [$|k_3⟩$], anchor: "east")
  // H 门位置：依次在自上而下三条线上
  gate-box(0.55, 2.75, 0.58, 0.52, [$H$], size: 8.5pt)
  gate-box(2.35, 1.95, 0.58, 0.52, [$H$], size: 8.5pt)
  gate-box(4.25, 1.15, 0.58, 0.52, [$H$], size: 8.5pt)
  // 受控 R2（控制位在第 2 条线，作用于第 1 条线）
  gate-box(1.55, 2.75, 0.58, 0.52, [$R_2$], size: 8pt)
  cdot(1.55, 1.95)
  line((1.55, 2.49), (1.55, 1.95), stroke: (paint: luma(20), thickness: 0.65pt))
  // 受控 R3（控制位在第 3 条线，作用于第 1 条线）
  gate-box(3.15, 2.75, 0.58, 0.52, [$R_3$], size: 8pt)
  cdot(3.15, 1.15)
  line((3.15, 2.49), (3.15, 1.15), stroke: (paint: luma(20), thickness: 0.65pt))
  // 受控 R2（控制位在第 3 条线，作用于第 2 条线）
  gate-box(4.25, 1.95, 0.58, 0.52, [$R_2$], size: 8pt)
  cdot(4.25, 1.15)
  line((4.25, 1.69), (4.25, 1.15), stroke: (paint: luma(20), thickness: 0.65pt))
  // 末尾交换第 1、3 条导线上的比特
  swap-mark(6.35, 1.15, 2.75)
})

// ---------- 图 4.2：相位估计电路 ----------
#let fig-phase-estimation() = canvas(length: 1cm, {
  let ys = (3.15, 2.35, 1.55)
  // 顶部 n 个相位寄存器量子比特（示意为 3 条线）
  for y in ys { wire(y, -0.55, 6.7) }
  wire(0.45, -0.55, 6.7)
  content((-0.95, 3.15), [$|0⟩$], anchor: "east")
  content((-0.95, 2.35), [$|0⟩$], anchor: "east")
  content((-0.95, 1.55), [$|0⟩$], anchor: "east")
  content((-0.95, 0.45), [$|psi⟩$], anchor: "east")
  // 顶部 H 门
  for y in ys { gate-box(0.45, y, 0.55, 0.5, [$H$], size: 8.5pt) }
  // 受控 U^{2^{n-1}}, ..., U
  let xs = (1.75, 2.55, 3.35)
  let labs = ([$U^(2^(n-1))$], [$U^(2^(n-2))$], [$U$])
  for i in range(3) {
    gate-box(xs.at(i), ys.at(i), 0.62, 0.74, labs.at(i), size: 6.8pt)
    cdot(xs.at(i), 0.45)
    line((xs.at(i), ys.at(i)), (xs.at(i), 0.45), stroke: (paint: luma(20), thickness: 0.65pt))
  }
  // 对顶部寄存器做 F_N^{-1}
  rect((4.25, 1.25), (5.2, 3.45), fill: white, stroke: (paint: luma(20), thickness: 0.7pt))
  content((4.725, 2.35), [$F_N^(-1)$], anchor: "center")
  // 顶部逐个测量
  for y in ys { measure-box(5.95, y, w: 0.66, h: 0.42, size: 5.4pt) }
  // 右侧输出标注
  content((6.85, 3.15), [$tilde(phi)_1$], anchor: "west")
  content((6.85, 2.35), [$tilde(phi)_2$], anchor: "west")
  content((6.85, 1.55), [$tilde(phi)_n$], anchor: "west")
})

// ---------- 图 5.1：Shor 周期寻找算法 ----------
#let fig-shor() = canvas(length: 1cm, {
  // 上寄存器（用两条线和省略号表示）
  let yt = (2.85, 2.35)
  let yb = (0.85, 0.35)
  for y in yt { wire(y, -0.45, 6.4) }
  for y in yb { wire(y, -0.45, 6.4) }
  content((-0.8, 2.85), [$|0⟩$], anchor: "east")
  content((-0.8, 2.35), [$|0⟩$], anchor: "east")
  content((-0.8, 0.85), [$|0⟩$], anchor: "east")
  content((-0.8, 0.35), [$|0⟩$], anchor: "east")
  // 上寄存器第一个 Fq
  rect((0.45, 2.12), (1.2, 3.08), fill: white, stroke: (paint: luma(20), thickness: 0.7pt))
  content((0.825, 2.6), [$F_q$], anchor: "center")
  // O_f 跨全部寄存器
  rect((1.75, 0.12), (2.7, 3.08), fill: white, stroke: (paint: luma(20), thickness: 0.7pt))
  content((2.225, 1.6), [$O_f$], anchor: "center")
  // 上寄存器第二个 Fq
  rect((3.25, 2.12), (4.0, 3.08), fill: white, stroke: (paint: luma(20), thickness: 0.7pt))
  content((3.625, 2.6), [$F_q$], anchor: "center")
  // 测量
  measure-box(4.85, 2.6, w: 0.7, h: 0.44)
  measure-box(4.45, 0.6, w: 0.7, h: 0.44)
})

// ---------- 图 7.1：Grover 算法（k 次迭代） ----------
#let fig-grover() = canvas(length: 1cm, {
  let ys = (2.7, 2.0, 1.3)
  for y in ys { wire(y, -0.35, 5.45) }
  // 左侧 n 个量子比特的大括号（简化为竖线加折角）
  line((0.0, 1.05), (-0.18, 1.05), (-0.18, 2.95), (0.0, 2.95), stroke: (paint: luma(20), thickness: 0.65pt))
  content((-0.48, 2.0), [$n$], anchor: "east")
  for y in ys { content((-0.25, y), [$|0⟩$], anchor: "east") }
  for y in ys { gate-box(0.45, y, 0.52, 0.46, [$H$], size: 8pt) }
  // Grover 迭代 G 方框
  let xs = (1.7, 2.55, 4.2)
  for x in xs {
    rect((x - 0.28, 1.05), (x + 0.28, 2.95), fill: white, stroke: (paint: luma(20), thickness: 0.7pt))
    content((x, 2.0), [$cal(G)$], anchor: "center")
  }
  content((3.35, 2.0), [$dots.h.c$], anchor: "center")
  // 下方 k 次迭代标注
  line((1.45, 0.85), (1.45, 0.68), (4.45, 0.68), (4.45, 0.85), stroke: (paint: luma(20), thickness: 0.65pt))
  content((2.95, 0.45), [$k$], anchor: "center")
  // 右侧大括号与测量
  line((5.25, 1.05), (5.43, 1.05), (5.43, 2.95), (5.25, 2.95), stroke: (paint: luma(20), thickness: 0.65pt))
  measure-box(6.0, 2.0, w: 0.72, h: 0.46)
})

// ---------- 图 7.2：Grover 第一次迭代的几何图像（三幅圆图） ----------
#let _grover-circle(cx, cy) = {
  circle((cx, cy), radius: 1.05, stroke: (paint: luma(25), thickness: 0.65pt), fill: none)
  // 水平轴 |B⟩ 与竖直轴 |G⟩
  line((cx, cy), (cx + 1.02, cy), stroke: (paint: luma(25), thickness: 0.65pt))
  line((cx, cy), (cx, cy + 1.02), stroke: (paint: luma(25), thickness: 0.65pt))
  content((cx - 0.06, cy + 1.28), [$|G⟩$], anchor: "center")
  content((cx + 1.26, cy - 0.02), [$|B⟩$], anchor: "west")
}
#let fig-grover-iterate() = canvas(length: 1cm, {
  let ys = 1.35
  // 三幅图并排
  _grover-circle(0, ys)
  _grover-circle(3.25, ys)
  _grover-circle(6.5, ys)
  // 第一幅：|U⟩ 与 |B⟩ 成 theta 角
  line((0, ys), (0.95, ys + 0.35), stroke: (paint: luma(20), thickness: 0.8pt), mark: (end: ">"))
  arc((0, ys), start: 0deg, stop: 20deg, radius: 0.55, stroke: (thickness: 0.5pt))
  content((0.77, ys + 0.13), [$theta$], anchor: "start")
  content((1.08, ys + 0.38), [$|U⟩$], anchor: "west")
  // 第二幅：先反射到 B 下方的 O_{x,±}|U⟩
  line((3.25, ys), (4.20, ys + 0.35), stroke: (paint: luma(20), thickness: 0.8pt))
  line((3.25, ys), (4.20, ys - 0.35), stroke: (paint: luma(20), thickness: 0.8pt), mark: (end: ">"))
  arc((3.25, ys), start: -20deg, stop: 20deg, radius: 0.58, stroke: (thickness: 0.5pt))
  content((4.38, ys + 0.42), [$|U⟩$], anchor: "west")
  content((3.25, ys - 1.24), [$O_(x, plus.minus)|U⟩$], anchor: "north")
  // 第三幅：再反射得到 G|U⟩，角度为 3theta
  line((6.5, ys), (7.35, ys + 0.25), stroke: (paint: luma(20), thickness: 0.8pt))
  line((6.5, ys), (7.17, ys + 0.87), stroke: (paint: luma(20), thickness: 0.8pt), mark: (end: ">"))
  arc((6.5, ys), start: 15deg, stop: 52deg, radius: 0.6, stroke: (thickness: 0.5pt))
  content((7.62, ys + 0.92), [$cal(G)|U⟩$], anchor: "west")
  content((6.72, ys + 0.25), [$|U⟩$], anchor: "east")
  content((6.75, ys + 0.42), [$theta$], anchor: "start")
})

// ---------- 图 10.1：1/x 的低次多项式逼近 ----------
#let fig-polyapprox() = canvas(length: 1cm, {
  let X = 2.5
  let Y = 1.75
  // 坐标轴
  line((-X, 0), (X + 0.25, 0), mark: (end: ">"), stroke: (thickness: 0.65pt))
  line((0, -Y), (0, Y + 0.25), mark: (end: ">"), stroke: (thickness: 0.65pt))
  // 中央阴影带 [-1/κ, 1/κ]：以两根细竖线和浅灰填充示意
  rect((-0.55, -Y), (0.55, Y), fill: luma(235), stroke: none)
  line((-0.55, -Y), (-0.55, Y), stroke: (thickness: 0.4pt, dash: "dotted"))
  line((0.55, -Y), (0.55, Y), stroke: (thickness: 0.4pt, dash: "dotted"))
  // 虚线：y = 1/x 在两侧的两支
  let pts_r = ()
  let pts_l = ()
  for i in range(1, 40) {
    let t = 0.55 + i * (1.75 / 40)
    pts_r.push((t, calc.min(Y, 1 / t)))
    pts_l.push((-t, -calc.min(Y, 1 / t)))
  }
  line(..pts_r, stroke: (thickness: 0.55pt, dash: "dashed"), fill: none)
  line(..pts_l, stroke: (thickness: 0.55pt, dash: "dashed"), fill: none)
  // 实线：多项式逼近（S 形，在 [-1,-1/κ] 与 [1/κ,1] 逼近 1/x，带内平滑过零）
  let approx(x) = {
    if x > 1.6 { 0.62 }
    else if x < -1.6 { -0.62 }
    else { 0.62 * x / (x * x + 0.12) * (1 + 0.0 * x) }
  }
  let pa = ()
  let pb = ()
  for i in range(0, 41) {
    let t = -1.75 + i * (3.5 / 40)
    let v = calc.min(Y, calc.max(-Y, approx(t)))
    pa.push((t, v))
    pb.push((-t, -v))
  }
  line(..pa, stroke: (thickness: 0.8pt), fill: none)
  line(..pb, stroke: (thickness: 0.8pt), fill: none)
  // 轴标签
  content((-1.95, -0.28), anchor: "center", text(size: 6pt, {[$-1$]}))
  content((-1.48, -0.28), anchor: "center", text(size: 6pt, {[$-1\/kappa$]}))
  content((0, -0.28), anchor: "center", text(size: 6pt, {[$0$]}))
  content((1.48, -0.28), anchor: "center", text(size: 6pt, {[$1\/kappa$]}))
  content((1.95, -0.28), anchor: "center", text(size: 6pt, {[$1$]}))
  content((-0.24, -1.68), anchor: "east", text(size: 6pt, {[$-kappa$]}))
  content((-0.24, -0.62), anchor: "east", text(size: 6pt, {[$-1$]}))
  content((-0.24, 0.62), anchor: "east", text(size: 6pt, {[$1$]}))
  content((-0.24, 1.68), anchor: "east", text(size: 6pt, {[$kappa$]}))
})

// ---------- 图 16.1：Alice 与 Bob 求解通信复杂度问题 ----------
#let fig-comm-complexity() = canvas(length: 1cm, {
  let ry = 1.55
  let rx = 1.35
  circle((-rx, ry), radius: 0.52, fill: white, stroke: (thickness: 0.7pt))
  circle((rx, ry), radius: 0.52, fill: white, stroke: (thickness: 0.7pt))
  content((-rx, ry), anchor: "center", text(size: 8pt, {[Alice]}))
  content((rx, ry), anchor: "center", text(size: 8pt, {[Bob]}))
  // 输入与输出箭头
  content((-rx, ry + 1.05), anchor: "center", text(size: 7pt, {[$x in {0,1}^n$]}))
  content((rx, ry + 1.05), anchor: "center", text(size: 7pt, {[$y in {0,1}^n$]}))
  line((-rx, ry + 0.88), (-rx, ry + 0.55), mark: (end: ">"))
  line((rx, ry + 0.88), (rx, ry + 0.55), mark: (end: ">"))
  line((-rx, ry - 0.55), (-rx, ry - 0.95), mark: (end: ">"))
  line((rx, ry - 0.55), (rx, ry - 0.95), mark: (end: ">"))
  content((-rx, ry - 1.22), anchor: "center", text(size: 8pt, {[$a$]}))
  content((rx, ry - 1.22), anchor: "center", text(size: 8pt, {[$f(x,y)$]}))
  // 双方之间的通信箭头
  line((-rx + 0.62, ry + 0.22), (rx - 0.62, ry + 0.22), mark: (end: ">"), stroke: (thickness: 0.65pt))
  line((rx - 0.62, ry), (-rx + 0.62, ry), mark: (end: ">"), stroke: (thickness: 0.65pt))
  line((-rx + 0.62, ry - 0.22), (rx - 0.62, ry - 0.22), mark: (end: ">"), stroke: (thickness: 0.65pt))
  content((0, ry - 0.62), anchor: "center", text(size: 6.5pt, {[通信]}))
})

// ---------- 图 16.2：量子指纹协议 ----------
#let fig-fingerprint() = canvas(length: 1cm, {
  // 两个参与者框
  rect((-2.35, 1.55), (-0.85, 2.15), fill: white, stroke: (thickness: 0.7pt))
  content((-1.6, 1.85), anchor: "center", text(size: 8pt, {[Alice: $x$]}))
  rect((0.85, 1.55), (2.35, 2.15), fill: white, stroke: (thickness: 0.7pt))
  content((1.6, 1.85), anchor: "center", text(size: 8pt, {[Bob: $y$]}))
  // 裁判
  rect((-1.15, -0.35), (1.15, 0.35), fill: white, stroke: (thickness: 0.7pt))
  content((0, 0), anchor: "center", text(size: 9pt, {[裁判]}))
  // 向裁判发送量子指纹
  line((-1.6, 1.52), (-0.55, 0.38), mark: (end: ">"), stroke: (thickness: 0.65pt))
  line((1.6, 1.52), (0.55, 0.38), mark: (end: ">"), stroke: (thickness: 0.65pt))
  content((-1.45, 0.95), anchor: "east", text(size: 8pt, {[$|phi_x⟩$]}))
  content((1.45, 0.95), anchor: "west", text(size: 8pt, {[$|phi_y⟩$]}))
  // 裁判输出
  line((0, -0.38), (0, -0.95), mark: (end: ">"), stroke: (thickness: 0.65pt))
  content((0, -1.22), anchor: "center", text(size: 8pt, {[$x =? y$]}))
})

// ---------- 图 16.3：SWAP 测试电路 ----------
#let fig-swap-test() = canvas(length: 1cm, {
  let ys = (2.55, 1.75, 0.95)
  for y in ys { wire(y, -0.45, 5.55) }
  content((-0.82, 2.55), [$|0⟩$], anchor: "east")
  content((-0.82, 1.75), [$|phi_x⟩$], anchor: "east")
  content((-0.82, 0.95), [$|phi_y⟩$], anchor: "east")
  gate-box(0.55, 2.55, 0.55, 0.5, [$H$], size: 8.5pt)
  // 受控 SWAP
  rect((2.55, 0.72), (3.35, 1.98), fill: white, stroke: (thickness: 0.7pt))
  content((2.95, 1.35), anchor: "center", text(size: 7pt, {[SWAP]}))
  cdot(2.95, 2.55)
  line((2.95, 2.55), (2.95, 1.98), stroke: (thickness: 0.65pt))
  gate-box(4.15, 2.55, 0.55, 0.5, [$H$], size: 8.5pt)
  measure-box(5.05, 2.55, w: 0.62, h: 0.42)
})

// ---------- 图 17.1：两方非局域场景 ----------
#let fig-nonlocal() = canvas(length: 1cm, {
  let ry = 1.55
  let rx = 1.35
  circle((-rx, ry), radius: 0.52, fill: white, stroke: (thickness: 0.7pt))
  circle((rx, ry), radius: 0.52, fill: white, stroke: (thickness: 0.7pt))
  content((-rx, ry), anchor: "center", text(size: 8pt, {[Alice]}))
  content((rx, ry), anchor: "center", text(size: 8pt, {[Bob]}))
  content((-rx, ry + 1.28), anchor: "center", text(size: 9pt, {[$x$]}))
  content((rx, ry + 1.28), anchor: "center", text(size: 9pt, {[$y$]}))
  line((-rx, ry + 0.88), (-rx, ry + 0.55), mark: (end: ">"))
  line((rx, ry + 0.88), (rx, ry + 0.55), mark: (end: ">"))
  line((-rx, ry - 0.55), (-rx, ry - 0.95), mark: (end: ">"))
  line((rx, ry - 0.55), (rx, ry - 0.95), mark: (end: ">"))
  content((-rx, ry - 1.22), anchor: "center", text(size: 9pt, {[$a$]}))
  content((rx, ry - 1.22), anchor: "center", text(size: 9pt, {[$b$]}))
  content((-2.75, ry + 1.28), anchor: "east", text(size: 7pt, {[输入：]}))
  content((-2.75, ry - 1.22), anchor: "east", text(size: 7pt, {[输出：]}))
})

// ---------- 图 18.1：BB84 中的四个状态 ----------
#let fig-bb84() = canvas(length: 1cm, {
  // 水平与竖直轴
  line((0, 0), (1.65, 0), mark: (end: ">"), stroke: (thickness: 0.75pt))
  line((0, 0), (0, 1.65), mark: (end: ">"), stroke: (thickness: 0.75pt))
  // ±45° 对角向量
  line((0, 0), (1.18, 1.18), mark: (end: ">"), stroke: (thickness: 0.75pt))
  line((0, 0), (1.18, -1.18), mark: (end: ">"), stroke: (thickness: 0.75pt))
  content((0.03, 1.83), anchor: "center", text(size: 8pt, {[$|1⟩$]}))
  content((1.82, 0), anchor: "west", text(size: 8pt, {[$|0⟩$]}))
  content((1.40, 1.40), anchor: "west", text(size: 8pt, {[$|+⟩$]}))
  content((1.40, -1.40), anchor: "west", text(size: 8pt, {[$|-⟩$]}))
})

// ---------- 图 20.1：Hadamard 对 4 个单比特 Pauli 的共轭映射 ----------
#let fig-h-paulis() = align(center)[
  $I ↔ I, quad X ↔ Z, quad Z ↔ X, quad Y ↔ -Y$
]

// ---------- 图 20.2：CNOT 对 16 个两比特 Pauli 的共轭映射 ----------
#let fig-cnot-paulis() = canvas(length: 1cm, {
  let xs = (0.0, 1.55, 3.10, 4.65)
  let ys = (2.75, 2.0, 1.25, 0.5)
  let names = (("I","I"),("I","X"),("I","Y"),("I","Z"),
    ("X","I"),("X","X"),("X","Y"),("X","Z"),
    ("Y","I"),("Y","X"),("Y","Y"),("Y","Z"),
    ("Z","I"),("Z","X"),("Z","Y"),("Z","Z"))
  for yi in range(4) {
    for xi in range(4) {
      let nm = names.at(yi * 4 + xi).join("")
      content((xs.at(xi), ys.at(yi)), text(size: 8.5pt, $#nm$), anchor: "center")
    }
  }
  set-style(stroke: (paint: luma(30), thickness: 0.55pt))
  // 水平双向箭头：XI ↔ XX, YI ↔ YX
  for yi in (1, 2) {
    line((xs.at(0) + 0.28, ys.at(yi)), (xs.at(1) - 0.28, ys.at(yi)), mark: (start: "stealth", end: "stealth", scale: 0.38))
  }
  // 自环：II, IX, ZI, ZX（画在文字上方的圆弧箭头）
  for (xi, yi) in ((0, 0), (1, 0), (0, 3), (1, 3)) {
    let (cx, cy) = (xs.at(xi), ys.at(yi) + 0.38)
    arc((cx, cy), start: 30deg, stop: 330deg, radius: 0.16, stroke: (paint: luma(30), thickness: 0.5pt), mark: (end: "stealth", scale: 0.32))
  }
  // 竖列映射：ZY → IY（绕左），ZZ → IZ（绕右）
  line((xs.at(2) - 0.26, ys.at(3)), (xs.at(2) - 0.55, ys.at(3)), (xs.at(2) - 0.55, ys.at(0)), (xs.at(2) - 0.26, ys.at(0)), mark: (end: "stealth", scale: 0.42))
  line((xs.at(3) + 0.26, ys.at(3)), (xs.at(3) + 0.55, ys.at(3)), (xs.at(3) + 0.55, ys.at(0)), (xs.at(3) + 0.26, ys.at(0)), mark: (end: "stealth", scale: 0.42))
  // 对角交叉：XY ↔ YZ 与 XZ ↔ YY
  line((xs.at(2) + 0.26, ys.at(1) - 0.18), (xs.at(3) - 0.26, ys.at(2) + 0.18), mark: (start: "stealth", end: "stealth", scale: 0.38))
  line((xs.at(3) - 0.26, ys.at(1) - 0.18), (xs.at(2) + 0.26, ys.at(2) + 0.18), mark: (start: "stealth", end: "stealth", scale: 0.38))
})

// ---------- 封面装饰：抽象量子线路 ----------
#let cover-circuit() = canvas(length: 1cm, {
  import draw: *
  set-style(stroke: (paint: rgb("#1a3c6e").lighten(55%), thickness: 0.6pt))
  for i in range(0, 5) {
    line((0, i * 0.9), (13, i * 0.9))
  }
  set-style(stroke: (paint: rgb("#1a3c6e").lighten(35%), thickness: 0.8pt), fill: white)
  rect((2.2, 2.55), (3.2, 3.15))
  rect((5.4, 0.75), (6.4, 1.35))
  rect((5.4, 2.55), (6.4, 3.15))
  circle((8.4, 2.85), radius: 0.12, fill: rgb("#1a3c6e").lighten(35%), stroke: none)
  line((8.4, 2.85), (8.4, 0.9))
  circle((8.4, 0.9), radius: 0.26, fill: white)
  line((8.14, 0.9), (8.66, 0.9))
  line((8.4, 0.64), (8.4, 1.16))
})
