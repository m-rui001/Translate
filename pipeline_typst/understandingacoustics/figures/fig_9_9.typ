// =====================================================================
// 图 9.9 —— 空气热物理参数表（Gas: air, 295.65 K, 1.0133E+05 Pa）
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_9.png（1118×92 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1118
#let Hp = 92
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.6pt, lang: "en")

#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)
  // 浅米色数据区背景
  draw.rect(P(0, 0), P(Wp, Hp), fill: rgb("#fbf8ec"), stroke: none)

  let mono(body) = text(font: ("Consolas", "Courier New"), size: 7.2pt, body)
  // 第一行
  draw.content(P(46, 16), mono[Gas: air, 295.65 K, 1.0133E+05 Pa], anchor: "west")
  // 表头
  draw.content(P(116, 36), mono[gamma        a(m/s)      rho(kg/m^3)   cp(J/kg-K)    beta(1/K)      k(W/m-K)    Prandtl    mu(kg/m-s)], anchor: "west")
  // 数值
  draw.content(P(110, 56), mono[  1.4000       344.70       1.1940       1004.7      3.3824E-03     2.5901E-02   0.70804   1.8253E-05], anchor: "west")
  // 底部频散参数
  draw.content(P(46, 80), mono[Frequency=  241.73    Hz, delta_nu=  1.4188E-04 m, delta_kappa=  1.6862E-04 m], anchor: "west")
})
