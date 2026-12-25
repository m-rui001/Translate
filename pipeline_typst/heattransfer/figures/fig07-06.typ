// 图 7.6 圆管摩擦系数（Moody 图，旋转 90° 竖向排版）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.60cm, height: 21.93cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let pw = 1480
#let ph = 2313 // 逻辑横向图宽 2313，高 1480；旋转后画布宽 1480、高 2313
#let Wl = 2313.0
#let Hl = 1480.0
#let u = 12.5 / Hl
// 逻辑坐标 (x: Re 向右, y: f 向下) → 旋转 90° 逆时针后的屏幕坐标
#let P(x, y) = (y * u, (x - Wl) * u)
#let L(x, y, s, size: 8pt, anchor: "center", rot: -90deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#context canvas({
  // 满幅白色底板（旋转后屏幕尺寸）
  draw.rect((0pt, -ph * u), (pw * u, 0pt), fill: white, stroke: none)
  // 逻辑绘图区：x = log Re ∈ [3, 8]，y = f 对数，0.008..0.1（向下为增大）
  let x0 = 190.0
  let x1 = 2140.0
  let yt = 150.0
  let yb = 1380.0
  let X(r) = x0 + (x1 - x0) * (calc.log(r, base: 10) - 3.0) / 5.0
  let Y(f) = yt + (yb - yt) * (calc.log(f, base: 10) - calc.log(0.008, base: 10)) / (calc.log(0.1, base: 10) - calc.log(0.008, base: 10))
  // 外框
  draw.line(P(x0, yt), P(x1, yt), P(x1, yb), P(x0, yb), close: true, stroke: 2.4pt)
  // Re 轴刻度（底边 / 顶边）
  for pp in range(3, 9) {
    let xx = X(calc.pow(10, pp))
    draw.line(P(xx, yb), P(xx, yb + 30), stroke: 1.8pt)
    draw.line(P(xx, yt), P(xx, yt - 18), stroke: 1.4pt)
    for m in range(2, 10) {
      let xm = X(m * calc.pow(10, pp - 1))
      if xm > x0 and xm < x1 {
        draw.line(P(xm, yb), P(xm, yb + (if m == 5 { 24 } else { 10 })), stroke: 1.2pt)
        draw.line(P(xm, yt), P(xm, yt - 8), stroke: 1.0pt)
      }
    }
  }
  // Re 轴数字
  for pp in range(3, 9) {
    let xx = X(calc.pow(10, pp))
    L(xx, yb + 55, [10^#pp], size: 12pt)
  }
  L(Wl / 2, yb + 125, [$"Reynolds number, Re"_D = u_"av" D \/ nu$], size: 15pt)
  // f 轴刻度（左侧 / 右侧），对数 0.008..0.1
  let flabs = (0.008, 0.01, 0.015, 0.02, 0.03, 0.04, 0.05, 0.06, 0.08, 0.1)
  for f in flabs {
    let yy = Y(f)
    draw.line(P(x0, yy), P(x0 - 26, yy), stroke: 1.6pt)
    draw.line(P(x1, yy), P(x1 + 26, yy), stroke: 1.6pt)
    L(x0 - 60, yy, str(f), size: 12pt)
  }
  // f 次刻度
  for pp in (-3, -2, -1) {
    for m in range(2, 10) {
      let fv = m * calc.pow(10, pp)
      if fv > 0.008 and fv < 0.1 {
        let yy = Y(fv)
        if not (fv in flabs.map(v => v * 1.0)) {
          draw.line(P(x0, yy), P(x0 - 12, yy), stroke: 1.0pt)
          draw.line(P(x1, yy), P(x1 + 12, yy), stroke: 1.0pt)
        }
      }
    }
  }
  L(x0 - 140, (yt + yb) / 2, [$"Darcy–Weisbach friction factor, f" = (Delta p) \/ ((L \/ D)(rho u_"av"^2 \/ 2))$], size: 15pt)
  // 层流段：f = 64 / Re（Re 1e3..2e3）
  let lam = ()
  for i in range(0, 41) {
    let r = 1e3 + (2e3 - 1e3) * i / 40.0
    lam.push((X(r), Y(64.0 / r)))
  }
  let toP(pts) = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..toP(lam), stroke: 3.0pt + rgb("#14207a"))
  // 层流虚线段（Re 2e3..4e3 附近延伸）
  let lam2 = ()
  for i in range(0, 21) {
    let r = 1.8e3 + (4.2e3 - 1.8e3) * i / 20.0
    lam2.push((X(r), Y(64.0 / r)))
  }
  draw.line(..toP(lam2), stroke: 2.2pt + rgb("#14207a"), dash: (14pt, 8pt))
  // 转捩竖虚线（Re=2000, 4000）
  draw.line(P(X(2000), yt), P(X(2000), yb), stroke: 1.8pt, dash: (18pt, 10pt))
  draw.line(P(X(4000), yt), P(X(4000), yb), stroke: 1.8pt, dash: (18pt, 10pt))
  // 粗糙度曲线族：Colebrook 方程迭代求解
  let epslist = (0.05, 0.04, 0.03, 0.02, 0.015, 0.01, 0.008, 0.006, 0.004, 0.002, 0.001, 0.0005, 0.0003, 0.0002, 0.0001, 0.00005, 0.00002, 0.00001)
  let cols = (rgb("#6a3d9a"), rgb("#8c3b6e"), rgb("#a4362d"), rgb("#9a6a1a"), rgb("#5a7a1a"), rgb("#1a6a3a"), rgb("#1a5a7a"), rgb("#2a3a9a"), rgb("#5a2a8a"))
  for j in range(0, epslist.len()) {
    let ed = epslist.at(j)
    let col = cols.at(calc.rem(j, cols.len()))
    let pts = ()
    for i in range(0, 121) {
      let lr = calc.log(4000, base: 10) + (8.0 - calc.log(4000, base: 10)) * i / 120.0
      let r = calc.pow(10, lr)
      // 初值：光滑管
      let f = 0.02
      for it in range(0, 24) {
        let rhs = -2.0 * calc.log(ed / 3.7 + 2.51 / (r * calc.sqrt(f)), base: 10)
        f = 1.0 / (rhs * rhs)
      }
      if f > 0.008 and f < 0.1 {
        pts.push((X(r), Y(f)))
      }
    }
    if pts.len() > 1 {
      draw.line(..toP(pts), stroke: 1.8pt + col)
    }
    // 顶部 ε/D 标签
    let lx = X(calc.pow(10, 3.35 + 0.07 * j * 0)) // 标签位置统一由顶部引出
    L(X(4.2e3) + j * 98, yt - 45, str(ed), size: 11pt)
  }
  // 平滑管曲线（对比黑色粗线）
  let smooth = ()
  for i in range(0, 101) {
    let lr = calc.log(4000, base: 10) + (8.0 - calc.log(4000, base: 10)) * i / 100.0
    let r = calc.pow(10, lr)
    let f = 0.02
    for it in range(0, 24) {
      let rhs = -2.0 * calc.log(2.51 / (r * calc.sqrt(f)), base: 10)
      f = 1.0 / (rhs * rhs)
    }
    smooth.push((X(r), Y(f)))
  }
  draw.line(..toP(smooth), stroke: 3.6pt + rgb("#141414"))
  // 虚线：完全粗糙区边界（1% 偏差）
  let roughb = ()
  for i in range(0, 31) {
    let lr = 4.6 + (8.0 - 4.6) * i / 30.0
    let r = calc.pow(10, lr)
    let f = 0.012
    for it in range(0, 20) {
      let rhs = -2.0 * calc.log(0.01 / 3.7 + 2.51 / (r * calc.sqrt(f)), base: 10)
      f = 1.0 / (rhs * rhs)
    }
    roughb.push((X(r), Y(f)))
  }
  draw.line(..toP(roughb), stroke: 2.2pt + rgb("#141414"), dash: (16pt, 9pt))
  // 区域标注
  L(X(700), Y(0.075), [层流], size: 15pt, rot: -33deg)
  L(X(1.0e3), Y(0.038), [转捩起点], size: 14pt, rot: -10deg)
  L(750, Y(0.011), [Both Re and ε/D affect friction], size: 14pt, rot: -3deg)
  L(860, yt - 5, [粗糙度决定阻力], size: 14pt)
  // 箭头指向各区域
  let arrow2(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.8pt, mark: (end: "stealth", fill: black))
  arrow2((1600, Y(0.087)), (2100, Y(0.087)))
  arrow2((1600, Y(0.087)), (1900, Y(0.087)))
  // 光滑管标注
  L(X(5.5e4), Y(0.022), [光滑管], size: 15pt, rot: -33deg)
  arrow2((X(5.8e4), Y(0.0245)), (X(1.35e5), Y(0.0195)))
  // f = 64/Re 标注
  L(X(1.0e4), Y(0.06), [$f = 64 \/ "Re"_D$], size: 14pt, rot: -25deg)
  let ad = ()
  for i in range(0, 15) {
    ad.push((X(1.0e3) + i * 0, 0))
  }
  arrow2((X(3.7e3), Y(0.055)), (X(1.9e3), Y(0.035)))
})
