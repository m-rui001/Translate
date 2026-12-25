// =====================================================================
// 图 10.9 —— 100 次抽样（每次 3 项）的均值与标准差（对数纵轴）
// 原图：figures/10.9.png（737×647）
// 棕色竖线：每次样本的标准差范围；红十字：样本均值；
// 蓝线：总体均值；绿线：总体标准差上下界。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 737
#let H = 647
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, rtxt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.rtxt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(18), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#b04a2a")
  let grn = rgb("#00e000")
  let top = 38
  let bot = 608
  let Y(v) = bot - calc.log(v, base: 10) * (bot - top) / 2

  // 坐标轴与对数刻度
  axes(142, bot, 722, top,
    xt: (),
    yt: ((Y(1), "1"), (Y(2), "2"), (Y(5), "5"), (Y(10), "10"), (Y(20), "20"), (Y(50), "50"), (Y(100), "100")),
    w: 2.0, tick: 10, px: 20)
  draw.line(P(142, 32), P(142, bot), stroke: st(c: ink, w: 2.0))
  // 纵轴标题（竖排）
  rtxt(42, 315, 90deg, [执行时间（十亿时钟周期）], px: 24)

  // 100 条样本标准差竖线与均值十字
  let seed = 23
  for i in range(95) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let r1 = seed / 2147483648
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let r2 = seed / 2147483648
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let r3 = seed / 2147483648
    let x = 150 + i * 6.0
    let mean = 16.5 * calc.exp(0.55 * (r1 - 0.5))
    let hi = calc.min(95, mean * (1.25 + 1.9 * r2))
    let lo = calc.max(1.02, mean / (1.15 + 2.1 * r3))
    draw.line(P(x, Y(lo)), P(x, Y(hi)), stroke: st(c: brn, w: 1.3))
    mark(x, Y(mean), kind: "plus", r: 8, c: red, w: 2.2)
  }

  // 总体均值蓝线、标准差界绿线
  draw.line(P(144, Y(16.2)), P(720, Y(16.2)), stroke: st(c: blue, w: 2.6))
  draw.line(P(144, Y(7.0)), P(720, Y(7.0)), stroke: st(c: grn, w: 2.6))
  draw.line(P(144, Y(26.7)), P(720, Y(26.7)), stroke: st(c: grn, w: 2.6))
})
