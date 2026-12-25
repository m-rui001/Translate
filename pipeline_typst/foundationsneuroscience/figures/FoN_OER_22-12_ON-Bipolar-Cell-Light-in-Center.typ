// ============================================================
//  图：ON 双极细胞——光照射中心（FoN_OER_22-12_ON-Bipolar-Cell-Light-in-Center，1281x611）
//  左：感受野中心由暗变亮（黑心→白心）；光只有落在中心时，
//  中心感光细胞超极化，ON 双极细胞去极化（step-up）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 611 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 感受野（中心 + 周边）：center-dark=true 表示中心为黑
#let rf(cx, cy, center-dark: true) = {
  draw.circle(P(cx, cy), radius: (115 * u, 70 * u), fill: rgb("#e6e6e6"), stroke: 1.8pt + black)
  draw.circle(P(cx, cy), radius: (55 * u, 38 * u), fill: if center-dark { black } else { white }, stroke: 1.8pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 611), fill: white, stroke: none)

  // 上：感受野状态变化
  rf(170, 90, center-dark: true)
  ARR(P(300, 90), P(380, 90), stroke: 3pt + black, scale: 0.5)
  rf(490, 90, center-dark: false)

  // 下：感光细胞列 + 双极细胞 + 水平细胞连接
  for i in range(4) {
    let cx = 90 + i * 62
    photorec(u, cx, 200, 380, col: rgb("#3f7fc0"))
  }
  // 水平细胞（灰色横向连接，位于感光细胞突触下方）
  draw.line(P(60, 400), P(330, 400), stroke: 3pt + gray)
  for cx in (90, 152, 214, 276, 306) {
    draw.bezier(P(cx, 380), P(cx + 8, 400), P(cx + 4, 390), P(cx + 8, 396), stroke: 1.2pt + DGRAY)
  }
  // 双极细胞（绿色）——中心细胞直接接受感光细胞输入
  bipolar(u, 185, 410, 570, col: rgb("#3fa55a"))
  draw.line(P(152, 392), P(185, 415), stroke: 1.2pt + black)
  draw.line(P(214, 392), P(185, 415), stroke: 1.2pt + black)
  // 红色下行箭头表示信号
  draw.line(P(230, 380), P(230, 520), stroke: 5pt + DRED)
  draw.line(..(P(215, 505), P(245, 505), P(230, 540)), close: true, fill: DRED, stroke: none)

  // 右：两幅曲线
  T(P(820, 90), [中心], size: 10.5pt)
  T(P(820, 118), [光感受器], size: 10.5pt)
  mini-graph(u, 770, 180, w: 160, h: 110, kind: "step-down")
  T(P(900, 390), [ON 双极], size: 10.5pt)
  T(P(900, 418), [细胞], size: 10.5pt)
  mini-graph(u, 770, 340, w: 160, h: 110, kind: "step-up")
  // 红色连接箭头
  draw.line(P(720, 300), P(720, 380), stroke: 5pt + DRED)
  draw.line(..(P(705, 365), P(735, 365), P(720, 398)), close: true, fill: DRED, stroke: none)
})
