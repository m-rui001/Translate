// =====================================================================
// 图 12.7 —— 阀门周期性启闭引起的测压管水头 h_p(t) 方波
// 原图：figures/fig12.7.png（801×571，顶部残留前图标题已裁去 y<20）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 801
#let Y0 = 20
#let H = 551
#let k = kit(W, H, wcm: 12.5)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 原图坐标（y 减去 Y0）
#let Q(x, y) = P(x, y - Y0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 绘图区边框
  draw.rect(Q(120, 35), Q(765, 460), stroke: st(ink, 1.0pt))

  // x 轴刻度 t = 0..70（x = 123 + 9.15 t）
  let X(t) = 123 + t * 9.15
  for t in range(0, 71, step: 10) {
    draw.line(Q(X(t), 460), Q(X(t), 466), stroke: st(ink, 1.0pt))
    txt(X(t), 480 - Y0, str(t), size: 12pt)
  }
  txt(442, 495 - Y0, [t  [s]], size: 13pt)

  // y 轴刻度 h_p = 280..400（y = 445 − (h_p−280)*3.417）
  let Y(hp) = 445 - (hp - 280) * 3.417
  for hp in range(280, 401, step: 20) {
    draw.line(Q(120, Y(hp)), Q(114, Y(hp)), stroke: st(ink, 1.0pt))
    txt(85, Y(hp) - Y0, str(hp), size: 12pt)
  }
  draw.content(Q(48, 230), anchor: "center",
    rotate(-90deg, reflow: true, text(size: 13pt)[$h_p$  [m]]))

  // 方波：高值 388，低值 283，周期 20 s，半周期 10 s
  let hi = Y(388)
  let lo = Y(283)
  let pts = (
    (X(0), hi), (X(10), hi), (X(10), lo), (X(20), lo),
    (X(20), hi), (X(30), hi), (X(30), lo), (X(40), lo),
    (X(40), hi), (X(50), hi), (X(50), lo), (X(60), lo),
    (X(60), hi), (X(68), hi),
  )
  for p in pts {
    draw.line(Q(p.at(0), p.at(1)), Q(p.at(0), p.at(1)), stroke: none)
  }
  draw.line(..pts.map(p => Q(p.at(0), p.at(1))), stroke: st(ink, 2.0pt))
})
