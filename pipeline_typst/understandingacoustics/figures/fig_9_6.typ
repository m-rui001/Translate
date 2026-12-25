// =====================================================================
// 图 9.6 —— 固体壁面（x=0）及其右侧流体中的一维温度波
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_6.png（714×580 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 714
#let Hp = 580
#let Wc = 12
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 固体壁（灰色块）
  draw.rect(P(6, 8), P(256, 190), stroke: 1.4pt + ink, fill: luma(185))
  // 固体内部公式（白色底）
  draw.rect(P(14, 72), P(246, 106), fill: white, stroke: none)
  draw.content(P(130, 89), text(size: 12pt)[$T_"solid"(t) = T_m + T_s cos(omega t)$], anchor: "center")

  // 坐标轴 +x
  draw.line(P(256, 78), P(668, 78), stroke: 1.0pt + ink)
  draw.line(P(668, 78), P(650, 68), stroke: 1.0pt + ink)
  draw.line(P(668, 78), P(650, 88), stroke: 1.0pt + ink)
  draw.content(P(690, 78), text(size: 14pt)[$+x$], anchor: "center")
  // x=0 位置
  draw.line(P(256, 190), P(256, 230), stroke: 0.8pt + ink)
  draw.content(P(250, 250), text(size: 13pt)[$x = 0$], anchor: "center")

  // 流体中温度波公式
  draw.content(P(300, 26), text(size: 13pt)[$T_"fluid"(x,t) = T_m + ℜ e [hat(T) e^(j (omega t - kappa x))]$], anchor: "west")
})
