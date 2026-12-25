// 图 12.35 无限障板圆形活塞的辐射阻抗函数 R1(ka)（实线）与 X1(ka)（虚线）随 2ka 变化
#set page(width: 12.6cm, height: 8.58cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 874
#let H = 595
#let u = 12.6 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x 0..16（左 100，右 852）；y 0..1.2（底 500，顶 55）
#let gx(v) = 100 + 752 * v / 16
#let gy(v) = 500 - 445 * v / 1.2

// 分段折线（从原图曲线量取的关键控制点，并线性插值增加平滑度）
#let samp(ctrl) = {
  let pts = ()
  for i in range(ctrl.len() - 1) {
    let (x0, y0) = ctrl.at(i)
    let (x1, y1) = ctrl.at(i + 1)
    let n = 12
    for j in range(n) {
      let t = j / n
      pts.push(P(gx(x0 + (x1 - x0) * t), gy(y0 + (y1 - y0) * t)))
    }
  }
  let (x0, y0) = ctrl.at(ctrl.len() - 1)
  pts.push(P(gx(x0), gy(y0)))
  pts
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 网格与坐标轴
  for k in range(1, 7) {
    draw.line(P(100, gy(k * 0.2)), P(852, gy(k * 0.2)), stroke: 0.4pt + luma(175))
  }
  draw.line(P(100, 55), P(100, 500), stroke: 1.3pt + ink)
  draw.line(P(100, 500), P(852, 500), stroke: 1.3pt + ink)
  draw.content(P(476, 28), anchor: "center", text(size: 12pt)[障板活塞辐射阻抗函数])
  // x 刻度 0..16 步长 2
  for k in range(9) {
    draw.line(P(gx(k * 2), 500), P(gx(k * 2), 492), stroke: 1pt + ink)
    draw.content(P(gx(k * 2), 522), anchor: "center", text(size: 10pt)[#(k * 2)])
  }
  // y 刻度 0..1.2 步长 0.2
  for k in range(7) {
    draw.line(P(92, gy(k * 0.2)), P(100, gy(k * 0.2)), stroke: 1pt + ink)
    draw.content(P(84, gy(k * 0.2)), anchor: "east", text(size: 10pt)[#(calc.round(k * 0.2 * 10) / 10)])
  }
  draw.content(P(480, 575), anchor: "center", text(size: 12pt)[$2(k a)$])
  draw.content(P(30, 280), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$R_1(k a)$ 和 $X_1(k a)$]))
  // R1 实线控制点
  let r1 = ((0, 0), (0.5, 0.02), (1, 0.12), (1.5, 0.26), (2, 0.45), (2.5, 0.66), (3, 0.85), (3.5, 0.98), (4, 1.06), (4.5, 1.11), (5, 1.13), (5.5, 1.13), (6, 1.11), (6.5, 1.08), (7, 1.04), (7.5, 1.01), (8, 0.97), (8.5, 0.94), (9, 0.93), (9.5, 0.94), (10, 0.97), (10.5, 1.0), (11, 1.03), (11.5, 1.04), (12, 1.04), (12.5, 1.03), (13, 1.01), (13.5, 0.99), (14, 0.965), (14.5, 0.96), (15, 0.97), (15.5, 0.985), (16, 0.99))
  draw.line(..samp(r1), stroke: 1.5pt + ink)
  // X1 虚线控制点
  let x1 = ((0, 0), (0.5, 0.1), (1, 0.24), (1.5, 0.42), (2, 0.58), (2.5, 0.68), (2.8, 0.69), (3.2, 0.66), (3.6, 0.6), (4, 0.53), (4.5, 0.44), (5, 0.34), (5.5, 0.25), (6, 0.17), (6.5, 0.12), (7, 0.095), (7.5, 0.09), (8, 0.11), (8.5, 0.14), (9, 0.17), (9.5, 0.185), (10, 0.185), (10.5, 0.17), (11, 0.145), (11.5, 0.12), (12, 0.1), (12.5, 0.085), (13, 0.07), (13.5, 0.062), (14, 0.058), (14.5, 0.065), (15, 0.08), (15.5, 0.095), (16, 0.105))
  draw.line(..samp(x1), stroke: 1.5pt + ink, dash: "dashed")
})
