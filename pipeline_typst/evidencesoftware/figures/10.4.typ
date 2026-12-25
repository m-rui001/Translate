// =====================================================================
// 图 10.4 —— 三种程序在不同负载水平下的功耗
// 原图：figures/10.4.png（1232×748，裁去左侧正文，只保留绘图区）
// 红：lu；绿：sha256；蓝：排序；十字标记为实测点，折线连接。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 672
#let H = 720
#let ox = 0
#let wcm = 15.9
#let K = kit(W, H, wcm, ox: 0, oy: 0)
#let (P, L, line, rect, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(16), lang: "zh", region: "cn")

#context canvas({
  bg()
  let green = rgb("#00e000")
  // 绘图区：x 52..658 对应负载 58..101；y 650..14 对应 88..440
  let X(v) = 52 + (v - 58) * (658 - 52) / 43
  let Y(v) = 650 - (v - 88) * (650 - 14) / 352

  axes(X(60), Y(88), 658, 14,
    xt: ((X(60), "60"), (X(70), "70"), (X(80), "80"), (X(90), "90"), (X(100), "100")),
    yt: ((Y(100), "100"), (Y(150), "150"), (Y(200), "200"), (Y(250), "250"), (Y(300), "300"), (Y(350), "350"), (Y(400), "400")),
    w: 2.0, tick: 7, px: 18, xlabel: [负载水平], ylabel: [Watts])
  draw.line(P(X(60), Y(88)), P(X(60), 400), stroke: st(c: ink, w: 2.0))

  // 三组数据：逐点连接并画十字
  let lu = ((60, 279), (65, 291), (70, 305), (75, 318), (80, 326), (84, 342), (86, 395), (87, 420), (88, 424), (89, 433), (92, 420), (93, 433), (95, 434), (97, 435), (99, 436), (100, 436))
  let sha = ((61, 220), (65, 230), (70, 240), (72, 248), (74, 272), (76, 288), (78, 298), (80, 310), (84, 318), (88, 327), (90, 336), (92, 340), (95, 345), (97, 352), (100, 362))
  let sort = ((60, 232), (65, 241), (70, 250), (75, 256), (80, 262), (84, 267), (86, 280), (88, 312), (90, 336), (93, 342), (96, 345), (100, 350))

  // 图例
  rect(X(60) + 6, 552, X(60) + 34, 580, fill: red, c: black, w: 1.8)
  txt(X(60) + 62, 566, [lu], px: 19, anchor: "west")
  rect(X(60) + 6, 598, X(60) + 34, 626, fill: green, c: black, w: 1.8)
  txt(X(60) + 62, 612, [sha256], px: 19, anchor: "west")
  rect(X(60) + 6, 644, X(60) + 34, 672, fill: blue, c: black, w: 1.8)
  txt(X(60) + 62, 658, [排序], px: 19, anchor: "west")

  for (dat, c) in ((lu, red), (sha, green), (sort, blue)) {
    let pp = dat.map(p => (X(p.at(0)), Y(p.at(1))))
    line(pp, c: c, w: 2.6)
    for (x, y) in pp {
      mark(x, y, kind: "plus", r: 8.5, c: c, w: 2.4)
    }
  }
  // 原图中的离群十字标记
  mark(X(85), Y(375), kind: "plus", r: 8.5, c: red, w: 2.4)
  mark(X(84), Y(340), kind: "plus", r: 8.5, c: red, w: 2.4)
  mark(X(85), Y(262), kind: "plus", r: 8.5, c: blue, w: 2.4)
  mark(X(88), Y(260), kind: "plus", r: 8.5, c: blue, w: 2.4)
  mark(X(77), Y(272), kind: "plus", r: 8.5, c: green, w: 2.4)
  mark(X(80), Y(275), kind: "plus", r: 8.5, c: green, w: 2.4)
})
