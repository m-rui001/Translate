// 图 12.29 N=5 线列阵的 |H(θ)| 随波束扫描角变化（实线、虚线、点线三种工况）
#set page(width: 12.6cm, height: 10.56cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 741
#let H = 621
#let u = 12.6 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x 0..90°（左 75，右 680）；y 0..1（底 540，顶 35）
#let gx(d) = 75 + 605 * d / 90
#let gy(v) = 540 - 505 * v

// 分段线性控制点生成折线
#let poly(ctrl, step: 0.4) = {
  let pts = ()
  for i in range(ctrl.len() - 1) {
    let (x0, y0) = ctrl.at(i)
    let (x1, y1) = ctrl.at(i + 1)
    let n = int(calc.max(1, (x1 - x0) / step))
    for j in range(n) {
      let t = j / n
      pts.push(P(gx(x0 + (x1 - x0) * t), gy(calc.max(0, y0 + (y1 - y0) * t))))
    }
  }
  let (x0, y0) = ctrl.at(ctrl.len() - 1)
  pts.push(P(gx(x0), gy(y0)))
  pts
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(75, 35), P(75, 540), stroke: 1.3pt + ink)
  draw.line(P(75, 540), P(680, 540), stroke: 1.3pt + ink)
  // x 刻度 0..90 步长 10
  for k in range(10) {
    draw.line(P(gx(k * 10), 540), P(gx(k * 10), 532), stroke: 1pt + ink)
    draw.content(P(gx(k * 10), 560), anchor: "center", text(size: 10pt)[#(k * 10)])
  }
  // y 刻度 0..1 步长 0.2
  for k in range(6) {
    draw.line(P(67, gy(k * 0.2)), P(75, gy(k * 0.2)), stroke: 1pt + ink)
    draw.content(P(60, gy(k * 0.2)), anchor: "east", text(size: 10pt)[#(if k == 0 { "0" } else { str(k / 5) })])
  }
  draw.content(P(380, 598), anchor: "center", text(size: 12pt)[波束控制角（度）])
  draw.content(P(28, 285), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$|H(theta)|$]))
  // 实线：0° 附近主瓣 + 小旁瓣 + 70° 左右宽瓣
  let solid = (
    (0, 1.0), (2, 0.78), (4, 0.42), (6, 0.24), (9, 0.22), (12, 0.18), (15, 0.12),
    (17, 0.18), (19, 0.22), (21, 0.05), (23, 0.09), (25, 0.11), (27, 0.06), (29, 0.11),
    (31, 0.10), (34, 0.02), (36, 0.08), (38, 0.10), (40, 0.05), (42, 0.07), (45, 0.09),
    (48, 0.06), (50, 0.11), (52, 0.13), (55, 0.11), (57, 0.10), (60, 0.07), (62, 0.15),
    (65, 0.02), (68, 0.12), (71, 0.21), (74, 0.21), (77, 0.16), (80, 0.10), (83, 0.05),
    (86, 0.02), (90, 0.01)
  )
  // 虚线：30° 与 60° 两个强瓣及中间小瓣
  let dashed = (
    (0, 0.06), (4, 0.0), (8, 0.04), (12, 0.0), (15, 0.06), (18, 0.02), (20, 0.14),
    (21, 0.22), (22, 0.06), (24, 0.12), (26, 0.1), (27, 0.3), (28, 0.7), (30, 1.0),
    (32, 0.72), (34, 0.42), (36, 0.26), (39, 0.15), (42, 0.09), (44, 0.09), (45, 0.22),
    (47, 0.06), (49, 0.2), (50, 0.07), (52, 0.13), (54, 0.08), (56, 0.16), (57, 0.5),
    (58, 0.85), (60, 1.0), (62, 0.85), (64, 0.55), (66, 0.2), (68, 0.28), (70, 0.1),
    (72, 0.05), (74, 0.17), (76, 0.04), (78, 0.0), (80, 0.08), (83, 0.13), (86, 0.15),
    (90, 0.16)
  )
  // 点线：小瓣 + 62° 后单调上升至 1
  let dotted = (
    (0, 0.13), (5, 0.12), (10, 0.14), (15, 0.15), (20, 0.11), (25, 0.09), (30, 0.08),
    (35, 0.07), (40, 0.08), (44, 0.12), (46, 0.06), (48, 0.09), (51, 0.12), (54, 0.08),
    (56, 0.22), (57, 0.2), (58, 0.10), (60, 0.06), (62, 0.10), (64, 0.30), (66, 0.55),
    (68, 0.78), (70, 0.88), (72, 0.94), (75, 0.98), (80, 1.0), (90, 1.0)
  )
  draw.line(..poly(dotted), stroke: 1.3pt + ink, dash: "dotted")
  draw.line(..poly(dashed), stroke: 1.4pt + ink, dash: "dashed")
  draw.line(..poly(solid), stroke: 1.6pt + ink)
})
