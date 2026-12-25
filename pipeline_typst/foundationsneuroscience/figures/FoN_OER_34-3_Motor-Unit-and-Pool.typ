// ============================================================
//  图：运动单位与运动池（FoN_OER_34-3_Motor-Unit-and-Pool，1281x~700）
//  三个运动神经元（蓝、绿、橙）各支配一组肌纤维，肌纤维彼此穿插；
//  每个神经元与其肌纤维构成一个运动单位，全体构成运动池。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 运动神经元：cx,cy 中心，col 颜色；轴突向右到指定肌纤维
#let motor-neuron(cx, cy, col, branches) = {
  // 胞体（星形）
  draw.circle(P(cx, cy), radius: 0.16, fill: col, stroke: 2pt + black)
  for k in range(7) {
    let a = (k * 51 + 10) * 1deg
    draw.line(P(cx + calc.cos(a) * 30, cy + calc.sin(a) * 30), P(cx + calc.cos(a) * 70, cy + calc.sin(a) * 70), stroke: 2.4pt + black)
  }
  // 轴突（向右弯曲）
  draw.bezier(P(cx + 60, cy), P(660, cy - 40), P(590, cy - 10), P(620, cy - 40), stroke: 2.4pt + black)
  // 分支到肌纤维（分叉末梢）
  for (bx, by) in branches {
    draw.bezier(P(620, cy - 40), P(bx, by), P(640, cy - 45), P(bx - 10, by + 5), stroke: 2pt + black)
    draw.circle(P(bx, by), radius: 0.045, fill: rgb("#f0d040"), stroke: 1pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  // 肌纤维（斜置长条，蓝/密/橙 交替 + 紫灰）
  let cols = (rgb("#2a5ad0"), rgb("#5a8a3a"), rgb("#d07a3a"), rgb("#c8a0b0"), rgb("#2a5ad0"), rgb("#5a8a3a"), rgb("#d07a3a"), rgb("#c8a0b0"))
  for i in range(8) {
    let x = 700 + i * 22
    let y1 = 200 - i * 30
    let y2 = 600 - i * 30
    draw.line(P(x, y1), P(x, y2), stroke: 14pt + cols.at(i))
    draw.line(P(x, y1), P(x, y2), stroke: 1.4pt + black)
    // 端部（底部粉色圆）
    draw.circle(P(x, y2), radius: 0.06, fill: rgb("#c890a0"), stroke: 1pt + black)
  }
  // 三个运动神经元
  motor-neuron(350, 140, rgb("#4a8ad0"), ((705, 185), (749, 155), (793, 125)))
  motor-neuron(400, 330, rgb("#6aa84a"), ((727, 275), (771, 245), (815, 215)))
  motor-neuron(430, 520, rgb("#e8a030"), ((771, 425), (793, 395), (815, 365)))

  // 标注括号
  // Motor Unit（每个）
  let brace(x, y1, y2) = draw.line(P(x, y1), P(x + 14, y1), P(x + 14, y2), P(x, y2), stroke: 2pt + black)
  T(P(300, 80), [运动单位], size: 14pt)
  brace(300, 130, 260)
  T(P(330, 300), [运动单位], size: 14pt)
  brace(330, 260, 380)
  T(P(360, 470), [运动单位], size: 14pt)
  brace(360, 430, 560)
  // Motor Pool
  draw.line(P(120, 60), P(150, 60), P(150, 600), P(120, 600), stroke: 2.4pt + black)
  T(P(105, 330), [运动神经元池], size: 15pt, anchor: "end")
})
