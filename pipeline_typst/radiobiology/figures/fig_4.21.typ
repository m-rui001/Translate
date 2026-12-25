// =====================================================================
// 图 4.21 —— 低剂量超敏感性（HRS）与诱导放射抗性（IRR）
// 0–2 Gy 存活分数与诱导修复模型拟合；虚线为高剂量 LQ 拟合外推。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 800
#set page(width: W * 1cm, height: 540 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(120, 55, 130)
#let c-blue = rgb(40, 95, 165)

// 左图坐标：x 0..2 Gy → 90..570；y 0.5..1.1 → 470..70
#let lx(d) = 90 + d / 2 * 480
#let ly(v) = 470 - (v - 0.5) / 0.6 * 400

#context canvas({
  draw.rect(P(0, 0), P(800, 540), fill: white, stroke: none)

  // ================= 坐标轴 =================
  draw.line(P(90, 470), P(90, 45), P(575, 470), stroke: 1.2pt + black)
  for k in range(7) {
    let v = 0.5 + k * 0.1
    draw.line(P(82, ly(v)), P(90, ly(v)), stroke: 0.8pt + black)
    draw.content(P(76, ly(v)), text(size: 8.5pt)[#v], anchor: "mid-east")
  }
  for k in range(5) {
    let d = k * 0.5
    draw.line(P(lx(d), 470), P(lx(d), 462), stroke: 0.8pt + black)
    draw.content(P(lx(d), 488), text(size: 8.5pt)[#d], anchor: "center")
  }
  draw.content(P(330, 518), text(size: 11pt)[剂量 (Gy)], anchor: "center")
  draw.content(P(32, 270), rotate(-90deg, reflow: true, text(size: 11pt)[存活分数]), anchor: "center")

  // ================= 高剂量 LQ 外推虚线 =================
  draw.line(P(lx(0), ly(1.0)), P(lx(2.0), ly(0.80)), stroke: (paint: c-blue, thickness: 1.4pt, dash: "dashed"))

  // ================= 诱导修复模型拟合曲线 =================
  let ir = ((0, 1.0), (0.05, 0.97), (0.1, 0.94), (0.15, 0.91), (0.2, 0.88), (0.3, 0.855),
    (0.4, 0.84), (0.5, 0.825), (0.75, 0.795), (1.0, 0.77), (1.25, 0.74), (1.5, 0.71),
    (1.75, 0.675), (2.0, 0.61))
  let pts = ()
  for (d, v) in ir { pts.push(P(lx(d), ly(v))) }
  draw.line(..pts, stroke: 2pt + c-purp)

  // ================= 数据点与误差棒 =================
  for (d, v, eh) in ((0, 1.0, 0), (0.1, 0.95, 0.02), (0.15, 0.90, 0.02), (0.2, 0.88, 0.02),
    (0.5, 0.85, 0.015), (0.75, 0.79, 0.015), (1.0, 0.785, 0.012), (1.25, 0.745, 0.015),
    (1.5, 0.72, 0.015), (1.75, 0.68, 0.012), (2.0, 0.60, 0.012)) {
    let x = lx(d)
    let y = ly(v)
    if eh > 0 {
      draw.line(P(x, ly(v + eh)), P(x, ly(v - eh)), stroke: 0.8pt + black)
      draw.line(P(x - 5, ly(v + eh)), P(x + 5, ly(v + eh)), stroke: 0.8pt + black)
      draw.line(P(x - 5, ly(v - eh)), P(x + 5, ly(v - eh)), stroke: 0.8pt + black)
    }
    draw.circle(P(x, y), radius: 3.5 * u, fill: black, stroke: none)
  }

  // ================= 标注 =================
  // 高剂量 LQ 外推
  draw.content(P(660, 140), text(size: 9.5pt, fill: c-blue)[高剂量 LQ 外推], anchor: "center")
  draw.line(P(600, 155), P(325, 208), stroke: 1pt + c-blue)
  draw.line(P(325, 208), P(337, 203), stroke: 1pt + c-blue)
  draw.line(P(325, 208), P(338, 211), stroke: 1pt + c-blue)
  // 诱导修复模型拟合
  draw.content(P(660, 400), text(size: 9.5pt, fill: c-purp)[诱导修复模型拟合], anchor: "center")
  draw.line(P(600, 388), P(470, 332), stroke: 1pt + c-purp)
  draw.line(P(470, 332), P(482, 333), stroke: 1pt + c-purp)
  draw.line(P(470, 332), P(479, 341), stroke: 1pt + c-purp)
  // HRS
  draw.content(P(250, 105), text(size: 9.5pt)[低剂量超敏感（HRS）], anchor: "center")
  draw.line(P(200, 118), P(140, 200), stroke: 1pt + black)
  draw.line(P(140, 200), P(151, 192), stroke: 1pt + black)
  draw.line(P(140, 200), P(152, 202), stroke: 1pt + black)
  // IRR
  draw.content(P(420, 400), text(size: 9.5pt)[诱导放射抗性（IRR）], anchor: "center")
  draw.line(P(395, 386), P(350, 300), stroke: 1pt + black)
  draw.line(P(350, 300), P(360, 308), stroke: 1pt + black)
  draw.line(P(350, 300), P(346, 312), stroke: 1pt + black)
  // 低剂量/高剂量斜率
  draw.content(P(185, 300), text(size: 10pt, fill: c-purp)[α#sub[s]], anchor: "center")
  draw.line(P(155, 286), P(118, 195), stroke: 1pt + c-purp)
  draw.content(P(520, 250), text(size: 10pt, fill: c-purp)[α#sub[r]], anchor: "center")
  draw.line(P(510, 262), P(485, 345), stroke: 1pt + c-purp)
})