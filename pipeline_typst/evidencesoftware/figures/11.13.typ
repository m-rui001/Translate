// =====================================================================
// 图 11.13 —— 回归模型诊断：Cook 距离、学生化残差、p 值、杠杆值
// 原图：figures/11.13.png（748×740）
// 四幅纵向堆叠，共用索引横轴 0–30；青色 + 为各观测，红字/红线
// 标出第 25、27、28、29 号高影响观测。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 748
#let H = 740
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, rtxt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.rtxt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(18), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00e8f8")
  let x0 = 72
  let x1 = 720
  let X(v) = x0 + v / 30 * (x1 - x0)

  // 面板 1：Cook 距离
  let yb = 152
  let Y1(v) = yb - v / 0.32 * 128
  axes(x0, yb, x1, 20,
    xt: (), yt: ((Y1(0.0), "0.0"), (Y1(0.1), "0.1"), (Y1(0.2), "0.2"), (Y1(0.3), "0.3")),
    w: 1.8, tick: 6, px: 17)
  rtxt(42, 86, 90deg, [Cook距离], px: 20)
  for i in range(1, 30) {
    let v = if i == 25 { 0.09 } else if i == 28 { 0.27 } else if i == 29 { 0.23 } else { 0.012 + 0.012 * calc.abs(calc.sin(i * 1.7)) }
    draw.line(P(X(i), yb), P(X(i), Y1(v)), stroke: st(c: cyan, w: 1.6))
    mark(X(i), Y1(v), kind: "plus", r: 4.5, c: cyan, w: 1.8)
  }
  txt(X(25), Y1(0.30), [25], px: 17, c: red)
  txt(X(28), Y1(0.31), [27], px: 17, c: red)
  txt(X(28.9), Y1(0.31), [28], px: 17, c: red)

  // 面板 2：学生化残差
  let yb2 = 322
  let Y2(v) = yb2 - (v + 1.5) / 5.2 * 150
  axes(x0, yb2, x1, 172,
    xt: (), yt: ((Y2(0), "0"), (Y2(1), "1"), (Y2(2), "2"), (Y2(3), "3")),
    w: 1.8, tick: 6, px: 17)
  draw.line(P(x0, Y2(0)), P(x1, Y2(0)), stroke: st(c: ink, w: 1.4, dash: "dashed"))
  rtxt(42, 250, 90deg, [学生化残差], px: 20)
  for i in range(1, 30) {
    let v = if i == 13 { 1.8 } else if i == 25 { 3.4 } else if i == 28 { 3.6 } else { 0.35 * calc.sin(i * 1.9) }
    draw.line(P(X(i), yb2), P(X(i), Y2(v)), stroke: st(c: cyan, w: 1.6))
    mark(X(i), Y2(v), kind: "plus", r: 4.5, c: cyan, w: 1.8)
  }
  txt(X(25), Y2(3.5), [25], px: 17, c: red)
  txt(X(27.5), Y2(3.6), [27], px: 17, c: red)
  txt(X(28), Y2(-1.3), [28], px: 17, c: red)

  // 面板 3：p 值
  let yb3 = 494
  let Y3(v) = yb3 - v * 155
  axes(x0, yb3, x1, 338,
    xt: (), yt: ((Y3(0.0), "0.0"), (Y3(0.2), "0.2"), (Y3(0.4), "0.4"), (Y3(0.6), "0.6"), (Y3(0.8), "0.8"), (Y3(1.0), "1.0")),
    w: 1.8, tick: 6, px: 17)
  rtxt(42, 420, 90deg, [Bonferroni p 值], px: 20)
  for i in range(1, 30) {
    let v = if i == 25 or i == 27 { 0.005 } else { 0.99 }
    draw.line(P(X(i), yb3), P(X(i), Y3(v)), stroke: st(c: cyan, w: 1.6))
    mark(X(i), Y3(v), kind: "plus", r: 4.5, c: cyan, w: 1.8)
  }
  txt(X(25), Y3(0.14), [25], px: 17, c: red)
  txt(X(27), Y3(0.14), [27], px: 17, c: red)

  // 面板 4：杠杆值
  let yb4 = 688
  let Y4(v) = yb4 - v / 0.32 * 155
  axes(x0, yb4, x1, 520,
    xt: ((X(0), "0"), (X(5), "5"), (X(10), "10"), (X(15), "15"), (X(20), "20"), (X(25), "25"), (X(30), "30")),
    yt: ((Y4(0.05), "0.05"), (Y4(0.10), "0.10"), (Y4(0.20), "0.20")),
    w: 1.8, tick: 6, px: 17, xlabel: [索引], lx: 380)
  rtxt(42, 620, 90deg, [杠杆值], px: 20)
  for i in range(1, 30) {
    let v = 0.025 + 0.000085 * i * i + (if i >= 27 { 0.02 * (i - 26) } else { 0 })
    draw.line(P(X(i), yb4), P(X(i), Y4(v)), stroke: st(c: cyan, w: 1.6))
    mark(X(i), Y4(v), kind: "plus", r: 4.5, c: cyan, w: 1.8)
  }
  txt(X(25), Y4(0.147), [25], px: 17, c: red)
  txt(X(27), Y4(0.147), [27], px: 17, c: red)
  txt(X(28.6), Y4(0.30), [28], px: 17, c: red)
  txt(X(29.8), Y4(0.30), [29], px: 17, c: red)
})
