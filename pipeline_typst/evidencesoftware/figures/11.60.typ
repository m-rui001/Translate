// =====================================================================
// 图 11.60 —— 一周内整数小时提交率的时间序列分解
// 原图：figures/11.60.png（758×760）
// 四个纵向面板：数据、季节性、趋势、余数（stl 分解）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 758
#let H = 760
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, rtxt, axes, smooth, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.rtxt, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(24), lang: "zh", region: "cn")

#context canvas({
  bg()
  let oc = rgb("#d06050")
  let x0 = 128
  let x1 = 704
  let X(v) = x0 + v / 7.1 * (x1 - x0)
  let panels = (
    (18, 178, [数据], ((0, "1000"), (1, "3000")), 3500),
    (188, 348, [季节性], ((0, "0"), (1, "1000")), 0),
    (358, 520, [趋势], ((0, "600"), (0.5, "1200"), (1, "1800")), 0),
    (530, 690, [余数], ((0, "-1000"), (0.5, "0"), (1, "1000")), 0),
  )
  // 四个面板手绘
  // 1 数据
  draw.line(P(x0, 178), P(x1, 178), stroke: st(c: ink, w: 2.2))
  draw.line(P(x0, 178), P(x0, 18), stroke: st(c: ink, w: 2.2))
  rtxt(54, 98, 90deg, [数据], px: 26)
  txt(x0 - 8, 170, [1000], px: 22, anchor: "east")
  txt(x0 - 8, 100, [3000], px: 22, anchor: "east")
  let dp = ()
  for i in range(141) {
    let t = i / 140 * 7.1
    let v = 1500 + 800 * calc.sin(t * 4.9 + 0.4) + 430 * calc.sin(t * 9.8 + 1.0) + 250 * calc.sin(t * 14.7)
    if t > 5.6 { v *= 0.45 + 0.1 * calc.sin(t * 11) }
    dp.push((X(t), 178 - (v - 150) / 3400 * 152))
  }
  line(dp, c: oc, w: 2.4)

  // 2 季节性
  draw.line(P(x0, 348), P(x1, 348), stroke: st(c: ink, w: 2.2))
  draw.line(P(x0, 348), P(x0, 188), stroke: st(c: ink, w: 2.2))
  rtxt(54, 268, 90deg, [季节性], px: 26)
  txt(x0 - 8, 340, [-1000], px: 22, anchor: "east")
  txt(x0 - 8, 268, [0], px: 22, anchor: "east")
  txt(x1 + 8, 200, [1000], px: 22, anchor: "west")
  let sp = ()
  for i in range(141) {
    let t = i / 140 * 7.1
    let v = 650 * calc.sin(t * 5.35 + 0.5) + 230 * calc.sin(t * 10.7 + 0.3) + 120 * calc.sin(t * 16.05)
    sp.push((X(t), 268 - v / 1000 * 76))
  }
  line(sp, c: oc, w: 2.2)

  // 3 趋势
  draw.line(P(x0, 520), P(x1, 520), stroke: st(c: ink, w: 2.2))
  draw.line(P(x0, 520), P(x0, 358), stroke: st(c: ink, w: 2.2))
  rtxt(54, 440, 90deg, [趋势], px: 26)
  txt(x0 - 8, 512, [600], px: 22, anchor: "east")
  txt(x0 - 8, 436, [1200], px: 22, anchor: "east")
  txt(x0 - 8, 368, [1800], px: 22, anchor: "east")
  let tp = ((0, 1460), (0.6, 1720), (1.6, 1860), (2.6, 1830), (3.6, 1860), (4.4, 1800), (5.0, 1500), (5.5, 980), (6.0, 800), (6.5, 880), (7.1, 620))
  line(smooth(tp.map(p => (X(p.at(0)), 520 - (p.at(1) - 500) / 1450 * 156)), sub: 8), c: oc, w: 2.4)

  // 4 余数
  draw.line(P(x0, 610), P(x1, 610), stroke: st(c: ink, w: 2.2))
  draw.line(P(x0, 690), P(x0, 530), stroke: st(c: ink, w: 2.2))
  rtxt(54, 610, 90deg, [余数], px: 26)
  txt(x1 + 8, 548, [1000], px: 22, anchor: "west")
  txt(x1 + 8, 610, [0], px: 22, anchor: "west")
  txt(x1 + 8, 672, [-1000], px: 22, anchor: "west")
  let seed = 43
  for i in range(150) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let r = seed / 2147483648
    let v = (r - 0.5) * 900
    if r > 0.93 { v = 700 + r * 400 }
    if r < 0.08 { v = -700 - r * 1500 }
    draw.line(P(X(i / 150 * 7.1), 610), P(X(i / 150 * 7.1), 610 - v / 1000 * 74), stroke: st(c: oc, w: 1.4))
  }

  // x 轴
  for k in range(8) {
    txt(X(k), 736, str(k), px: 24)
  }
  txt((x0 + x1) / 2, 744, [时间], px: 28)
})
