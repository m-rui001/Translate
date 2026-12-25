// =====================================================================
// 图 8.4 —— 声学-电学类比：管段声容 C 与声压 p̂、体积速度 Û 的二端口网络
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_4.png（322×268 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 322
#let Hp = 268
#let Wc = 9
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 顶线（声压节点）
  draw.line(P(8, 78), P(314, 78), stroke: 1.2pt + ink)
  // 左侧流入箭头与 Û
  draw.line(P(24, 56), P(112, 56), stroke: 1.2pt + ink)
  draw.line(P(112, 56), P(96, 48), stroke: 1.2pt + ink)
  draw.line(P(112, 56), P(96, 64), stroke: 1.2pt + ink)
  draw.content(P(64, 42), text(size: 13pt)[$hat(U)$], anchor: "center")
  // 节点上的 p̂
  draw.content(P(190, 56), text(size: 14pt)[$hat(p)$], anchor: "center")
  // 右侧流出箭头与 Û − ΔÛ
  draw.line(P(212, 56), P(310, 56), stroke: 1.2pt + ink)
  draw.line(P(310, 56), P(294, 48), stroke: 1.2pt + ink)
  draw.line(P(310, 56), P(294, 64), stroke: 1.2pt + ink)
  draw.content(P(252, 34), text(size: 12pt)[$hat(U) - Delta hat(U)$], anchor: "center")

  // 中间竖直支路：电容 C 到地
  draw.line(P(190, 78), P(190, 116), stroke: 1.2pt + ink)
  // 电容两横板
  draw.line(P(152, 122), P(228, 122), stroke: 1.8pt + ink)
  draw.line(P(152, 152), P(228, 152), stroke: 1.8pt + ink)
  draw.line(P(190, 158), P(190, 214), stroke: 1.2pt + ink)
  // 接地符号
  draw.line(P(162, 214), P(218, 214), stroke: 1.4pt + ink)
  draw.line(P(172, 228), P(208, 228), stroke: 1.4pt + ink)
  draw.line(P(182, 242), P(198, 242), stroke: 1.4pt + ink)
  draw.line(P(188, 242), P(188, 256), stroke: 1.2pt + ink)
  draw.line(P(180, 256), P(196, 256), stroke: 1.2pt + ink)

  // 左侧 ΔÛ 向下箭头
  draw.line(P(88, 104), P(88, 214), stroke: 1.2pt + ink)
  draw.line(P(88, 214), P(80, 198), stroke: 1.2pt + ink)
  draw.line(P(88, 214), P(96, 198), stroke: 1.2pt + ink)
  draw.content(P(56, 160), text(size: 14pt)[$Delta hat(U)$], anchor: "center")

  // 电容符号 C
  draw.content(P(262, 138), text(size: 15pt, style: "italic")[C], anchor: "center")
})
