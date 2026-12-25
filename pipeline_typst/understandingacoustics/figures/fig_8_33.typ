// =====================================================================
// 图 8.33 —— 压力相位随频率变化的线性标定：θ = −34.598 f + 8273.6
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_33.png（716×606 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 716
#let Hp = 606
#let Wc = 12
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(15)
#let x0 = 118
#let x1 = 690
#let ytop = 70
#let ybot = 560
#let X(f) = x0 + (f - 241.4) / 0.6 * (x1 - x0)
#let Y(v) = ybot - (v + 100) / 20 * (ybot - ytop)

#let diamond(px, py, r: 8) = {
  draw.circle(P(px, py), radius: 0.0, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 顶部与左侧坐标轴
  draw.line(P(x0, ytop), P(x1, ytop), stroke: 0.7pt + ink)
  draw.line(P(x0, ytop), P(x0, ybot), stroke: 0.7pt + ink)
  // x 轴刻度（顶部）
  for f in (241.4, 241.6, 241.8, 242.0) {
    draw.line(P(X(f), ytop), P(X(f), ytop + 8), stroke: 0.7pt + ink)
    draw.content(P(X(f), ytop - 26), text(size: 12pt)[#f], anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 20), text(size: 14pt)[频率（Hz）], anchor: "center")
  // y 轴刻度
  for v in (-80, -85, -90, -95, -100) {
    draw.line(P(x0, Y(v)), P(x0 - 8, Y(v)), stroke: 0.7pt + ink)
    draw.content(P(x0 - 16, Y(v)), text(size: 12pt)[#v], anchor: "east")
  }
  // y 轴标题
  draw.content(P(28, (ytop + ybot) / 2), text(size: 14pt, rotate(-90deg, reflow: true)[声压相位（度）]), anchor: "center")

  // 拟合直线
  let f0 = 241.45
  let f1 = 241.98
  let g(f) = -34.598 * f + 8273.6
  draw.line(P(X(f0), Y(g(f0))), P(X(f1), Y(g(f1))), stroke: 1.4pt + ink)

  // 三个实心菱形数据点
  for (f, v) in ((241.45, -82), (241.76, -90.5), (241.98, -99)) {
    let px = X(f)
    let py = Y(v)
    let r = 9
    draw.line(
      P(px, py - r), P(px + r, py), P(px, py + r), P(px - r, py),
      close: true, fill: ink, stroke: none,
    )
  }

  // 公式标注
  draw.content(P(360, 472), text(size: 15pt)[$theta = -34.598 thin f + 8273.6$], anchor: "west")
})
