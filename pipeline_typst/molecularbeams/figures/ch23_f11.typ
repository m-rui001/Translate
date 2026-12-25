// 图 23.11：不同喷嘴温度下的 He 束衍射谱（(a) 三组对数谱；底部 (b) 低束强下的 He、He₂、He₃ 团簇峰放大）
// 原图 1457×1282 px；以 CeTZ 折线重现对数谱与团簇尖峰。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1457
#let H = 1282
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648
#let red = rgb("#d62728")
#let magenta = rgb("#c2187a")
#let blue = rgb("#1f3fa0")

// 画一条对数谱（x ∈ [-20, 20]，y 以 log10 计 0…5）
#let spectrum(x0, x1, y0, y1, baseLog, peaks, color, npts: 620) = {
  let X(a) = x0 + (a + 20) / 40 * (x1 - x0)
  let Y(lg, lmin, lmax) = y1 - calc.max(0, calc.min(1, (lg - lmin) / (lmax - lmin))) * (y1 - y0)
  let pts = ()
  for k in range(0, npts) {
    let a = -20 + k / (npts - 1) * 40
    let lg = baseLog
    for (c, amp, wdt) in peaks {
      lg += amp * calc.exp(-calc.pow((a - c) / wdt, 2))
    }
    lg += 0.06 * (rv(k + 17) - 0.5)
    pts.push((a, lg))
  }
  let out = ()
  for (a, lg) in pts {
    out.push(P(X(a), Y(lg, 0, 5)))
  }
  draw.line(..out, stroke: 1.0pt + color)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 三个堆叠面板 ============
  let x0 = 226
  let x1 = 1320
  // 面板纵向范围（像素）
  let p0 = (20, 292, 0, 5)
  let p1 = (292, 568, 0, 4.4)
  let p2 = (568, 858, 0, 5)
  // 面板 1：T0 = 300 K，λ = 0.056 nm（红）
  let X(a) = x0 + (a + 20) / 40 * (x1 - x0)
  let peaks1 = ()
  // 主峰附近 33 条等间距干涉细峰
  for k in range(-16, 17) {
    let c = k * 0.30
    let amp = 3.3 * calc.exp(-calc.pow(c / 3.2, 2)) + 0.15
    peaks1.push((c, amp, 0.085))
  }
  // 面板 1 绘制
  let sp(x0, x1, yy0, yy1, base, peaks, col, lmin, lmax) = {
    let Y(lg) = yy1 - calc.max(-0.05, calc.min(1.05, (lg - lmin) / (lmax - lmin))) * (yy1 - yy0)
    let out = ()
    for k in range(0, 760) {
      let a = -20 + k / 759 * 40
      let lg = base
      for (c, amp, wdt) in peaks {
        lg += amp * calc.exp(-calc.pow((a - c) / wdt, 2))
      }
      // 噪声（对数坐标下近似为小幅抖动）
      lg += 0.07 * (rv(k + 31) - 0.5)
      out.push(P(X(a), Y(lg)))
    }
    draw.line(..out, stroke: 1.0pt + col)
  }
  sp(x0, x1, 20, 292, 0.25, peaks1, red, 0, 5)
  // 面板 2：T0 = 60 K，λ = 0.13 nm（品红）
  let peaks2 = ()
  for k in range(-11, 12) {
    let c = k * 1.62
    let amp = 2.5 * calc.exp(-calc.pow(c / 8.0, 2)) + 0.25
    peaks2.push((c, amp, 0.16))
  }
  peaks2.push((0, 1.1, 0.25))
  sp(x0, x1, 292, 568, 0.16, peaks2, magenta, 0, 4.4)
  // 面板 3：T0 = 6 K，λ = 0.39 nm（蓝）
  let peaks3 = ()
  for k in range(-9, 10) {
    let c = k * 2.05 + (if k == 0 { 0 } else { 0.15 })
    let amp = if k == 0 { 3.1 } else { 1.85 * calc.exp(-calc.pow(c / 11, 2)) + 0.5 }
    peaks3.push((c, amp, 0.17))
  }
  sp(x0, x1, 568, 858, 0.12, peaks3, blue, 0, 5)

  // 三个面板的边框与坐标刻度
  for (i, (y0, y1, lmin, lmax, lstep)) in ((0, (20, 292, 0, 5, 1)), (1, (292, 568, 0, 4.4, 1)), (2, (568, 858, 0, 5, 1))) {
    draw.rect(P(x0, y0), P(x1, y1), stroke: 1.2pt + black)
    // 左侧对数刻度标签
    for e in range(0, (if i == 1 { 5 } else { 6 })) {
      let yy = y1 - e / lmax * (y1 - y0)
      draw.line(P(x0, yy), P(x0 + 10, yy), stroke: 0.8pt + black)
      draw.line(P(x1, yy), P(x1 - 10, yy), stroke: 0.8pt + black)
      draw.content(P(x0 - 58, yy - 8), text(size: 9.5pt)[10#super[#e]])
    }
    // 刻度小线
    for k in range(0, 40) {
      let xx = x0 + 14 + k * (x1 - x0 - 28) / 39
      draw.line(P(xx, y1), P(xx, y1 - 5), stroke: 0.7pt + black)
      draw.line(P(xx, y0), P(xx, y0 + 5), stroke: 0.7pt + black)
    }
  }
  // 每个面板的标题
  draw.content(P(x0 + 54, 64), text(size: 12pt)[T#sub[0] = 300 K])
  draw.content(P(x0 + 54, 102), text(size: 12pt)[λ = 0.056 nm])
  draw.content(P(x0 + 54, 340), text(size: 12pt)[T#sub[0] = 60 K])
  draw.content(P(x0 + 54, 378), text(size: 12pt)[λ = 0.13 nm])
  draw.content(P(x0 + 54, 614), text(size: 12pt)[T#sub[0] = 6 K])
  draw.content(P(x0 + 54, 652), text(size: 12pt)[λ = 0.39 nm])
  // 底部横轴标签
  for a in (-20, -15, -10, -5, 0, 5, 10, 15, 20) {
    let xx = X(a)
    draw.line(P(xx, 858), P(xx, 874), stroke: 1.0pt + black)
    draw.content(P(xx, 902), text(size: 11pt)[#a])
  }
  draw.content(P(x1 + 36, 890), text(size: 16pt)[(a)])

  // ============ (b) 团簇峰放大谱 ============
  let bx0 = 20
  let bx1 = 824
  let by0 = 946
  let by1 = 1252
  draw.rect(P(bx0, by0), P(bx1, by1), stroke: 1.6pt + black)
  // 对数坐标：横向为角度/时间（无数字刻度），纵向为强度对数（无数字）
  let BX(t) = bx0 + 14 + t * (bx1 - bx0 - 28)
  let BY(lg) = by1 - 6 - lg / 3.3 * (by1 - by0 - 12)
  // 黑色谱线：He(n=1) 大峰在左端，He2、He3 尖峰，N=4,5,6… 在右端
  let curve = ()
  let peaksB = (
    (0.035, 3.05, 0.010), (0.335, 2.05, 0.008), (0.485, 1.62, 0.008),
    (0.82, 2.72, 0.012), (0.865, 2.55, 0.010), (0.58, 0.35, 0.008),
  )
  for k in range(0, 420) {
    let t = k / 419
    let lg = 0.16
    for (c, amp, wdt) in peaksB {
      lg += amp * calc.exp(-calc.pow((t - c) / wdt, 2))
    }
    lg += 0.03 * calc.sin(t * 90) + 0.02 * rv(k + 77)
    curve.push(P(BX(t), BY(lg)))
  }
  draw.line(..curve, stroke: 1.4pt + black)
  // 红色虚线（×0.03 缩放后的 N=4,5,6… 峰）
  let rc = ()
  for k in range(0, 200) {
    let t = k / 199
    let lg = 0.1
    if t > 0.60 {
      lg += 1.2 * calc.exp(-calc.pow((t - 0.83) / 0.012, 2)) + 0.55 * calc.exp(-calc.pow((t - 0.86) / 0.02, 2))
    }
    rc.push(P(BX(t), BY(lg)))
  }
  draw.line(..rc, stroke: (paint: red, thickness: 1.3pt, dash: "dashed"))
  draw.content(P(bx0 + 54, by0 + 70), text(size: 20pt)[T#sub[0] = 6.7 K])
  draw.content(P(bx0 + 46, by0 + 196), text(size: 20pt)[He (n=1)])
  draw.content(P(bx0 + 300, by0 + 120), text(size: 20pt)[He#sub[2]])
  draw.content(P(bx0 + 430, by0 + 164), text(size: 20pt)[He#sub[3]])
  draw.content(P(bx0 + 490, by0 + 240), text(size: 18pt)[N=4,5,6,...])
  draw.content(P(bx0 + 42, by1 - 34), text(size: 10pt)[x0.03])
  draw.content(P(bx1 + 12, by1 - 22), text(size: 16pt)[(b)])
  // 两个蓝色箭头（从 (a) 指向 (b)）
  draw.line(P(62, 874), P(140, 938), stroke: 5pt + blue)
  draw.line(P(692, 884), P(704, 938), stroke: 5pt + blue)
  draw.line(P(696, 914), P(704, 938), stroke: 5pt + blue)
})
