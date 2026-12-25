// ============================================================
//  图：ON 双极细胞（FoN_OER_22-9_ON-Bipolar-Cells，1281x656）
//  左：感光细胞（暗高→光低）与 ON 双极细胞（暗低→光高）的膜电位；
//  右：谷氨酸为抑制性递质（mGluR）：暗时谷氨酸结合、通道关闭；
//  光时谷氨酸减少、通道开放（Na+/Ca2+ 内流）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 656 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let glu(x, y) = {
  let pts = ()
  for i in range(8) {
    let r = if calc.rem(i, 2) == 0 { 16 } else { 6 }
    let a = i * 45deg
    pts.push(P(x + calc.cos(a) * r, y + calc.sin(a) * r))
  }
  draw.line(..pts, close: true, fill: rgb("#3fc8c0"), stroke: 1pt + rgb("#1f7a7a"))
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 656), fill: white, stroke: none)

  // 左：曲线 + 细胞
  T(P(120, 45), [光感受器], size: 9pt, weight: "bold")
  mini-graph(u, 55, 80, w: 130, h: 110, kind: "step-down")
  photorec(u, 260, 50, 300, col: rgb("#3f7fc0"))
  T(P(120, 330), [ON 双极细胞], size: 9pt, weight: "bold")
  mini-graph(u, 55, 370, w: 130, h: 110, kind: "step-up")
  bipolar(u, 260, 330, 560)

  // 右：放大框
  T(P(900, 110), [谷氨酸为抑制性], size: 11pt)
  draw.rect(P(330, 140), P(1180, 540), fill: white, stroke: 1.8pt + black)
  draw.line(P(760, 140), P(760, 540), stroke: 1.4pt + black)
  T(P(520, 175), [在暗处], size: 11pt)
  T(P(950, 175), [在光处], size: 11pt)
  let my = 400
  for i in range(0, 70) {
    let x = 350 + i * 12
    if x > 1170 { break }
    draw.circle(P(x, my - 14), radius: 0.045, fill: white, stroke: 0.8pt + rgb("#8a8ac8"))
    draw.line(P(x, my - 8), P(x, my), stroke: 0.7pt + rgb("#8a8ac8"))
    draw.circle(P(x, my + 14), radius: 0.045, fill: white, stroke: 0.8pt + rgb("#8a8ac8"))
    draw.line(P(x, my + 8), P(x, my), stroke: 0.7pt + rgb("#8a8ac8"))
  }
  // 左半（暗）：mGluR 结合谷氨酸 + Gα/Gβ/GDP，通道关闭
  draw.rect(P(390, 350), P(470, 430), fill: rgb("#4f9a8a"), stroke: 1.4pt + black, radius: 0.10)
  T(P(430, 390), [mGluR], size: 8pt)
  for (x, y) in ((380, 300), (470, 250), (600, 290), (680, 250), (650, 330)) { glu(x, y) }
  draw.circle(P(570, 450), radius: 0.20, fill: rgb("#3fb8c0"), stroke: 1.1pt + black)
  T(P(570, 450), [G#sub[α]], size: 8pt)
  draw.circle(P(620, 450), radius: 0.18, fill: rgb("#8a5aa8"), stroke: 1.1pt + black)
  T(P(620, 450), [G#sub[β]], size: 8pt)
  draw.circle(P(545, 480), radius: 0.10, fill: rgb("#2f8f9a"), stroke: 1pt + black)
  T(P(520, 495), [GDP], size: 7pt)
  draw.rect(P(640, 360), P(700, 440), fill: rgb("#4f8fd8"), stroke: 1.4pt + black, radius: 0.10)
  draw.line(P(670, 365), P(670, 435), stroke: 1.4pt + black)

  // 右半（光）：mGluR 未结合，通道开放 + Na+/Ca2+ 内流
  draw.rect(P(860, 350), P(940, 430), fill: rgb("#4f9a8a"), stroke: 1.4pt + black, radius: 0.10)
  T(P(900, 390), [mGluR], size: 8pt)
  draw.circle(P(1010, 450), radius: 0.20, fill: rgb("#3fb8c0"), stroke: 1.1pt + black)
  T(P(1010, 450), [G#sub[α]], size: 8pt)
  draw.circle(P(1060, 450), radius: 0.18, fill: rgb("#8a5aa8"), stroke: 1.1pt + black)
  T(P(1060, 450), [G#sub[β]], size: 8pt)
  draw.circle(P(985, 480), radius: 0.10, fill: rgb("#2f8f9a"), stroke: 1pt + black)
  T(P(960, 495), [GDP], size: 7pt)
  draw.rect(P(1030, 360), P(1095, 440), fill: rgb("#4f8fd8"), stroke: 1.4pt + black, radius: 0.10)
  draw.rect(P(1050, 372), P(1075, 428), fill: white, stroke: 1pt + black, radius: 0.04)
  ARR(P(1062, 350), P(1062, 470), stroke: 2.4pt + black, scale: 0.5)
  T(P(1120, 320), [Na#super[+]], size: 8.5pt, anchor: "start")
  T(P(1120, 350), [Ca#super[2+]], size: 8.5pt, anchor: "start")

  // 图例
  glu(360, 590)
  T(P(395, 590), [谷氨酸], size: 10.5pt, anchor: "start")
})
