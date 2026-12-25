// =====================================================================
// 图 11.2 —— 层流与湍流（时间平均）的速度分布对比，平均速度均为 1
// 原图：figures/fig11.2.png（898×705）
// 虚线为层流抛物线解（u_max/u），实线为湍流 1/7 次幂律速度剖面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 898
#let H = 705
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, curve, txt, u) = (k.P, k.ln, k.arr, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

// 绘图区：x∈[0,1] 对应像素 147..868，y∈[0,2] 对应像素 580..33
#let X(v) = 147 + v * (868 - 147)
#let Y(v) = 580 - v * (580 - 33) / 2

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标框
  draw.rect(P(147, 33), P(868, 580), stroke: st(ink, 1.4pt))

  // x 轴刻度与标签
  for (v, lab) in ((0, "0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1, "1")) {
    draw.line(P(X(v), 580), P(X(v), 568), stroke: st(ink, 1.2pt))
    draw.line(P(X(v), 33), P(X(v), 45), stroke: st(ink, 1.2pt))
    txt(X(v), 616, lab, size: 15pt)
  }
  // y 轴刻度与标签
  for (v, lab) in ((0, "0"), (0.5, "0.5"), (1, "1"), (1.5, "1.5"), (2, "2")) {
    draw.line(P(147, Y(v)), P(159, Y(v)), stroke: st(ink, 1.2pt))
    draw.line(P(868, Y(v)), P(856, Y(v)), stroke: st(ink, 1.2pt))
    txt(120, Y(v), lab, size: 15pt)
  }

  // 轴标题
  txt(530, 662, [1−r/R], size: 17pt)
  draw.content(P(58, 305), anchor: "center",
    rotate(-90deg, reflow: true, text(size: 17pt)[$u_"max" \/ u$]))

  // 层流：u_max/u = 2(1−r/R)，即图中过原点、斜率 2 的点线
  draw.line(P(X(0), Y(0)), P(X(1), Y(2)), stroke: st(ink, 1.8pt, dash: (2pt, 2pt)))

  // 湍流时间平均速度剖面：u_max/u = (1+...)*(1−r/R)^(1/7) 的示意曲线
  // 按原图像素点取点（x 像素, y 像素）
  let turb = (
    (147, 510), (156, 470), (175, 425), (200, 388), (250, 355), (300, 336),
    (400, 312), (500, 295), (600, 282), (700, 273), (800, 264), (868, 257),
  )
  curve(turb, stroke: st(ink, 2.2pt))

  // 图例
  txt(250, 57, [层流], size: 16pt)
  draw.line(P(392, 57), P(440, 57), stroke: st(ink, 1.6pt, dash: (2pt, 2pt)))
  txt(218, 89, [湍流], size: 16pt)
  draw.line(P(382, 89), P(440, 89), stroke: st(ink, 2.2pt))
})
