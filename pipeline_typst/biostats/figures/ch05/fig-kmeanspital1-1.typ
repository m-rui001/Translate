// 螺旋点集上的 K-means 初始聚类（两簇红/蓝，R 基础绘图，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 9cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 9.0 / 560
#let X(v) = 280 + v * 150
#let Y(v) = 420 - v * 150
#let spiral(n, arm, col) = {
  // 阿基米德双臂螺旋，臂间隔 π
  for k in range(n) {
    let t = k / n * 4.2 * calc.pi
    let r = 0.11 + 0.235 * t
    let a = t + arm * calc.pi
    let x = r * calc.cos(a) + 0.06 * calc.sin(k * 1.7)
    let y = r * calc.sin(a)
    if r < 1.45 {
      draw.circle(P(u, X(x), Y(y)), radius: 3.4 * u, fill: white, stroke: 1.1pt + col)
    }
  }
}
#context canvas({
  bg(u, 560, 560)
  rect(u, 110, 20, 530, 470, fill: white, stroke: 1.2pt + black)
  for v in (-1.0, -0.5, 0.0, 0.5, 1.0) {
    txt(u, X(v), 510, if v == 0 { "0.0" } else { str(v) }, size: 12pt)
    txt(u, 102, Y(v), if v == 0 { "0.0" } else { str(v) }, size: 12pt, anchor: "east")
  }
  txt(u, 330, 546, "spirals[,1]", size: 14pt)
  txtr(u, 30, 250, "spirals[,2]", size: 14pt)
  spiral(260, 0.0, rgb("#E41A1C"))
  spiral(260, 1.0, rgb("#2A4BD7"))
})
