// =====================================================================
// 图 4.12 —— 平滑过渡的压力阶跃：上升时间 t_rise 的定义
// 原图：figures/fig_4.12.png（1048×605 px）
//   纵轴 p，横轴 t - x/U；S 形压力曲线从 0 平滑升至 Δp
//   中点处作切线（虚线），其与 0、Δp 的交点间隔定义为 t_rise
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1048
#let H = 605
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(12, 470), P(1035, 470), stroke: 1.2pt)
  draw.line(P(1035, 470), P(1021, 464), stroke: 1.2pt)
  draw.line(P(1035, 470), P(1021, 476), stroke: 1.2pt)
  draw.content(P(1044, 480), text(size: 11pt)[t-#h(2pt)x/U], anchor: "east")
  draw.line(P(505, 470), P(505, 18), stroke: 1.2pt)
  draw.line(P(505, 18), P(499, 32), stroke: 1.2pt)
  draw.line(P(505, 18), P(511, 32), stroke: 1.2pt)
  draw.content(P(505, 8), text(size: 12pt, style: "italic")[p], anchor: "center")

  // Δp 水平虚线
  draw.line(P(12, 90), P(965, 90), stroke: (paint: black, thickness: 1.2pt, dash: (10pt, 7pt)))
  draw.content(P(450, 90), text(size: 11pt)[Δp], anchor: "center")

  // S 形压力曲线：从 (180,466) 到 (800,90) 的平滑阶跃
  let s = ()
  for i in range(0, 181) {
    let t = i / 180
    let x = 180 + 620 * t
    // logistic 形状，在 t=0.5 处过 0.5Δp，斜率匹配切线
    let y = 470 - 380 / (1 + calc.exp(-11 * (t - 0.5)))
    s.push((x, y))
  }
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)

  // 中点切线（虚线）：过 (505, 280)，斜率与曲线中点一致
  // 曲线中点斜率 dy/dt|0.5 = 380*11/4 / 620 px/px = 1.685；由 (505,280) 延伸
  draw.line(P(380, 470), P(610, 90), stroke: (paint: black, thickness: 1.4pt, dash: (11pt, 7pt)))
  // 中点刻度与 Δp/2 标注
  draw.line(P(495, 280), P(515, 280), stroke: 1.2pt)
  draw.content(P(470, 270), text(size: 11pt)[#math.frac([$1$], [$2$]) Δp], anchor: "east")

  // 高度 Δp 双箭头（右侧 x=918）
  draw.line(P(918, 90), P(918, 470), stroke: 1.2pt)
  draw.line(P(918, 90), P(912, 104), stroke: 1.2pt)
  draw.line(P(918, 90), P(924, 104), stroke: 1.2pt)
  draw.line(P(918, 470), P(912, 456), stroke: 1.2pt)
  draw.line(P(918, 470), P(924, 456), stroke: 1.2pt)
  draw.content(P(895, 300), text(size: 11pt)[Δp], anchor: "east")

  // 横轴上 t_rise 定义的两个刻度（切线与 0、Δp 的交点）
  draw.line(P(395, 465), P(395, 480), stroke: 1.2pt)
  draw.line(P(612, 465), P(612, 480), stroke: 1.2pt)
  // 双箭头
  draw.line(P(395, 528), P(612, 528), stroke: 1.2pt)
  draw.line(P(395, 528), P(409, 522), stroke: 1.2pt)
  draw.line(P(395, 528), P(409, 534), stroke: 1.2pt)
  draw.line(P(612, 528), P(598, 522), stroke: 1.2pt)
  draw.line(P(612, 528), P(598, 534), stroke: 1.2pt)
  draw.line(P(395, 470), P(395, 540), stroke: 1pt)
  draw.line(P(612, 470), P(612, 540), stroke: 1pt)
  draw.content(P(505, 578), text(size: 11pt)[t#sub[上升]], anchor: "center")
})
