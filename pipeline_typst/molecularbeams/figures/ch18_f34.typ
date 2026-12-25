// 图 18.34：强激光场中 He²⁺ 与 He¹⁺ 的动量分布及计数谱（a–f）
// 原图 1370×921 px；左列 (a)(b)(c) 为二维动量分布（灰度）+ 色标，中列 (a)(b)(c) 与右列 (d)(e)(f) 为一维计数分布。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1370
#let H = 921
#let w-cm = 14.5
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")

#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

// 画一个二维动量分布面板（灰度斑点，集中于 y 中心附近，x 方向或宽或窄）
#let heat(x0, y0, w, h, sigx, sigy, level, npts: 900) = {
  // 浅灰底（几乎白）
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: rgb("#f7f7f7"), stroke: 1.0pt + black)
  for k in range(0, npts) {
    let a = rv(k * 5 + level * 1000)
    let b = rv(k * 5 + level * 1000 + 1)
    let c = rv(k * 5 + level * 1000 + 2)
    let cxx = x0 + w / 2
    let cyy = y0 + h * 0.47
    // 近似高斯（Box-Muller）
    let g1 = calc.sqrt(-2 * calc.ln(calc.max(1e-6, a))) * calc.cos(2 * calc.pi * b)
    let g2 = calc.sqrt(-2 * calc.ln(calc.max(1e-6, a))) * calc.sin(2 * calc.pi * b)
    let px = cxx + g1 * sigx * (w / 10)
    let py = cyy + g2 * sigy * (h / 10)
    if px > x0 + 2 and px < x0 + w - 2 and py > y0 + 2 and py < y0 + h - 2 {
      let v = 0.25 + 0.55 * c
      draw.circle(P(px, py), radius: 2.2 * u, fill: luma(1 - v), stroke: none)
    }
  }
}

// 画带误差棒的散点
#let pts_err(data, X, Y, filled: true, r: 4.5, err: 10) = {
  for (x, y) in data {
    let xx = X(x)
    let yy = Y(y)
    draw.line(P(xx, yy - err), P(xx, yy + err), stroke: 0.9pt + black)
    draw.circle(P(xx, yy), radius: r * u, fill: if filled { black } else { white }, stroke: 1.0pt + black)
  }
}

#context canvas({
  // 椭圆辅助（CeTZ 0.5.3 无 draw.ellipse；以 48 边折线逼近，坐标均为 Canvas 单位）
  let ell(c, rx, ry, fill: none, stroke: none) = {
    let pts = ()
    for k in range(0, 49) {
      let t = 2 * calc.pi * k / 48
      pts.push((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左列：二维动量分布 (a)(b)(c) ============
  let lx0 = 40
  let lx1 = 300
  let cols = (
    (10, 292, 0.9, 1.5, "2.9×10¹⁴ W/cm²", "(a)", 18),
    (318, 600, 1.5, 1.5, "3.8×10¹⁴ W/cm²", "(b)", 14),
    (626, 908, 2.0, 1.3, "6.6×10¹⁴ W/cm²", "(c)", 40),
  )
  for (i, (y0, y1, sx, sy, lab, tag, vmax)) in cols.enumerate() {
    heat(lx0, y0, lx1 - lx0, y1 - y0, sx, sy, i + 1, npts: 380)
    draw.content(P(lx0 + 6, y0 + 14), text(size: 8pt)[He#super[2+]])
    draw.content(P(lx0 + 72, y0 + 14), text(size: 7.5pt)[#lab])
    draw.content(P(lx0 + 14, y1 - 22), text(size: 8pt)[#tag])
  }
  // (c) 中 He¹⁺ 的小椭圆标记
  ell(P(196, 878), 18 * u, 7 * u, stroke: 1.0pt + black, fill: none)
  draw.content(P(210, 898), text(size: 7.5pt)[He#super[+]])

  // 左侧纵轴：p_rz (a.u.)
  draw.content(P(12, 430), text(size: 8pt, rotate(-90deg, reflow: true)[p#sub[rz] (a.u.)]))
  for (i, (y0, y1, _, _, _, _, _)) in cols.enumerate() {
    for (v, frac) in ((5, 0.06), (2.5, 0.28), (0, 0.50), (-2.5, 0.72), (-5, 0.94)) {
      let yy = y0 + frac * (y1 - y0)
      draw.line(P(lx0 - 7, yy), P(lx0, yy), stroke: 0.8pt + black)
      if i == 2 {
        draw.content(P(lx0 - 30, yy - 6), text(size: 6.5pt)[#v])
      }
    }
  }
  // 底部横轴：p_rx
  for (v, xx) in ((-5, 62), (-2.5, 125), (0, 196), (2.5, 260), (5, 290)) {
    draw.line(P(xx, 908), P(xx, 915), stroke: 0.8pt + black)
    draw.content(P(xx, 922), text(size: 6.5pt)[#v])
  }
  draw.content(P(250, 940), text(size: 8pt)[p#sub[rx] (a.u.)])

  // 左列色标（三根竖条）
  for (i, (y0, y1, _, _, _, _, vmax)) in cols.enumerate() {
    let bx = 315
    let nb = 10
    let bh = (y1 - y0) / nb
    for k in range(0, nb) {
      draw.rect(P(bx, y0 + k * bh), P(bx + 14, y0 + (k + 1) * bh), fill: luma(1 - k / (nb - 1)), stroke: none)
    }
    draw.rect(P(bx, y0), P(bx + 14, y1), stroke: 0.7pt + black)
    for (v, frac) in ((vmax, 0.04), (vmax / 2, 0.5), (0, 0.96)) {
      let yy = y0 + frac * (y1 - y0)
      draw.line(P(bx + 14, yy), P(bx + 20, yy), stroke: 0.6pt + black)
      draw.content(P(bx + 36, yy - 6), text(size: 6.5pt)[#v])
    }
  }

  // ============ 中列：计数 vs p_rx（a)(b)(c) ============
  let mx0 = 508
  let mx1 = 792
  let mid = (
    (10, 292, 0, 100, 105, "(a)", 0.4),
    (318, 600, 0, 100, 105, "(b)", 0.4),
    (626, 908, 0, 200, 105, "(c)", 0.4),
  )
  for (i, (y0, y1, vmin, vmax, vmid, tag, _)) in mid.enumerate() {
    draw.rect(P(mx0, y0), P(mx1, y1), stroke: 1.0pt + black)
    let X(v) = mx0 + (v + 5) / 10 * (mx1 - mx0)
    let Y(v) = y1 - v / vmax * (y1 - y0)
    // y 轴刻度：0 与 100（或 200）
    draw.content(P(mx0 - 18, y1 - 6), text(size: 7pt)[0])
    if i < 2 {
      draw.content(P(mx0 - 26, Y(100) - 6), text(size: 7pt)[100])
    } else {
      draw.content(P(mx0 - 26, Y(200) - 6), text(size: 7pt)[200])
      draw.content(P(mx0 - 26, Y(100) - 6), text(size: 7pt)[100])
    }
    draw.content(P(mx0 - 34, (y0 + y1) / 2 - 50), text(size: 7pt, rotate(-90deg, reflow: true)[计数（任意单位）]))
    // 阴影斜线区与向下箭头
    for (xa, xb) in ((-2.5, -1.3), (1.0, 2.2)) {
      let xx0 = X(xa)
      let xx1 = X(xb)
      draw.rect(P(xx0, y0 + 4), P(xx1, y0 + 34), fill: rgb("#e8e8e8"), stroke: none)
      for k in range(0, 12) {
        let sx = xx0 + k * 7
        if sx < xx1 {
          draw.line(P(sx, y0 + 34), P(calc.min(xx1, sx + 12), y0 + 8), stroke: 0.5pt + black)
        }
      }
      draw.rect(P(xx0, y0 + 4), P(xx1, y0 + 34), stroke: 0.7pt + black)
    }
    for ax in (-4.2, -3.60, 3.6, 4.2) {
      draw.content(P(X(ax), y0 + 54), text(size: 9pt)[↓])
    }
    // 数据点
    let data = ()
    for k in range(-19, 20) {
      let x = k * 0.25
      let base = if i == 0 {
        100 * calc.exp(-calc.pow(x / 1.5, 2))
      } else if i == 1 {
        100 * calc.exp(-calc.pow(x / 1.9, 2))
      } else {
        240 * calc.exp(-calc.pow(x / 2.6, 2)) * (0.72 + 0.28 * calc.abs(x) / 2.0)
      }
      let y = base * (0.82 + 0.34 * rv(k + i * 50 + 300))
      if x > -4.3 and x < 4.3 {
        data.push((x, calc.min(vmax * 0.98, y)))
      }
    }
    pts_err(data, X, Y, r: 4.2, err: 9)
    draw.content(P(mx0 + 10, y0 + 28), text(size: 8pt)[#tag])
  }
  // 底部横轴标签
  draw.content(P((mx0 + mx1) / 2, 940), text(size: 8pt)[p#sub[rx] (a.u.)])
  for (v, xx) in ((-5, 523), (-2.5, 590), (0, 650), (2.5, 714), (5, 778)) {
    draw.line(P(xx, 908), P(xx, 915), stroke: 0.8pt + black)
    draw.content(P(xx, 922), text(size: 6.5pt)[#v])
  }

  // ============ 右列：另一方向计数分布（d)(e)(f) ============
  let rx0 = 950
  let rx1 = 1220
  let right = (
    (10, 292, 50, "(d)", 0.34),
    (318, 600, 50, "(e)", 0.36),
    (626, 908, 200, "(f)", 0.60),
  )
  for (i, (y0, y1, vmax, tag, sig)) in right.enumerate() {
    draw.rect(P(rx0, y0), P(rx1, y1), stroke: 1.0pt + black)
    let X(v) = rx0 + (v + 5) / 10 * (rx1 - rx0)
    let Y(v) = y1 - v / vmax * (y1 - y0)
    draw.content(P(rx0 - 24, y1 - 6), text(size: 7pt)[0])
    draw.content(P(rx0 - 26, Y(vmax) - 4), text(size: 7pt)[#vmax])
    if i == 2 {
      draw.content(P(rx0 - 26, Y(100) - 4), text(size: 7pt)[100])
    }
    draw.content(P(rx0 - 34, (y0 + y1) / 2 - 50), text(size: 7pt, rotate(-90deg, reflow: true)[计数（任意单位）]))
    // 数据点：以 0 为中心的窄峰 + 低噪声背景
    let data = ()
    for k in range(-24, 25) {
      let x = k * 0.21
      let y = vmax * 0.94 * calc.exp(-calc.pow(x / sig, 2))
      if calc.abs(x) > sig * 1.2 {
        y = vmax * 0.06 * (0.5 + rv(k + i * 60 + 700))
      } else {
        y = y * (0.85 + 0.3 * rv(k + i * 60 + 700))
      }
      data.push((x, calc.min(vmax * 0.98, y)))
    }
    pts_err(data, X, Y, r: 4.0, err: 8)
    draw.content(P(rx0 + 12, y0 + 34), text(size: 8pt)[#tag])
  }
  draw.content(P((rx0 + rx1) / 2, 940), text(size: 8pt)[p#sub[rx] (a.u.)])
  for (v, xx) in ((-5, 962), (-2.5, 1028), (0, 1092), (2.5, 1156), (5, 1208)) {
    draw.line(P(xx, 908), P(xx, 915), stroke: 0.8pt + black)
    draw.content(P(xx, 922), text(size: 6.5pt)[#v])
  }
})
