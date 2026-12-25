// =====================================================================
// 图 11.41 —— 处理器速度、内存频率、内存速率与 SPEC2006 的残差关系
// 原图：figures/11.41.png（758×1682，裁剪顶部留白，保留三幅面板）
// 棕色空心圆为观测；品红线为 loess；蓝色虚线为线性趋势；灰色网格。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, blue

#let W = 758
#let H = 1430
#let oy = 250
#let wcm = 10.5
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, circle, txt, axes, smooth, bg, st) = (K.P, K.L, K.line, K.circle, K.txt, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(22), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c07060")
  let mag = rgb("#df00df")
  let gray = rgb("#cccccc")

  // 三个面板：(y0, y1, x0, x1, xmin, xmax, vmin, vmax, xticks, xlabel)
  let panels = (
    (490, 60, 90, 744, 1500, 4900, -15, 20, ((1500, "1500"), (2000, "2000"), (2500, "2500"), (3000, "3000"), (3500, "3500"), (4000, "4000"), (4500, "4500")), "Processor.MHz"),
    (960, 520, 90, 744, 700, 1900, -15, 12, ((800, "800"), (1000, "1000"), (1200, "1200"), (1400, "1400"), (1600, "1600"), (1800, "1800")), "内存频率"),
    (1390, 960, 90, 744, 3000, 17500, -20, 15, ((4000, "4000"), (8000, "8000"), (12000, "12000"), (16000, "16000")), "mem_rate"),
  )

  for (pi, (yb, yt, x0, x1, xmin, xmax, vmin, vmax, xt, xlab)) in panels.enumerate() {
    let X(v) = x0 + (v - xmin) / (xmax - xmin) * (x1 - x0)
    let Y(v) = yb - (v - vmin) / (vmax - vmin) * (yb - yt)
    // 网格
    for (tk, _) in xt {
      draw.line(P(X(tk), yt), P(X(tk), yb), stroke: st(c: gray, w: 1.6))
    }
    let step = 5
    let starty = if pi == 1 { -10 } else if pi == 2 { -20 } else { -10 }
    for kk in range(0, 9) {
      let yv = starty + kk * 5
      if yv >= vmin and yv <= vmax {
        draw.line(P(x0, Y(yv)), P(x1, Y(yv)), stroke: st(c: gray, w: 1.6))
      }
    }
    axes(x0, yb, x1, yt,
      xt: xt.map(p => (X(p.at(0)), p.at(1))),
      yt: (),
      w: 2.4, tick: 9, px: 22, xlabel: xlab)
    // y 轴刻度标签
    let yts = if pi == 0 { (-15, -10, -5, 0, 5, 10, 15, 20) } else if pi == 1 { (-15, -10, -5, 0, 5, 10) } else { (-20, -10, 0, 10) }
    for yv in yts {
      draw.line(P(x0, Y(yv)), P(x0 - 8, Y(yv)), stroke: st(c: black, w: 2.0))
      txt(x0 - 12, Y(yv), str(yv), px: 21, anchor: "east")
    }
    // 数据点与拟合线
    if pi == 0 {
      let seed = 17
      for i in range(330) {
        seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
        let xv = 1600 + seed / 2147483648 * 3200
        seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
        let yv = -7 + 0.0075 * (xv - 1500) + (seed / 2147483648 - 0.5) * 14
        if i > 320 { xv = 4150 + (i - 320) * 120; yv = 18 }
        circle(X(xv), Y(calc.max(-14, calc.min(19, yv))), 6.5, fill: white, c: brn, w: 2.0)
      }
      let lp = ((1550, -7), (2000, -3), (2500, 0.5), (3000, 4), (3500, 6.5), (4000, 8.5), (4500, 10.5), (4900, 13))
      line(smooth(lp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: mag, w: 3.0)
      line(((X(1500), Y(-5.6)), (X(4900), Y(19.0))), c: blue, w: 2.8, dash: "dashed")
    } else if pi == 1 {
      let cols = (720, 800, 1050, 1330, 1600, 1860)
      let seed = 23
      for (ci, cx) in cols.enumerate() {
        for i in range(30) {
          seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
          let yv = -10 + seed / 2147483648 * 15
          circle(X(cx + 12), Y(calc.max(-14, calc.min(11, yv))), 6.0, fill: white, c: brn, w: 2.0)
        }
      }
      let lp = ((700, -8), (800, -5), (950, -2), (1050, -1), (1100, -3), (1180, 0), (1300, 4), (1400, 3.5), (1600, 2), (1860, 0.6))
      line(smooth(lp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: mag, w: 3.0)
      line(((X(700), Y(-7.2)), (X(1900), Y(10.5))), c: blue, w: 2.8, dash: "dashed")
    } else {
      let cols = (3300, 4200, 5500, 6600, 8500, 10500, 13000, 15000, 16800)
      let seed = 29
      for (ci, cx) in cols.enumerate() {
        for i in range(26) {
          seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
          let yv = -20 + seed / 2147483648 * 32
          circle(X(cx + 60), Y(calc.max(-19, calc.min(14, yv))), 6.2, fill: white, c: brn, w: 2.0)
        }
      }
      let lp = ((3300, -18), (5000, -14), (7000, -8), (9000, -3), (11000, 2), (12600, 7), (14500, 6.5), (16800, 5))
      line(smooth(lp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: mag, w: 3.0)
      line(((X(3000), Y(-18)), (X(17500), Y(14))), c: blue, w: 2.8, dash: "dashed")
    }
  }
})
