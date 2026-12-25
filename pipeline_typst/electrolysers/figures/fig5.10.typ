// 图 5.10：水饱和度 s(x) = (4 j/J_c (1 − x/L))^(1/4) 在不同 j/J_c 下的分布。
// 横轴 x 从催化剂层（CL，x = 0）到气体流道（Channel，x = L），
// 边界条件 s(x = L) = 0 与低渗透率导致 s 在接近流道处陡降。原图 887 × 869 px
#set page(width: 10cm, height: 10 * 869 / 887 * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans", "Noto Sans SC"), size: 18pt, lang: "zh", region: "cn")
#set math.equation(numbering: none)
#show math.equation: set text(font: "DejaVu Sans")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 887
#let H = 869
#let CW = 10
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-gray = rgb("#cccccc")
#let c-lb = rgb("#bcd6ed")
#let c-orange = rgb("#f4b68b")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 坐标框 ============
  let x0 = 148.5
  let x1 = 831.5
  let y0 = 733
  let y1 = 78.5
  draw.rect(P(x0, y1), P(x1, y0), fill: none, stroke: 1.3pt + c-ink)

  // 纵轴刻度：0.1 次刻度 / 0.2 主刻度（向内）
  for k in range(0, 11) {
    let y = y0 - (y0 - y1) * k / 10
    let len = if calc.rem(k, 2) == 0 { 14 } else { 7 }
    draw.line(P(x0, y), P(x0 + len, y), stroke: 1.0pt + c-ink)
  }
  // 横轴刻度：把 0..L 分成 8 段
  for k in range(0, 9) {
    let x = x0 + (x1 - x0) * k / 8
    draw.line(P(x, y0), P(x, y0 - 10), stroke: 1.0pt + c-ink)
  }

  // ============ 三条水饱和度曲线 ============
  // 灰色：j/J_c = 10^-1
  let g1 = ((150, 204), (200, 218), (300, 250), (400, 286), (500, 322), (600, 365),
    (700, 425), (760, 475), (790, 505), (810, 530), (820, 560), (826, 600),
    (829, 650), (830, 731))
  draw.line(..g1.map(((x, y)) => P(x, y)), stroke: 2.6pt + c-gray)
  // 浅蓝：j/J_c = 10^-2
  let g2 = ((150, 448), (300, 464), (450, 487), (600, 520), (700, 552), (760, 581),
    (790, 604), (810, 634), (818, 665), (822, 700), (824, 731))
  draw.line(..g2.map(((x, y)) => P(x, y)), stroke: 2.6pt + c-lb)
  // 橙色：j/J_c = 10^-3
  let g3 = ((150, 588), (300, 598), (450, 610), (600, 628), (700, 645), (760, 662),
    (790, 674), (810, 686), (818, 698), (820, 705))
  draw.line(..g3.map(((x, y)) => P(x, y)), stroke: 2.6pt + c-orange)

  // ============ 公式标注 ============
  draw.content(P(598, 245), text(size: 18pt)[$j \/ J_c = 10^(-1)$], anchor: "center")
  draw.content(P(468, 418), text(size: 18pt)[$j \/ J_c = 10^(-2)$], anchor: "center")
  draw.content(P(392, 658), text(size: 18pt)[$j \/ J_c = 10^(-3)$], anchor: "center")

  // ============ 轴标题与端点标注 ============
  draw.content(P(211, 52), text(size: 18pt)[CL], anchor: "center")
  draw.content(P(755, 52), text(size: 18pt)[流道], anchor: "center")
  draw.content(P(48, 385), text(size: 18pt)[$s$], anchor: "center")
  draw.content(P(99, 50), text(size: 18pt)[$1$], anchor: "center")
  draw.content(P(99, 757), text(size: 18pt)[$0$], anchor: "center")
  draw.content(P(148, 805), text(size: 18pt)[$0$], anchor: "center")
  draw.content(P(831, 810), text(size: 18pt)[$L$], anchor: "center")
  // x 轴标题与向右箭头
  draw.content(P(488, 820), text(size: 18pt)[$x$], anchor: "center")
  draw.line(P(405, 798), P(583, 798), stroke: 2.0pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.4)))
})
