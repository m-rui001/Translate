// =====================================================================
// 图 ch15_fig07 —— SSENet 估计与标注旋转外接框（RBB）的船长/船宽散点对比
// 原图 924×775：a SSENet 长度；b SSENet 宽度；c 标注旋转外接框 长度；
// d 标注旋转外接框 宽度；均含 390 个测试样本、拟合线、MAE/MAPE/R² 指标
// 注：散点以确定性采样按原图分布与离群特征近似重绘
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 775
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#3a66b0")
#let rnd(state) = calc.rem(state * 1103515245 + 12345, 2147483648)

// 单面板散点图
#let scatter(x0, y0, pw, ph, title, x标签, y标签, xmin, xmax, ymin, ymax, slope, intercept, mode, stats, sub) = {
  let gx0 = x0 + 46; let gx1 = x0 + pw - 8; let gy0 = y0 + 40; let gy1 = y0 + ph - 44
  txt(x0 + pw / 2, y0 + 6, title, size: 11pt, weight: "bold", style: "italic")
  txt(x0 + pw / 2, y0 + 26, sub, size: 11pt, weight: "bold")
  rect(gx0, gy0, gx1, gy1, fill: white, stroke: 0.7pt)
  // 刻度
  let nt = 9
  for i in range(nt + 1) {
    let vx = xmin + i * (xmax - xmin) / nt
    let xx = gx0 + i * (gx1 - gx0) / nt
    ln(((xx, gy1), (xx, gy1 - 4)), stroke: 0.5pt)
    if calc.rem(i, 1) == 0 and (nt <= 9) { txt(xx, gy1 + 12, str(calc.round(vx)), size: 6.5pt) }
    let vy = ymin + i * (ymax - ymin) / nt
    let yy = gy1 - i * (gy1 - gy0) / nt
    ln(((gx0, yy), (gx0 + 4, yy)), stroke: 0.5pt)
    txt(gx0 - 4, yy, str(calc.round(vy)), size: 6.5pt, anchor: "east")
  }
  txt((gx0 + gx1) / 2, gy1 + 28, x标签, size: 8pt, weight: "bold")
  draw.content(P(x0 + 14, (gy0 + gy1) / 2), anchor: "center", text(size: 8pt, weight: "bold", rotate(-90deg, reflow: true)[y标签]))
  // 拟合线 + 浅蓝置信带
  let lx0 = xmin + (xmax - xmin) * 0.02
  let lx1 = xmin + (xmax - xmin) * 0.96
  let fy(v) = slope * v + intercept
  let px(v) = gx0 + (v - xmin) / (xmax - xmin) * (gx1 - gx0)
  let py(v) = gy1 - (v - ymin) / (ymax - ymin) * (gy1 - gy0)
  // 置信带（随 x 展宽）
  let band = ()
  for i in range(2) {
    let d = if i == 0 { 1 } else { -1 }
    for j in range(12) {
      let t = j / 11
      let v = lx0 + t * (lx1 - lx0)
      let spread = (0.02 + 0.06 * t) * (ymax - ymin) * d
      band.push((px(v), py(fy(v) + spread)))
    }
  }
  // 用半透明浅蓝带近似：绘制多条细线
  for j in range(10) {
    let t = j / 9
    let pts = ()
    for i in range(10) {
      let s = i / 9 - 0.5
      let v = lx0 + t * (lx1 - lx0)
      pts.push((px(v), py(fy(v) + s * (0.03 + 0.07 * t) * (ymax - ymin))))
    }
    ln(pts, stroke: (paint: rgb("#c8d8f0"), thickness: 1.8pt))
  }
  ln(((px(lx0), py(fy(lx0))), (px(lx1), py(fy(lx1)))), stroke: (paint: blue, thickness: 1.2pt))

  // 散点
  for i in range(390) {
    let r1 = rnd(i * 7 + 3 + mode * 91)
    let r2 = rnd(r1 + 13)
    let r3 = rnd(r2 + 7)
    let t = calc.rem(r1, 1000) / 1000
    // 分布：长度偏向 50-300，宽度偏向 10-45
    let xv = xmin + (xmax - xmin) * (if mode == 0 or mode == 2 { 0.04 + 0.88 * t * t } else { 0.04 + 0.88 * t })
    let noise = (calc.rem(r2, 1000) / 1000 - 0.5)
    let yv = slope * xv + intercept + noise * (if mode == 0 { 0.08 } else if mode == 2 { 0.35 } else if mode == 1 { 0.09 } else { 0.55 }) * (ymax - ymin)
    // 离群点（RBB 宽高量化）
    if mode == 3 and calc.rem(r3, 10) < 4 {
      // 宽度阶梯化
      yv = calc.round((yv - ymin) / ((ymax - ymin) / 20)) * ((ymax - ymin) / 20) + ymin
    }
    if mode == 1 and calc.rem(r3, 100) < 4 { yv = ymin + (calc.rem(r3, 1000) / 1000) * (ymax - ymin) * 0.9 }
    if mode == 0 and calc.rem(r3, 1000) < 4 { yv = yv + 0.2 * (ymax - ymin) }
    circ(px(xv), py(yv), 2.6, fill: blue, stroke: none)
  }
  // 测试样本说明
  txt(gx0 + 10, gy0 + 18, [390 个测试样本], size: 7.5pt, anchor: "west")
  // 统计指标
  for i in range(stats.len()) {
    txt(gx1 - 10, gy1 - 58 + i * 19, stats.at(i), size: 9pt, anchor: "east")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // a SSENet 长度
  scatter(26, 12, 430, 360, "SSENet", "真实长度（m）", "估计长度（m）", 0, 450, 0, 450, 0.89, 52, 0, ("MAE = 7.88 m", "MAPE = 5.53%", "R$^2$ = 0.9773"), "长度")
  txt(240, 382, [a], size: 9pt)

  // c 标注旋转外接框 长度
  scatter(470, 12, 430, 360, "标注旋转外接框", "真实长度（m）", "RBB 长度（m）", 0, 450, 0, 450, 0.82, 78, 2, ("MAE = 39.01 m", "MAPE = 25.97%", "R$^2$ = 0.7109"), "长度")
  txt(684, 382, [c], size: 9pt)

  // b SSENet 宽度
  scatter(26, 398, 430, 360, "SSENet", "真实宽度（m）", "估计宽度（m）", 5, 70, 5, 70, 0.93, 7.8, 1, ("MAE = 2.23 m", "MAPE = 8.93 %", "R$^2$ = 0.9093"), "宽度")
  txt(240, 768, [b], size: 9pt)

  // d 标注旋转外接框 宽度
  scatter(470, 398, 430, 360, "标注旋转外接框", "真实宽度（m）", "RBB 宽度（m）", 5, 70, 10, 170, 1.0, 57, 3, ("MAE = 54.47 m", "MAPE = 229.54 %", "R$^2$ = -8.1725"), "宽度")
  txt(684, 768, [d], size: 9pt)
})
