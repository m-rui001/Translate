// =====================================================================
// 图 8.3 —— 管段微元（长度 Δx）内体积速度 Û 的流入与流出
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_3.png（796×295 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 796
#let Hp = 295
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 圆柱管段：左端椭圆、右端圆弧、上下母线
  let yt = 28
  let yb = 226
  let xl = 196
  let xr = 668
  // 左端椭圆（画成上下半弧）
  draw.line(P(xl, yt), P(xl - 42, yt + 54), P(xl - 42, yb - 54), P(xl, yb), stroke: 2.2pt + ink)
  draw.line(P(xl, yt), P(xl + 40, yt + 50), P(xl + 40, yb - 50), P(xl, yb), stroke: 2.2pt + ink)
  // 上下母线
  draw.line(P(xl, yt), P(xr - 62, yt), stroke: 2.2pt + ink)
  draw.line(P(xl, yb), P(xr - 62, yb), stroke: 2.2pt + ink)
  // 右端椭圆弧
  draw.line(P(xr - 62, yt), P(xr, yt + 54), P(xr, yb - 54), P(xr - 62, yb), stroke: 2.2pt + ink)

  // 左侧流入箭头与 Û
  draw.line(P(28, 126), P(166, 126), stroke: 1.4pt + ink)
  draw.line(P(166, 126), P(146, 114), stroke: 1.4pt + ink)
  draw.line(P(166, 126), P(146, 138), stroke: 1.4pt + ink)
  draw.content(P(78, 126), text(size: 14pt)[$hat(U)$], anchor: "center")

  // 右侧流出箭头与 Û − ΔÛ
  draw.line(P(680, 126), P(786, 126), stroke: 1.4pt + ink)
  draw.line(P(786, 126), P(766, 114), stroke: 1.4pt + ink)
  draw.line(P(786, 126), P(766, 138), stroke: 1.4pt + ink)
  draw.content(P(714, 120), text(size: 14pt)[$hat(U) - Delta hat(U)$], anchor: "center")

  // 底部 Δx 尺寸标注
  draw.line(P(196, 250), P(196, 280), stroke: 0.9pt + ink)
  draw.line(P(668, 250), P(668, 280), stroke: 0.9pt + ink)
  draw.line(P(196, 264), P(420, 264), stroke: 0.9pt + ink)
  draw.line(P(470, 264), P(668, 264), stroke: 0.9pt + ink)
  draw.line(P(196, 264), P(214, 254), stroke: 0.9pt + ink)
  draw.line(P(196, 264), P(214, 274), stroke: 0.9pt + ink)
  draw.line(P(668, 264), P(650, 254), stroke: 0.9pt + ink)
  draw.line(P(668, 264), P(650, 274), stroke: 0.9pt + ink)
  draw.content(P(438, 262), text(size: 13pt)[$Delta x$], anchor: "center")

  // 底部两端的 p̂ 标注
  draw.content(P(196, 286), text(size: 13pt)[$hat(p)$], anchor: "center")
  draw.content(P(668, 286), text(size: 13pt)[$hat(p)$], anchor: "center")
})
