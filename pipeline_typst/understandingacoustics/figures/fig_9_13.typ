// =====================================================================
// 图 9.13 —— 以速度 v_s(t)=v_s cos(ωt) 振动的壁面及流体坐标 x
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_13.png（796×405 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 796
#let Hp = 405
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 灰色振动板（竖直条）
  draw.rect(P(112, 60), P(178, 370), stroke: 1.2pt + ink, fill: luma(185))
  // 板内竖排公式
  draw.content(P(145, 250), text(size: 13pt, rotate(-90deg)[$v_s (t) = v_s cos(omega t)$]), anchor: "center")
  // 上下振动箭头
  draw.line(P(224, 150), P(224, 60), stroke: 1.4pt + ink)
  draw.line(P(224, 60), P(214, 84), stroke: 1.4pt + ink)
  draw.line(P(224, 60), P(234, 84), stroke: 1.4pt + ink)
  draw.line(P(224, 280), P(224, 370), stroke: 1.4pt + ink)
  draw.line(P(224, 370), P(214, 346), stroke: 1.4pt + ink)
  draw.line(P(224, 370), P(234, 346), stroke: 1.4pt + ink)
  // 简谐箭头符号
  draw.content(P(224, 215), text(size: 20pt)[$tilde(~)$], anchor: "center")

  // 坐标轴 +x
  draw.line(P(178, 330), P(700, 330), stroke: 1.0pt + ink)
  draw.line(P(700, 330), P(678, 320), stroke: 1.0pt + ink)
  draw.line(P(700, 330), P(678, 340), stroke: 1.0pt + ink)
  draw.content(P(730, 330), text(size: 15pt)[$+x$], anchor: "center")
  draw.content(P(145, 392), text(size: 14pt)[$x = 0$], anchor: "center")

  // 上方流体温度波公式
  draw.content(P(80, 84), text(size: 12pt)[$T_"fluid"(x,t) = T_m + T_s e^(-x \/ delta_kappa) cos(omega t - x \/ delta_kappa)$], anchor: "west")
})
