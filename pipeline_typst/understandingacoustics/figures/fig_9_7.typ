// =====================================================================
// 图 9.7 —— 热波温度幅值随归一化距离的衰减（实线为基波，虚线为二次谐波项）
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_7.png（717×681 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 717
#let Hp = 681
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)
#let x0 = 78
#let x1 = 686
#let yt = 22
#let yb = 650
#let X(v) = x0 + v / 5.0 * (x1 - x0)
#let Y(v) = yb - (v + 0.4) / 1.45 * (yb - yt)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, yt - 4), P(x0, yb), stroke: 0.8pt + luma(110))
  draw.line(P(x0, Y(0)), P(x1 + 6, Y(0)), stroke: 0.8pt + luma(110))
  // x 刻度 0..5
  for i in range(0, 6) {
    draw.line(P(X(i), Y(0)), P(X(i), Y(0) + 7), stroke: 0.6pt + luma(110))
    draw.content(P(X(i), Y(0) + 24), text(size: 11pt)[#i], anchor: "center")
  }
  // y 刻度
  for v in (-0.4, -0.2, 0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(x0, Y(v)), P(x0 + 7, Y(v)), stroke: 0.6pt + luma(110))
    let lab = if v == 0 { "0" } else if v == 1 { "1.0" } else if v == -0.4 { "-0.4" } else if v == -0.2 { "-0.2" } else if v == 0.2 { "0.2" } else if v == 0.4 { "0.4" } else if v == 0.6 { "0.6" } else { "0.8" }
    draw.content(P(x0 - 8, Y(v)), text(size: 11pt)[#lab], anchor: "east")
  }
  // 轴标题
  draw.content(P(400, 672), text(size: 12pt)[无量纲距离  $x \/ delta_kappa$], anchor: "center")
  draw.content(P(24, 330), text(size: 12pt, rotate(-90deg)[归一化温度幅值 $|T(x) \/ T_s|$]), anchor: "center")

  // 实线：基波衰减
  let f1(x) = calc.exp(-0.8 * x) * calc.cos(x)
  // 虚线：二次项（先负后回零）
  let f2(x) = -3.28 * x * x * calc.exp(-2.35 * x)
  let M = 300
  for i in range(0, M) {
    let a = 5.0 * i / M
    let b = 5.0 * (i + 1) / M
    draw.line(P(X(a), Y(f1(a))), P(X(b), Y(f1(b))), stroke: 1.4pt + ink)
    draw.line(P(X(a), Y(f2(a))), P(X(b), Y(f2(b))), stroke: (paint: ink, thickness: 1.4pt, dash: (6pt, 4pt)))
  }
})
