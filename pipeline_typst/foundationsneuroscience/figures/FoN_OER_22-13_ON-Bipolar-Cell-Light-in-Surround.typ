// ============================================================
//  图：ON 双极细胞——光照射周边（FoN_OER_22-13_ON-Bipolar-Cell-Light-in-Surround，1281x711）
//  光落在周边（中心仍为暗）：周边感光细胞超极化，经水平细胞
//  抑制中心通路，ON 双极细胞超极化（side inhibition）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 711 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// surround-dark=true 表示周边为黑
#let rf(cx, cy, surround-dark: true) = {
  draw.circle(P(cx, cy), radius: (115 * u, 70 * u), fill: if surround-dark { black } else { white }, stroke: 1.8pt + black)
  draw.circle(P(cx, cy), radius: (55 * u, 38 * u), fill: black, stroke: 1.8pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 711), fill: white, stroke: none)

  rf(170, 110, surround-dark: true)
  ARR(P(300, 110), P(380, 110), stroke: 3pt + black, scale: 0.5)
  rf(490, 110, surround-dark: false)

  // 感光细胞列（周边 4 个 + 中心 2 个）
  for i in range(5) {
    let cx = 90 + i * 62
    photorec(u, cx, 240, 420, col: rgb("#3f7fc0"))
  }
  // 水平细胞（橙色横线 + 中间胞体）
  draw.line(P(55, 440), P(340, 440), stroke: 3.4pt + rgb("#c77b2b"))
  draw.circle(P(200, 440), radius: 0.10, fill: rgb("#c77b2b"), stroke: 1pt + black)
  for cx in (90, 152, 214, 276, 306) {
    draw.line(P(cx, 420), P(cx, 440), stroke: 1.2pt + DGRAY)
  }
  // 双极细胞列（中心绿）
  for cx in (185, 255) { bipolar(u, cx, 460, 640, col: rgb("#3fa55a")) }
  draw.line(P(152, 435), P(185, 465), stroke: 1.2pt + black)
  draw.line(P(214, 435), P(255, 465), stroke: 1.2pt + black)
  // 水平细胞反馈箭头（红色）
  ARR(P(215, 445), P(250, 485), stroke: 2.4pt + DRED, scale: 0.5)
  ARR(P(285, 455), P(245, 500), stroke: 2.4pt + DRED, scale: 0.5)
  draw.line(P(310, 420), P(310, 560), stroke: 5pt + DRED)
  draw.line(..(P(295, 545), P(325, 545), P(310, 580)), close: true, fill: DRED, stroke: none)

  // 右：四幅曲线
  // 周边感光细胞
  T(P(760, 85), [周边], size: 9pt)
  T(P(760, 110), [光感受器], size: 9pt)
  mini-graph(u, 720, 140, w: 130, h: 85, kind: "step-down")
  // 中心感光细胞
  T(P(1080, 85), [中心], size: 9pt)
  T(P(1080, 110), [光感受器], size: 9pt)
  mini-graph(u, 1030, 140, w: 130, h: 85, kind: "step-up")
  // 水平细胞
  T(P(900, 430), [水平细胞], size: 9pt)
  mini-graph(u, 760, 320, w: 150, h: 90, kind: "step-down")
  // ON 双极细胞
  T(P(1130, 430), [ON 双极细胞], size: 9pt)
  mini-graph(u, 1030, 320, w: 150, h: 90, kind: "step-down")
  // 红色箭头：周边感光 → 水平细胞 → 双极
  draw.line(P(900, 250), P(900, 300), stroke: 5pt + DRED)
  draw.line(..(P(885, 288), P(915, 288), P(900, 315)), close: true, fill: DRED, stroke: none)
  ARR(P(1060, 360), P(1120, 300), stroke: 3pt + DRED, scale: 0.5)
  draw.line(P(1150, 250), P(1150, 300), stroke: 5pt + DRED)
  draw.line(..(P(1135, 288), P(1165, 288), P(1150, 315)), close: true, fill: DRED, stroke: none)
})
