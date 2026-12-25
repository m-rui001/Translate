// =====================================================================
// p517_0 —— 不同体况评分下两种 ELISA 切点的敏感性比较柱状图
// 原图：p517_0.jpg（900×538）
// 内容：横轴 Condition score 1–4，纵轴 Sensitivity 0–100；
//       每组两根柱：红 = ELISA (cut-point 2.4)，蓝 = ELISA (cut-point 3.6)；
//       底部图例。数据：score1 红 82/蓝 76；score2 红 66/蓝 31；
//       score3 红 33/蓝 12；score4 红 37/蓝 20。
// 说明：坐标按原图像素量取（y 轴 0→372，每 10 为 33px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 900
#let H = 538
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let c-red = rgb("#f01010")
#let c-blue = rgb("#2f7fe0")
#let c-axis = rgb("#cccccc")

// 组：(红柱 x0,x1, 值；蓝柱 x0,x1, 值；组中心 x)
#let groups = (
  ((160, 198, 82.5), (207, 245, 75.8), 202, "1"),
  ((340, 378, 65.8), (388, 426, 30.9), 382, "2"),
  ((520, 558, 33.3), (568, 606, 11.5), 562, "3"),
  ((700, 738, 37.0), (748, 786, 20.0), 742, "4"),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(P(75, 372), P(840, 372), stroke: st(c-axis, 1pt))
  draw.line(P(75, 372), P(75, 35), stroke: st(c-axis, 1pt))
  // y 刻度 0–100 每 10
  for i in range(0, 11) {
    let v = i * 10
    let y = 372 - v * 3.3
    txt(82, y, if v == 0 {[0]} else {str(v)}, size: 8pt, weight: "bold")
    draw.line(P(75, y), P(84, y), stroke: st(c-axis, 0.8pt))
  }
  txt(45, 200, [灵敏度], size: 10pt, weight: "bold", angle: -90deg)

  // 柱、组标签
  for g in groups {
    let r = g.at(0); let b = g.at(1)
    rect(r.at(0), 372 - r.at(2) * 3.3, r.at(1), 372, fill: c-red, stroke: none)
    rect(b.at(0), 372 - b.at(2) * 3.3, b.at(1), 372, fill: c-blue, stroke: none)
    txt(g.at(2), 398, g.at(3), size: 9pt)
  }
  txt(480, 438, [体况评分], size: 11pt, weight: "bold")

  // 图例
  rect(232, 498, 246, 512, fill: c-red, stroke: none)
  txt(252, 505, [ELISA（阈值 2.4）], size: 8.4pt, weight: "bold", anchor: "west")
  rect(440, 498, 454, 512, fill: c-blue, stroke: none)
  txt(460, 505, [ELISA（阈值 3.6）], size: 8.4pt, weight: "bold", anchor: "west")
})
