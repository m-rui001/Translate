// 图 2.2：随机行走轨迹示意：上图为无外场（A→B 的随机折线路径），
// 下图在恒力 F 作用下漂移（A→B 的折线路径整体向力方向偏移）。原图 713 × 490 px
#set page(width: 10cm, height: 10 * 490 / 713 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 713
#let H = 490
#let CW = 10
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue = rgb("#bcd6ed")

// 浅蓝粗箭头（随机行走步长）
#let _step(a, b) = {
  draw.line(a, b, stroke: 3.2pt + c-blue,
    mark: (end: (symbol: "stealth", fill: c-blue, scale: 1.3)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 上图：无外力时的随机行走 A→B ----------
  _step(P(131, 157), P(266, 25))
  _step(P(268, 27), P(276, 225))
  _step(P(276, 224), P(342, 163))
  _step(P(342, 163), P(141, 42))
  _step(P(141, 42), P(62, 120))
  _step(P(62, 120), P(341, 44))
  _step(P(341, 44), P(203, 157))
  draw.content(P(132, 189), text(size: 18pt)[A], anchor: "center")
  draw.content(P(199, 189), text(size: 18pt)[B], anchor: "center")

  // ---------- 下图：恒力 F 下的漂移 ----------
  // 黑色力箭头
  draw.line(P(21, 318), P(155, 318), stroke: 3.2pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.3)))
  draw.content(P(80, 282), text(size: 18pt)[$F$], anchor: "center")
  // 路径 A→B
  _step(P(110, 399), P(321, 269))
  _step(P(319, 272), P(380, 465))
  _step(P(378, 464), P(478, 393))
  _step(P(477, 393), P(363, 335))
  _step(P(365, 335), P(322, 373))
  _step(P(320, 376), P(670, 282))
  _step(P(671, 283), P(592, 356))
  draw.content(P(59, 415), text(size: 18pt)[A], anchor: "center")
  draw.content(P(580, 394), text(size: 18pt)[B], anchor: "center")
})
