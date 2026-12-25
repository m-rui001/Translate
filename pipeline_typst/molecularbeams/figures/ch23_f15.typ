// 图 23.15：He⁺ 离子信号随偏转角与极板电压的变化（(a) 偏转谱，(b) 电压扫描振荡）
// 原图 957×1048 px；数据为红色曲线，黑色平滑线为拟合/理论曲线。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 957
#let H = 1048
#let w-cm = 13
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let red = rgb("#d62728")
#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 偏转谱 ============
  let ax0 = 130
  let ax1 = 926
  let ay0 = 28
  let ay1 = 452
  draw.rect(P(ax0, ay0), P(ax1, ay1), stroke: 1.4pt + black)
  // x 轴 -4…1 mrad
  let X(a) = ax0 + (a + 4) / 5 * (ax1 - ax0)
  for a in range(-4, 2) {
    draw.line(P(X(a), ay1), P(X(a), ay1 - 10), stroke: 1.0pt + black)
    draw.line(P(X(a), ay0), P(X(a), ay0 + 8), stroke: 0.8pt + black)
    draw.content(P(X(a), ay1 + 34), text(size: 12pt)[#if a < 0 [−#(-a)] else [#a]])
  }
  draw.content(P((ax0 + ax1) / 2, ay1 + 92), text(size: 15pt)[偏转角 ϑ [mrad]])
  // y 轴对数刻度：10,20,50,100,200,500,1000,2000
  let yticks = ((10, 0), (20, 0.301), (50, 0.699), (100, 1.0), (200, 1.301), (500, 1.699), (1000, 2.0), (2000, 2.301))
  let Yl(lg) = ay1 - lg / 2.35 * (ay1 - ay0)
  for (v, lg) in yticks {
    let yy = Yl(lg)
    draw.line(P(ax0, yy), P(ax0 + 10, yy), stroke: 1.0pt + black)
    draw.line(P(ax1, yy), P(ax1 - 8, yy), stroke: 0.8pt + black)
    draw.content(P(ax0 - 10, yy - 8), text(size: 11pt)[#v])
  }
  draw.content(P(40, 250), text(size: 14pt, rotate(-90deg, reflow: true)[He#super[+] Ion Signal [cts/sec]]))
  // 红色偏转谱：多个峰（-3.35, -2.78, -2.25, -1.62, -1.42, -1.05, -0.5, -0.28, 0）+ 噪声基线
  let peaks = (
    (-3.34, 2.72, 0.045), (-2.76, 2.58, 0.045), (-2.27, 2.67, 0.045),
    (-1.62, 2.02, 0.05), (-1.42, 1.72, 0.05), (-1.05, 2.30, 0.045),
    (-0.50, 2.36, 0.045), (-0.28, 1.66, 0.04), (-0.03, 3.28, 0.06),
  )
  let curve = ()
  for k in range(0, 520) {
    let a = -3.7 + k / 519 * 4.05
    let lg = 1.36
    for (c, amp, wdt) in peaks {
      lg = calc.max(lg, amp - calc.pow((a - c) / wdt, 2) * 0.9)
    }
    lg += 0.10 * (rv(k * 3 + 5) - 0.5)
    let xx = X(a)
    let yy = Yl(calc.max(1.1, lg))
    curve.push(P(xx, yy))
  }
  draw.line(..curve, stroke: 1.4pt + red)
  // He2 标注与箭头
  draw.content(P(X(-1.36), Yl(2.05)), text(size: 14pt)[He#sub[2]])
  draw.line(P(X(-1.42), Yl(2.0)), P(X(-1.42), Yl(1.66)), stroke: 1.3pt + black)
  draw.line(P(X(-1.42) - 4, Yl(1.76)), P(X(-1.42), Yl(1.66)), stroke: 1.3pt + black)
  draw.line(P(X(-1.42) + 4, Yl(1.76)), P(X(-1.42), Yl(1.66)), stroke: 1.3pt + black)
  draw.content(P(X(-0.38), Yl(2.02)), text(size: 14pt)[He#sub[2]])
  draw.line(P(X(-0.30), Yl(1.97)), P(X(-0.30), Yl(1.66)), stroke: 1.3pt + black)
  draw.line(P(X(-0.30) - 4, Yl(1.76)), P(X(-0.30), Yl(1.66)), stroke: 1.3pt + black)
  draw.line(P(X(-0.30) + 4, Yl(1.76)), P(X(-0.30), Yl(1.66)), stroke: 1.3pt + black)
  draw.content(P(ax1 - 70, ay0 + 34), text(size: 15pt)[(a)])

  // ============ (b) 电压扫描 ============
  let bx0 = 130
  let bx1 = 926
  let by0 = 606
  let by1 = 950
  draw.rect(P(bx0, by0), P(bx1, by1), stroke: 1.4pt + black)
  let BX(v) = bx0 + v / 2500 * (bx1 - bx0)
  let BY(s) = by1 - (s - 27) / 33 * (by1 - by0)
  // x 刻度
  for v in (0, 500, 1000, 1500, 2000, 2500) {
    draw.line(P(BX(v), by1), P(BX(v), by1 - 9), stroke: 1.0pt + black)
    draw.line(P(BX(v), by0), P(BX(v), by0 + 7), stroke: 0.8pt + black)
    draw.content(P(BX(v), by1 + 34), text(size: 11pt)[#v])
  }
  draw.content(P((bx0 + bx1) / 2, by1 + 88), text(size: 15pt)[极板电压 [V]])
  // y 刻度 30,40,50,60
  for v in (30, 40, 50, 60) {
    let yy = BY(v)
    draw.line(P(bx0, yy), P(bx0 + 10, yy), stroke: 1.0pt + black)
    draw.line(P(bx1, yy), P(bx1 - 8, yy), stroke: 0.8pt + black)
    draw.content(P(bx0 - 34, yy - 8), text(size: 11pt)[#v])
  }
  draw.content(P(42, 780), text(size: 14pt, rotate(-90deg, reflow: true)[He#super[+] Ion Signal [cts/sec]]))
  // 黑色拟合曲线（周期振荡，峰在 1000, 1560, 1980, 2320）
  let smooth = ()
  for k in range(0, 501) {
    let v = k / 500 * 2500
    let s = 40.5 - 0.0018 * v + 6.5 * calc.sin(v / 108) * calc.sin(v / 430 + 0.3) + 3.0 * calc.sin(v / 62 + 1.0)
    smooth.push(P(BX(v), BY(s)))
  }
  draw.line(..smooth, stroke: 1.5pt + black)
  // 红色噪声曲线
  let noisy = ()
  for k in range(0, 900) {
    let v = k / 899 * 2500
    let s = 39.5 - 0.0018 * v + 6.0 * calc.sin(v / 108) * calc.sin(v / 430 + 0.3) + 2.6 * calc.sin(v / 62 + 1.0)
    s += 4.0 * (rv(k * 5 + 90) - 0.5)
    noisy.push(P(BX(v), BY(calc.max(29, s))))
  }
  draw.line(..noisy, stroke: 1.2pt + red)
  draw.content(P(bx0 + 94, by0 + 62), text(size: 15pt)[ϑ = -1.4 mrad])
  draw.content(P(bx1 - 70, by0 + 34), text(size: 15pt)[(b)])
})
