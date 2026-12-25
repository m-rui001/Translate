// =====================================================================
// 图 8.6 —— 变截面（喇叭形）管内体积速度与坐标 x 的示意
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_6.png（543×490 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 543
#let Hp = 490
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 管壁：左侧宽管（上下壁），中间收缩斜坡，右侧细管
  // 上壁
  draw.line(P(12, 124), P(130, 124), stroke: 3.4pt + ink)
  draw.line(P(130, 124), P(130, 36), stroke: 3.4pt + ink)
  draw.line(P(130, 124), P(196, 128), P(340, 204), stroke: 3.4pt + ink)
  draw.line(P(340, 204), P(370, 204), stroke: 3.4pt + ink)
  draw.line(P(370, 204), P(370, 36), stroke: 3.4pt + ink)
  draw.line(P(370, 36), P(390, 36), stroke: 3.4pt + ink)
  // 下壁
  draw.line(P(12, 302), P(146, 302), stroke: 3.4pt + ink)
  draw.line(P(146, 302), P(220, 272), P(360, 246), stroke: 3.4pt + ink)
  draw.line(P(360, 246), P(390, 246), stroke: 3.4pt + ink)

  // 水平箭头（左、右）
  draw.line(P(12, 220), P(112, 220), stroke: 1.3pt + ink)
  draw.line(P(112, 220), P(94, 210), stroke: 1.3pt + ink)
  draw.line(P(112, 220), P(94, 230), stroke: 1.3pt + ink)
  draw.line(P(380, 220), P(512, 220), stroke: 1.3pt + ink)
  draw.line(P(512, 220), P(494, 210), stroke: 1.3pt + ink)
  draw.line(P(512, 220), P(494, 230), stroke: 1.3pt + ink)

  // 位置标记 x = 0 与 x = L
  draw.line(P(150, 330), P(150, 390), stroke: 0.8pt + ink)
  draw.line(P(350, 330), P(350, 390), stroke: 0.8pt + ink)
  draw.content(P(150, 430), text(size: 14pt)[$x = 0$], anchor: "center")
  draw.content(P(350, 430), text(size: 14pt)[$x = L$], anchor: "center")
})
