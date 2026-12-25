// ============================================================
//  图：OFF 双极细胞（FoN_OER_22-8_OFF-Bipolar-Cells，1281x656）
//  左：感光细胞与 OFF 双极细胞的膜电位曲线；右：谷氨酸为兴奋性递质，
//  暗时谷氨酸释放、离子通道开放（Na+ 内流），光时谷氨酸减少、通道关闭。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 656 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 兴奋性递质（青绿色星形）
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

  // 左：两幅曲线 + 细胞
  T(P(120, 45), [光感受器], size: 9pt, weight: "bold")
  mini-graph(u, 55, 80, w: 130, h: 110, kind: "step-down")
  photorec(u, 260, 50, 300, col: rgb("#8a5aa8"))
  T(P(120, 330), [OFF 双极细胞], size: 9pt, weight: "bold")
  mini-graph(u, 55, 370, w: 130, h: 110, kind: "step-down")
  bipolar(u, 260, 330, 560)

  // 右：放大框（谷氨酸受体通道）
  T(P(900, 110), [谷氨酸为兴奋性], size: 11pt)
  draw.rect(P(330, 140), P(1180, 540), fill: white, stroke: 1.8pt + black)
  draw.line(P(760, 140), P(760, 540), stroke: 1.4pt + black)
  T(P(520, 175), [在暗处], size: 11pt)
  T(P(950, 175), [在光处], size: 11pt)
  // 膜双层（水平，位于框下部）
  let my = 400
  for i in range(0, 70) {
    let x = 350 + i * 12
    if x > 1170 { break }
    draw.circle(P(x, my - 14), radius: 0.045, fill: white, stroke: 0.8pt + rgb("#8a8ac8"))
    draw.line(P(x, my - 8), P(x, my), stroke: 0.7pt + rgb("#8a8ac8"))
    draw.circle(P(x, my + 14), radius: 0.045, fill: white, stroke: 0.8pt + rgb("#8a8ac8"))
    draw.line(P(x, my + 8), P(x, my), stroke: 0.7pt + rgb("#8a8ac8"))
  }
  // 左半：通道开放 + 谷氨酸 + Na+ 内流箭头
  draw.rect(P(520, 360), P(590, 440), fill: rgb("#3fa8a0"), stroke: 1.4pt + black, radius: 0.10)
  draw.rect(P(543, 372), P(567, 428), fill: white, stroke: 1pt + black, radius: 0.04)
  ARR(P(555, 350), P(555, 470), stroke: 2.4pt + black, scale: 0.5)
  T(P(620, 330), [Na#super[+]], size: 8.5pt, anchor: "start")
  for (x, y) in ((390, 300), (450, 250), (600, 260), (700, 300), (650, 220), (450, 340)) { glu(x, y) }
  // 右半：通道关闭 + 无谷氨酸
  draw.rect(P(950, 360), P(1015, 440), fill: rgb("#3fa8a0"), stroke: 1.4pt + black, radius: 0.10)
  draw.line(P(982, 365), P(982, 435), stroke: 1.4pt + black)
  draw.line(P(975, 400), P(990, 400), stroke: 1.4pt + black)

  // 图例
  glu(360, 590)
  T(P(395, 590), [谷氨酸], size: 10.5pt, anchor: "start")
})
