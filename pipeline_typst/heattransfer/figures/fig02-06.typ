// =====================================================================
// 图 2.6 —— 内热源平板的无量纲温度分布（抛物线，峰值 1/8）
// 原图：figures/fig02-06.png（1462×835 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 835
#let u = W / 1462
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 坐标换算：x/L ∈ [0,1] → x ∈ [520,1070]；T* ∈ [0,0.15] → y ∈ [700,180]
#let xp(v) = 520 + v * 550
#let yp(v) = 700 - v / 0.15 * 520

#context canvas({
  draw.rect(P(0, 0), P(1462, 835), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(520, 700), P(520, 170), stroke: 2.2pt)
  draw.line(P(520, 700), P(1130, 700), stroke: 2.2pt)
  draw.line(P(520, 170), P(508, 200), stroke: 2.2pt)
  draw.line(P(520, 170), P(532, 200), stroke: 2.2pt)
  draw.line(P(1130, 700), P(1095, 690), stroke: 2.2pt)
  draw.line(P(1130, 700), P(1095, 710), stroke: 2.2pt)

  // 纵轴标题（旋转）
  draw.content(P(390, 280), rotate(-90deg, reflow: true, text(size: fs(22))[无量纲温度，]), anchor: "center")
  draw.content(P(420, 400), text(size: fs(24))[$(T - T_w) / (dot(q) L^2 \/ k)$], anchor: "center")

  // 纵轴刻度 0.05, 0.10, 0.15
  for v in (0.05, 0.10, 0.15) {
    draw.line(P(505, yp(v)), P(535, yp(v)), stroke: 1.4pt)
    draw.content(P(490, yp(v)), text(size: fs(22))[#v], anchor: "east")
  }
  // 横轴刻度 0, 0.5, 1.0
  draw.content(P(xp(0), 735), text(size: fs(22))[0], anchor: "center")
  draw.content(P(xp(0.5), 735), text(size: fs(22))[0.5], anchor: "center")
  draw.content(P(xp(1), 735), text(size: fs(22))[1.0], anchor: "center")
  draw.line(P(xp(0.5), 690), P(xp(0.5), 710), stroke: 1.4pt)

  // 横轴标题
  draw.content(P(850, 785), text(size: fs(23))[无量纲位置 x/L], anchor: "center")

  // 抛物线 T* = 2x' - 2x'^2（峰值 0.125 在 0.5）
  let pts = ()
  for i in range(41) {
    let v = i / 40
    let tt = 2 * v - 2 * v * v
    pts.push(P(xp(v), yp(tt)))
  }
  draw.line(..pts, stroke: 2.6pt, curve: "catmull-rom")

  // 峰顶水平参考线与公式
  draw.line(P(520, yp(0.125)), P(1250, yp(0.125)), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  draw.content(P(1330, yp(0.125)), text(size: fs(24))[$(T_b - T_w) / (dot(q) L^2 \/ k) = 1/8$], anchor: "center")
  // 峰顶竖虚线
  draw.line(P(xp(0.5), 310), P(xp(0.5), 700), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  // 峰顶小箭头符号
  draw.content(P(xp(0.5), 295), text(size: fs(26))[↑], anchor: "center")

  // 指向曲线的 Eqn (2.15)
  draw.line(P(xp(0.9), yp(0.04)), P(1280, yp(0.035)), stroke: 1.8pt)
  draw.line(P(1280, yp(0.035)), P(1258, yp(0.030)), stroke: 1.8pt)
  draw.line(P(1280, yp(0.035)), P(1258, yp(0.047)), stroke: 1.8pt)
  draw.content(P(1300, yp(0.035)), text(size: fs(22))[式 (2.15)], anchor: "west")
})
