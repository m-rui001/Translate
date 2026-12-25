// =====================================================================
// 图 13.12 —— 排序算法性能（上）与 SPEC2008 整数基准变化（下）
// 原图：figures/13.12.png（751×1479）
// 上：分钟排序（红）与分布排序（青）已排序键数 vs 年份（对数纵轴）；
// 下：SPEC2008 int 测量分数随测量日期的变化。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 751
#let H = 1479
#let wcm = 11.6
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(28), lang: "zh", region: "cn")

#context canvas({
  bg()
  let redc = rgb("#e01818")
  let cyan = rgb("#10d8e0")
  // 上面板
  let x0 = 140
  let x1 = 720
  let yb1 = 360
  let yt1 = 30
  let X1(v) = x0 + (v - 1995) / 17 * (x1 - x0)
  let Y1(v) = yb1 - (calc.log(v, base: 10)) / 3.2 * (yb1 - yt1)
  axes(x0, yb1, x1, yt1,
    xt: ((X1(1995), "1995"), (X1(2000), "2000"), (X1(2005), "2005"), (X1(2010), "2010")),
    yt: ((Y1(1), "1"), (Y1(5), "5"), (Y1(10), "10"), (Y1(50), "50"), (Y1(100), "100"), (Y1(500), "500"), (Y1(1000), "1000")),
    w: 2.8, tick: 10, px: 26, xlabel: [年份], ylabel: [已排序键数])
  let r_pts = ((1997, 1), (1999, 5), (2001, 11), (2005, 35), (2008, 40), (2009, 200), (2011, 1000))
  let c_pts = ((1998, 2), (2000, 6), (2002, 15), (2006, 60), (2009, 250), (2011, 400), (2012, 350))
  line(r_pts.map(p => (X1(p.at(0)), Y1(p.at(1)))), c: redc, w: 2.8)
  line(c_pts.map(p => (X1(p.at(0)), Y1(p.at(1)))), c: cyan, w: 2.8)
  for (xv, yv) in r_pts { mark(X1(xv), Y1(yv), kind: "plus", r: 7, c: redc, w: 2.4) }
  for (xv, yv) in c_pts { mark(X1(xv), Y1(yv), kind: "plus", r: 7, c: cyan, w: 2.4) }
  // 图例
  rect(x0 + 6, yt1 + 6, x0 + 30, yt1 + 26, fill: redc, c: black, w: 1.8)
  txt(x0 + 40, yt1 + 16, [分钟排序], px: 24, anchor: "west")
  rect(x0 + 6, yt1 + 34, x0 + 30, yt1 + 54, fill: cyan, c: black, w: 1.8)
  txt(x0 + 40, yt1 + 44, [分布排序], px: 24, anchor: "west")

  // 下面板
  let yb2 = 1380
  let yt2 = 780
  let X2(v) = x0 + (v - 2006) / 9 * (x1 - x0)
  let Y2(v) = yb2 - (v - 5) / 70 * (yb2 - yt2)
  axes(x0, yb2, x1, yt2,
    xt: ((X2(2006), "2006"), (X2(2008), "2008"), (X2(2010), "2010"), (X2(2012), "2012"), (X2(2014), "2014")),
    yt: ((Y2(10), "10"), (Y2(20), "20"), (Y2(30), "30"), (Y2(40), "40"), (Y2(50), "50"), (Y2(60), "60")),
    w: 2.8, tick: 10, px: 26, xlabel: [测量日期], ylabel: [SPEC2008 int])
  // 青色散点云
  for i in range(420) {
    let t = 2006.5 + i / 419 * 7.6
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.3) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 2.7) * 12345.678)
    let trend = 9 + (t - 2006) * 7.2 - 0.35 * calc.pow(t - 2010.5, 2)
    let v = trend + 16 * (calc.abs(r1) - 0.55) + 8 * (calc.abs(r2) - 0.5)
    mark(X2(t), Y2(calc.max(6, calc.min(68, v))), kind: "plus", r: 5.5, c: cyan, w: 1.6)
  }
  // 黑色平滑趋势线
  let tp = ()
  for i in range(30) {
    let t = 2006 + i / 29 * 8
    let v = 9 + (t - 2006) * 6.4 - 0.3 * calc.pow(t - 2010.5, 2)
    tp.push((X2(t), Y2(v)))
  }
  line(tp, c: ink, w: 3.0)
})
