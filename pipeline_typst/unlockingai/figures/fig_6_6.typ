// =====================================================================
// 图 6.6  各活动的持续时间密度图（4 面板，含均值 / 中位数竖线）
// 原图：fig_6_6.png（1087×923 px）。曲线为定性近似（单峰/双峰形状与
// 峰位、均值竖线、中位数竖线位置按原图量取）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1087
#let H = 923
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let panel-bg = rgb("#ebebeb")
#let head-bg = rgb("#d9d9d9")

// 高斯曲线采样（返回绘图坐标点）
#let gauss(px, py, mu, sig, amp, x0, x1) = {
  let pts = ()
  for i in range(41) {
    let x = x0 + (x1 - x0) * i / 40
    let y = amp * calc.exp(-0.5 * ((x - mu) / sig) * ((x - mu) / sig))
    pts.push((px(x), py(y)))
  }
  pts
}
#let jag(pts) = pts.map(p => P(p.at(0), p.at(1)))

#canvas({
  draw.rect(P(0, 0), P(1087, 923), fill: white, stroke: none)
  draw.content(P(430, 22), text(size: 12pt)[证据集 2 持续时间密度（25000 个粒子）], anchor: "center")
  draw.content(P(120, 500), text(size: 11pt, rotate(-90deg)[密度]), anchor: "center")
  draw.content(P(480, 900), text(size: 11pt)[持续时间], anchor: "center")
  // 面板搜索
  let dyn(px, py, x0, x1, mu, sig, amp, mean, median, extra: none, start0: false) = {
    if start0 {
      // 起点处高密度急剧下降（duration_act_2 / act_3 的零点堆积）
      let pts = ((px(x0), py(0)),)
      pts.push((px(x0 + 2), py(amp * 0.95)))
      pts.push((px(x0 + 6), py(0.02)))
      let g = gauss(px, py, mu, sig, amp, x0 + 6, x1)
      draw.line(..jag(pts + g), stroke: 1.2pt + black)
    } else {
      let g = gauss(px, py, mu, sig, amp, x0, x1)
      draw.line(..jag(g), stroke: 1.2pt + black)
    }
    if extra != none {
      let g = gauss(px, py, extra.at(0), extra.at(1), extra.at(2), x0, x1)
      draw.line(..jag(g), stroke: 1.2pt + black)
    }
    draw.line(P(px(mean), py(0)), P(px(mean), py(1.15)), stroke: 0.9pt + rgb("#d95f5f"))
    draw.line(P(px(median), py(0)), P(px(median), py(1.15)), stroke: 0.9pt + rgb("#2ec4c4"))
  }
  // 面板 1：duration_act_0，x 60..165，峰 ~112
  draw.rect(P(70, 44), P(465, 432), fill: panel-bg, stroke: none)
  draw.rect(P(70, 44), P(465, 70), fill: head-bg, stroke: none)
  draw.content(P(267, 57), text(size: 8.5pt)[duration_act_0], anchor: "center")
  let py1(v) = 405 - v * 300
  let px1(x) = 95 + (x - 60) / 105 * 350
  dyn(px1, py1, 60, 165, 112, 19, 0.85, 118, 112)
  for x in (80, 100, 120, 140, 160) { draw.content(P(px1(x), 422), text(size: 7pt, luma(70))[#x], anchor: "center") }
  // 面板 2：duration_act_1，x -20..480，峰 ~285
  draw.rect(P(555, 44), P(950, 432), fill: panel-bg, stroke: none)
  draw.rect(P(555, 44), P(950, 70), fill: head-bg, stroke: none)
  draw.content(P(752, 57), text(size: 8.5pt)[duration_act_1], anchor: "center")
  let px2(x) = 580 + (x + 20) / 500 * 350
  dyn(px2, py1, -20, 480, 285, 32, 0.9, 288, 285)
  for x in (0, 200, 400) { draw.content(P(px2(x), 422), text(size: 7pt, luma(70))[#x], anchor: "center") }
  // 面板 3：duration_act_2，x 0..36，峰 ~27
  draw.rect(P(70, 478), P(465, 866), fill: panel-bg, stroke: none)
  draw.rect(P(70, 478), P(465, 504), fill: head-bg, stroke: none)
  draw.content(P(267, 491), text(size: 8.5pt)[duration_act_2], anchor: "center")
  let py3(v) = 840 - v * 300
  let px3(x) = 95 + x / 36 * 350
  dyn(px3, py3, 0, 36, 27, 3.2, 0.85, 24, 24.5, start0: true)
  for x in (0, 10, 20, 30) { draw.content(P(px3(x), 856), text(size: 7pt, luma(70))[#x], anchor: "center") }
  // 面板 4：duration_act_3，x 0..100，双峰 0 与 80
  draw.rect(P(555, 478), P(950, 866), fill: panel-bg, stroke: none)
  draw.rect(P(555, 478), P(950, 504), fill: head-bg, stroke: none)
  draw.content(P(752, 491), text(size: 8.5pt)[duration_act_3], anchor: "center")
  let px4(x) = 580 + x / 100 * 350
  dyn(px4, py3, 0, 100, 80, 9, 0.42, 38, 3, start0: true)
  for x in (0, 40, 80) { draw.content(P(px4(x), 856), text(size: 7pt, luma(70))[#x], anchor: "center") }
  // 图例
  draw.content(P(975, 430), text(size: 11pt)[汇总], anchor: "center")
  draw.rect(P(962, 452), P(988, 510), fill: rgb("#e9e9e9"), stroke: none)
  draw.line(P(975, 462), P(975, 498), stroke: 1pt + rgb("#d95f5f"))
  draw.line(P(975, 476), P(975, 510), stroke: 1pt + rgb("#2ec4c4"))
  draw.content(P(996, 462), text(size: 9pt)[均值], anchor: "west")
  draw.content(P(996, 494), text(size: 9pt)[中位数], anchor: "west")
})
