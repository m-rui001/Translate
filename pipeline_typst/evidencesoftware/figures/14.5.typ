// =====================================================================
// 图 14.5 —— 第一个十六进制位（2,4,6,8,a,c,e）的出现百分比
// 原图：figures/14.5.png（748×740）
// 红：C 源代码；青：Google 图书；纵横轴均为线性。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 748
#let H = 740
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let redc = rgb("#e02020")
  let cyan = rgb("#10d8e0")
  let x0 = 150
  let x1 = 720
  let yb = 640
  let yt = 30
  let X(k) = x0 + (k + 0.4) / 7.3 * (x1 - x0)
  let Y(v) = yb - v / 23 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "2"), (X(2), "4"), (X(4), "6"), (X(6), "8"), (X(8), "a"), (X(10), "c"), (X(12), "e")),
    yt: ((Y(0), "0"), (Y(5), "5"), (Y(10), "10"), (Y(15), "15"), (Y(20), "20")),
    w: 3.0, tick: 12, px: 29, xlabel: [第一个十六进制位], ylabel: [出现百分比])
  // 红色：C 源代码
  let rv = (8.0, 7.5, 9.0, 6.5, 6.0, 6.0, 5.5)
  // 青色：Google 图书
  let cv = (21.0, 18.5, 6.5, 1.8, 0.5, 3.0, 1.2)
  let c2 = (2.0, 1.8, 2.0, 2.2, 1.8, 1.5, 3.8)
  // 上面板颜色仅两种（红/青）；青色以上面值为准，另补两个尾部数据点
  let rpts = ()
  let cpts = ()
  for k in range(7) {
    rpts.push((X(k * 2), Y(rv.at(k))))
    cpts.push((X(k * 2), Y(cv.at(k))))
    mark(X(k * 2), Y(rv.at(k)), kind: "plus", r: 9, c: redc, w: 3.0)
    mark(X(k * 2), Y(cv.at(k)), kind: "plus", r: 9, c: cyan, w: 3.0)
  }
  line(rpts, c: redc, w: 3.0)
  line(cpts, c: cyan, w: 3.0)
  // 图例（左上）
  rect(200, 70, 230, 96, fill: redc, c: black, w: 2.2)
  txt(242, 83, [C 源代码], px: 29, anchor: "west")
  rect(200, 116, 230, 142, fill: cyan, c: black, w: 2.2)
  txt(242, 129, [Google 图书], px: 29, anchor: "west")
})
