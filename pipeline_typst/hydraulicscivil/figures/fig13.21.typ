// =====================================================================
// 图 13.21 —— 明渠能量线（EGL 红点划线）、水面线（蓝）与坡降 J_E、J_WS、J_B
// 原图：figures/fig13.21.png（852×475）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 852
#let H = 475
#let k = kit(W, H, wcm: 13.5)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let ddot = (8pt, 3pt, 1pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平参考虚线（顶部）与底部虚线
  draw.line(P(122, 22), P(720, 22), stroke: st(ink, 1.3pt, dash: (4pt, 4pt)))
  draw.line(P(122, 400), P(720, 400), stroke: st(ink, 1.3pt, dash: (4pt, 4pt)))

  // 左右过流断面竖线
  draw.line(P(122, 40), P(122, 400), stroke: st(ink, 1.6pt))
  draw.line(P(720, 40), P(720, 400), stroke: st(ink, 1.6pt))

  // 渠底与填充
  draw.line(P(122, 285), P(720, 398), stroke: st(ink, 1.8pt))
  for x in range(130, 715, step: 30) {
    let yb = 285 + (x - 122) * 113 / 598
    draw.line(P(x, yb), P(x + 12, yb + 36), stroke: st(ink, 1.1pt))
    draw.line(P(x + 16, yb + 4), P(x + 42, yb), stroke: st(ink, 1.1pt))
  }

  // EGL（红点划线）与自由液面（蓝）
  draw.line(P(122, 40), P(720, 125), stroke: st(red, 1.6pt, dash: ddot))
  draw.line(P(122, 68), P(720, 175), stroke: st(wblue, 1.8pt))
  // 水位符号
  draw.line(P(200, 68), P(220, 92), stroke: st(wblue, 1.4pt))
  draw.line(P(240, 68), P(220, 92), stroke: st(wblue, 1.4pt))
  draw.line(P(200, 68), P(240, 68), stroke: st(wblue, 1.4pt))
  draw.line(P(204, 98), P(236, 98), stroke: st(wblue, 1.4pt))
  draw.line(P(210, 104), P(230, 104), stroke: st(wblue, 1.4pt))

  // 能量坡降 J_E、水面坡降 J_WS、底坡 J_B
  arr((380, 48), (560, 82), col: red, t: 2.0pt, scale: 0.75)
  txt(575, 78, [$J_E$], size: 16pt, fill: red)
  arr((380, 150), (560, 182), col: wblue, t: 2.0pt, scale: 0.75)
  txt(575, 182, [$J_"WS"$], size: 16pt, fill: wblue)
  arr((380, 310), (560, 342), t: 2.0pt, scale: 0.75)
  txt(575, 340, [$J_B$], size: 16pt)

  // 断面标注
  txt(35, 55, [$v_1^2\/(2g)$], size: 14pt)
  txt(740, 152, [$v_r^2\/(2g)$], size: 14pt)
  txt(120, 205, [$y_1$], size: 15pt)
  txt(720, 335, [$y_r$], size: 15pt)
  txt(745, 52, [$Δ e$], size: 15pt)

  // 左端 Δz
  draw.line(P(70, 285), P(70, 400), stroke: st(ink, 1.4pt))
  draw.line(P(60, 295), P(80, 281), stroke: st(ink, 1.4pt))
  draw.line(P(60, 408), P(80, 394), stroke: st(ink, 1.4pt))
  txt(55, 350, [$Δ z$], size: 15pt)
})
