// =====================================================================
// 图 10.12 —— 均值/标准差差异对两总体重叠与 α、β 的影响
// 原图：figures/10.12.png（773×1354）
// 三幅自上而下：仅均值不同、均值与标准差均不同、仅标准差不同。
// 红曲线 X，绿曲线 Y，蓝竖线为判别阈值；青色区域为 β，
// 粉红区域为 α。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 773
#let H = 1354
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, bg, st) = (K.P, K.L, K.line, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(28), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")
  let teal = rgb("#33b3a6")
  let pink = rgb("#e58a8a")
  let axis-gray = rgb("#999999")

  // 单幅：基线 y0，绘图区高度 h；两正态参数（均值、标准差）
  let panel(y0, h, m1, s1, m2, s2, thr, xticks) = {
    let xl = 20
    let xr = 760
    let X(v) = xl + (v - 2) / 5.4 * (xr - xl)
    // 轴
    draw.line(P(xl, y0), P(xr, y0), stroke: st(c: axis-gray, w: 2.2))
    for tk in xticks {
      let xp = X(tk)
      draw.line(P(xp, y0), P(xp, y0 + 8), stroke: st(c: axis-gray, w: 2.2))
      txt(xp, y0 + 26, str(tk), px: 26, c: axis-gray)
    }
    let f1(v) = calc.exp(-0.5 * calc.pow((v - m1) / s1, 2))
    let f2(v) = calc.exp(-0.5 * calc.pow((v - m2) / s2, 2))
    let fmax(v) = calc.max(f1(v), f2(v))

    // 阴影：左侧（阈值以左）为 β 青色，右侧为 α 粉红
    let left = ()
    let right = ()
    let i = 0
    let v = 2.0
    while v <= thr + 0.0001 {
      left.push((X(v), y0 - h * fmax(v)))
      v += 0.04
    }
    left.push((X(thr), y0))
    left.push((X(2.0), y0))
    line(left, close: true, fill: teal, c: teal, w: 0.2)

    v = thr
    right.push((X(thr), y0))
    while v <= 7.4 {
      right.push((X(v), y0 - h * fmax(v)))
      v += 0.04
    }
    right.push((X(7.4), y0))
    line(right, close: true, fill: pink, c: pink, w: 0.2)

    // 两条密度曲线
    let c1 = ()
    let c2 = ()
    for k in range(141) {
      let vv = 2.0 + k / 140 * 5.4
      c1.push((X(vv), y0 - h * f1(vv)))
      c2.push((X(vv), y0 - h * f2(vv)))
    }
    line(c1, c: red, w: 2.6)
    line(c2, c: grn, w: 2.6)
    // 阈值蓝线
    draw.line(P(X(thr), y0), P(X(thr), y0 - h * 0.98), stroke: st(c: rgb("#0000ff"), w: 2.8))
    // 标签 X、Y、α、β
    txt(X(m1) + (if m1 < thr { -6 } else { 6 }), y0 - h - 18, [X], px: 32)
    txt(X(m2) + (if m2 > thr { 20 } else { -4 }), y0 - h - 18, [Y], px: 32)
    txt(X(7.05), y0 - h * 0.22, [α], px: 34)
    txt(X(if s1 > 0.8 { 3.55 } else { 3.8 }), y0 - h * 0.16, [β], px: 34)
  }

  panel(440, 390, 4.0, 0.68, 6.1, 0.68, 5.6, (2, 3, 4, 5, 6, 7))
  panel(880, 390, 4.05, 0.68, 4.95, 0.98, 5.6, (2, 3, 4, 5, 6, 7))
  panel(1300, 390, 4.02, 0.25, 4.42, 0.30, 4.34, (2, 3, 4, 5, 6, 7))
})
