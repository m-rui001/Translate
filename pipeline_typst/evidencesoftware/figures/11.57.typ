// =====================================================================
// 图 11.57 —— 回归系数（截距、频率、shift_freq）的点估计与区间
// 原图：figures/11.57.png（760×2819，裁去上方留白，保留上下两幅森林图）
// 蓝色圆点与水平区间为各模型系数；顶部浅橙色条为分组标题。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, blue

#let W = 760
#let H = 1500
#let oy = 1370
#let wcm = 9.5
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, rect, circle, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.circle, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let blu = rgb("#1e90ff")
  let peach = rgb("#f8d8b0")
  let gray = rgb("#dddddd")

  // 单幅森林图
  let chart(y0, y1, rows, leftlab, rightlab, xmin, xmax, vals) = {
    let x0 = 120
    let x1 = 748
    let X(v) = x0 + (v - xmin) / (xmax - xmin) * (x1 - x0)
    // 竖直分隔
    let n = rows.len()
    let rowh = (y1 - y0) / n
    // 标题条
    rect(x0 - 14, y0 - 54, x0 + 90, y0 - 6, fill: peach, c: black, w: 2.4)
    txt(x0 + 38, y0 - 30, [（截距）], px: 32)
    rect(x0 + 108, y0 - 54, x0 + 255, y0 - 6, fill: peach, c: black, w: 2.4)
    txt(x0 + 181, y0 - 30, leftlab, px: 32)
    rect(x0 + 274, y0 - 54, x1, y0 - 6, fill: peach, c: black, w: 2.4)
    txt((x0 + 274 + x1) / 2, y0 - 30, rightlab, px: 32)
    // 背景网格与轴
    for k in range(9) {
      let xx = x0 + k / 8 * (x1 - x0)
      draw.line(P(xx, y0 - 6), P(xx, y1), stroke: st(c: gray, w: 1.8))
    }
    draw.line(P(x0 - 16, y1), P(x1, y1), stroke: st(c: black, w: 2.6))
    for (tk, lab) in vals.at(2) {
      let xx = X(tk)
      draw.line(P(xx, y1), P(xx, y1 + 10), stroke: st(c: black, w: 2.4))
      txt(xx, y1 + 32, lab, px: 26)
    }
    // 行标签与点/区间
    for (i, row) in rows.enumerate() {
      let yy = y0 + (i + 0.5) * rowh
      txt(x0 - 26, yy, row, px: 30)
      let (v1, e1, v2, e2) = vals.at(0).at(i)
      circle(X(v1), yy, 8, fill: blu, c: blu, w: 0.5)
      draw.line(P(X(v1 - e1), yy), P(X(v1 + e1), yy), stroke: st(c: blu, w: 3.4))
      circle(X(v2), yy, 8, fill: blu, c: blu, w: 0.5)
      draw.line(P(X(v2 - e2), yy), P(X(v2 + e2), yy), stroke: st(c: blu, w: 3.4))
    }
    // 分隔竖线
    draw.line(P(x0 + 100, y0 - 54), P(x0 + 100, y1), stroke: st(c: black, w: 2.6))
    draw.line(P(x0 + 265, y0 - 54), P(x0 + 265, y1), stroke: st(c: black, w: 2.6))
  }

  // 上幅：p3..p2
  let vtop = (
    ((0.20, 0.02, 0.09, 0.12), (0.18, 0.02, 0.16, 0.10), (0.04, 0.05, 0.18, 0.17), (-0.17, 0.03, 0.09, 0.09), (-0.31, 0.04, 0.18, 0.10), (-0.57, 0.02, 0.37, 0.10)),
    (),
    ((-0.6, "-0.6"), (-0.2, "-0.2"), (0.2, "0.2"), (0.4, "0.4")),
  )
  chart(120, 780, ("p3", "p4", "p6", "p1", "p5", "p2"), [频率], [], -0.65, 0.85, vtop)

  // 下幅：p1..p2
  let vbot = (
    ((0.00, 0.03, 0.18, 0.20), (-0.05, 0.05, 0.00, 0.16), (0.02, 0.04, 0.13, 0.15), (0.00, 0.04, 0.20, 0.15), (-0.02, 0.04, 0.10, 0.14), (-0.05, 0.04, 0.44, 0.15)),
    (),
    ((-0.4, "-0.4"), (-0.2, "-0.2"), (0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4")),
  )
  chart(980, 1440, ("p1", "p3", "p6", "p5", "p4", "p2"), [shift_freq], [], -0.45, 0.55, vbot)
})
