// =====================================================================
// 图 13.35 —— 含底坎（hump）与底坡变化的明渠能量图
// 原图：figures/fig13.35.png（1149×535）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1149
#let H = 535
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let green = rgb("#1a8a1a")
#let ddot = (8pt, 3pt, 1pt, 3pt)
#let dash-pat = (7pt, 5pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 竖向分区虚线
  for xx in (128, 450, 555, 655, 860, 930) {
    draw.line(P(xx, 22), P(xx, 520), stroke: st(ink, 1.5pt, dash: dash-pat))
  }

  // 河床：左平—底坎凸起—跌落—右缓坡
  draw.line(P(25, 320), P(450, 320), stroke: st(ink, 1.8pt))
  draw.catmull(P(450, 320), P(480, 305), P(510, 292), P(540, 290),
    P(575, 300), P(610, 340), P(650, 385), P(680, 395),
    stroke: st(ink, 1.8pt), close: false)
  draw.line(P(680, 395), P(1140, 425), stroke: st(ink, 1.8pt))
  // 填充
  for x in range(35, 445, step: 26) {
    draw.line(P(x, 320), P(x + 16, 355), stroke: st(ink, 1.2pt))
    draw.line(P(x + 10, 355), P(x + 26, 320), stroke: st(ink, 1.1pt))
  }
  for i in range(0, 8) {
    let x = 460 + i * 26
    let yb = 320 - 30 * (if i <= 3 { i / 3 } else { (7 - i) / 4 })
    draw.line(P(x, yb), P(x + 14, yb + 30), stroke: st(ink, 1.2pt))
  }
  for x in range(690, 1130, step: 26) {
    let yb = 395 + (x - 680) * 30 / 460
    draw.line(P(x, yb), P(x + 16, yb + 34), stroke: st(ink, 1.2pt))
    draw.line(P(x + 10, yb + 34), P(x + 26, yb), stroke: st(ink, 1.1pt))
  }

  // EGL（红点划线）
  draw.line(P(30, 75), P(450, 95), stroke: st(red, 1.6pt, dash: ddot))
  draw.line(P(450, 95), P(930, 160), stroke: st(red, 1.6pt, dash: ddot))
  draw.line(P(930, 160), P(1140, 185), stroke: st(red, 1.6pt, dash: ddot))

  // 自由液面（蓝）
  draw.line(P(20, 125), P(450, 125), stroke: st(wblue, 2.0pt))
  draw.catmull(P(450, 125), P(500, 150), P(540, 185), P(600, 250), P(655, 300),
    stroke: st(wblue, 2.0pt))
  draw.line(P(655, 305), P(860, 305), stroke: st(wblue, 2.0pt))
  // 水跃滚波
  draw.catmull(P(880, 300), P(900, 255), P(935, 252), P(950, 285),
    stroke: st(wblue, 1.7pt))
  draw.catmull(P(890, 305), P(915, 268), P(950, 270), P(965, 295),
    stroke: st(wblue, 1.6pt))
  draw.catmull(P(900, 305), P(930, 283), P(965, 285), P(978, 300),
    stroke: st(wblue, 1.5pt))
  draw.line(P(950, 250), P(1140, 250), stroke: st(wblue, 2.0pt))

  // 红色标注
  txt(70, 45, [$J_E = J_B$], size: 12pt, fill: red)
  txt(300, 55, [$J_E < J_B$], size: 12pt, fill: red)
  txt(585, 32, [$Δ e = 0$], size: 12pt, fill: red)
  txt(590, 56, [$+ w$], size: 12pt, fill: red)
  txt(460, 78, [$H_"min"$], size: 13pt, fill: red)
  txt(800, 75, [$J_E > J_B$], size: 12pt, fill: red)
  txt(925, 95, [$Δ e_"HJ"$], size: 12pt, fill: red)
  txt(1075, 150, [$J_E = J_B$], size: 12pt, fill: red)

  // 蓝色标注
  txt(70, 125, [1.396m], size: 13pt, fill: wblue)
  txt(350, 128, [1.853m], size: 13pt, fill: wblue)
  txt(580, 165, [0.999m], size: 13pt, fill: wblue)
  txt(700, 210, [0.596m], size: 13pt, fill: wblue)
  txt(785, 300, [0.686m], size: 13pt, fill: wblue)
  txt(1030, 232, [1.396m], size: 13pt, fill: wblue)

  // 绿色分区标注
  txt(75, 500, [NC], size: 11pt, fill: green)
  txt(300, 490, [壅水], size: 10pt, fill: green)
  txt(500, 474, [临界], size: 10pt, fill: green)
  txt(500, 506, [条件], size: 10pt, fill: green)
  txt(760, 474, [超临界 /], size: 10pt, fill: green)
  txt(760, 506, [减速], size: 10pt, fill: green)
  txt(895, 500, [HJ], size: 11pt, fill: green)
  txt(1040, 500, [NC], size: 11pt, fill: green)
})
