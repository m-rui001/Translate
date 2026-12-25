// =====================================================================
// 图 13.4 —— 单宽流量 q = 1.0 m³/(s·m) 时的比能曲线（H–y）
// 原图：figures/fig13.4.png（1165×684，页眉已裁去 y<95）
// 红线：H = y（45° 直线）；蓝线：H = y + q²/(2g y²)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1165
#let Y0 = 95
#let H = 589
#let k = kit(W, H, wcm: 13.5)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let red = rgb("#e00000")
#let blue = rgb("#00008b")
#let gridc = rgb("#9a9a9a")

#let Q(x, y) = P(x, y - Y0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 绘图区：H ∈ [0,2] 对应 x 120..840；y ∈ [0,2] 对应 y 575..160
  let X(h) = 120 + h * 360
  let Y(y) = 575 - y * 207.5

  // 网格
  for i in range(0, 11) {
    let h = i * 0.2
    draw.line(Q(X(h), Y(0)), Q(X(h), Y(2)), stroke: st(gridc, 0.6pt))
    let yy = i * 0.2
    draw.line(Q(X(0), Y(yy)), Q(X(2), Y(yy)), stroke: st(gridc, 0.6pt))
  }
  draw.rect(Q(X(0), Y(2)), Q(X(2), Y(0)), stroke: st(ink, 1.2pt))

  // 刻度与标签（统一保留一位小数，避免浮点尾数过长导致刻度相互重叠）
  let ticks = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0", "1.2", "1.4", "1.6", "1.8", "2.0")
  for i in range(0, 11) {
    let h = i * 0.2
    txt(X(h), 598 - Y0, ticks.at(i), size: 11pt)
    let yy = i * 0.2
    txt(102, Y(yy) - Y0, ticks.at(i), size: 11pt, anchor: "east")
  }
  txt(480, 625 - Y0, [$H$ [m]], size: 13pt, weight: "bold")
  txt(36, Y(1.0) - Y0, [$y$ [m]], size: 13pt, weight: "bold", angle: -90deg)

  // 标题
  txt(480, 135 - Y0, [$q = 1.0 "m"^3\/(s dot "m")$], size: 13pt, weight: "bold")

  // 红线 H = y
  draw.line(Q(X(0), Y(0)), Q(X(2), Y(2)), stroke: st(red, 2.4pt))

  // 蓝线 H = y + 0.05097 / y²
  let pts = ()
  for i in range(0, 100) {
    let y = 0.16 + (2.0 - 0.16) * i / 99
    let hh = y + 0.05097 / (y * y)
    if hh <= 2.05 {
      pts.push(Q(X(hh), Y(y)))
    }
  }
  draw.line(..pts, stroke: st(blue, 2.4pt))
})
