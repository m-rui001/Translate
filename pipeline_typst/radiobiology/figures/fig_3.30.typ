// =====================================================================
// 图 3.30 —— 细胞周期进程与照射后存活曲线
// 原图：pipeline_typst/radiobiology/figures/fig_3.30.png（934×404 px）
// 左：同步化细胞收集后相对细胞数（空心圆/三角）与有丝分裂指数（实心圆）；
// 右：不同时间点（0、5、14、19 h）与随机群体细胞的剂量-存活曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 934
#set page(width: W * 1cm, height: 404 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// ---- 左图坐标映射 ----
#let lx(h) = 75 + (h - 10) * 5.4      // 10..60 h → 75..345 px
#let ly(v) = 360 - (v - 1.0) * 134    // 1.0..3.5 → 360..25 px
// 有丝分裂指数右轴：2..10 → y 340..200
#let my(m) = 340 - (m - 2) * 17.5
// ---- 右图坐标映射（对数纵轴） ----
#let rx(d) = 520 + d / 600 * 390
#let ry(v) = 60 - 130.3 * calc.log(v, base: 10)

#context canvas({
  draw.rect(P(0, 0), P(934, 404), fill: white, stroke: none)

  // ================= 左图 =================
  draw.rect(P(20, 15), P(360, 360), fill: none, stroke: 1.2pt + black)
  // 左轴刻度
  for k in range(6) {
    let v = 1.0 + k * 0.5
    let y = ly(v)
    draw.line(P(20, y), P(28, y), stroke: 1pt + black)
  }
  // 标注轴刻度（直接用数字）
  for (k, t) in ((0, "1.0"), (1, "1.5"), (2, "2.0"), (3, "2.5"), (4, "3.0"), (5, "3.5")) {
    draw.content(P(14, ly(1.0 + k * 0.5)), text(size: 7.5pt)[#t], anchor: "mid-east")
  }
  for k in range(6) {
    let h = 10 + k * 10
    let x = lx(h)
    draw.line(P(x, 360), P(x, 352), stroke: 1pt + black)
    draw.content(P(x, 376), text(size: 7.5pt)[#h], anchor: "center")
  }
  draw.content(P(190, 396), text(size: 8.5pt)[收集后时间 (h)], anchor: "center")
  draw.content(P(6, 188), rotate(-90deg, reflow: true, text(size: 8.5pt)[相对细胞数]), anchor: "center")

  // 右轴（% Mitoses）2..10
  draw.line(P(338, 340), P(356, 340), P(356, 200), stroke: 1pt + black)
  for k in range(5) {
    let m = 2 + k * 2
    let y = my(m)
    draw.line(P(356, y), P(348, y), stroke: 1pt + black)
    draw.content(P(360, y), text(size: 7.5pt)[#m], anchor: "mid-west")
  }
  draw.content(P(380, 215), rotate(-90deg, reflow: true, text(size: 7.5pt)[有丝分裂 (%)]), anchor: "center")

  // 相对细胞数：直线（空心三角）
  draw.line(P(lx(3), ly(1.0)), P(lx(54), ly(3.2)), stroke: 1.2pt + black)
  for (h, v) in ((3, 1.0), (8, 1.2), (17, 1.6), (23, 1.85), (32, 2.1), (47, 2.9), (54, 3.2)) {
    // 空心三角形
    let x = lx(h)
    let y = ly(v)
    draw.line(P(x - 5, y + 5), P(x + 5, y + 5), P(x, y - 5), fill: white, stroke: 1pt + black, close: true)
  }
  // 相对细胞数：拟合曲线（空心圆）
  let cellcurve = ((3, 1.0), (10, 1.01), (15, 1.03), (18, 1.06), (20, 1.10), (21, 1.22), (22, 1.45),
    (24, 1.75), (27, 1.88), (30, 1.92), (33, 1.98), (36, 2.05), (39, 2.12), (45, 2.55), (52, 3.15), (54, 3.25))
  let pts = ()
  for (h, v) in cellcurve { pts.push(P(lx(h), ly(v))) }
  draw.line(..pts, stroke: 1.2pt + black)
  for (h, v) in ((10, 1.01), (15, 1.03), (18, 1.06), (20, 1.10), (21, 1.22), (22, 1.45), (24, 1.75),
    (27, 1.88), (30, 1.92), (33, 1.98), (36, 2.05), (39, 2.12), (45, 2.55), (52, 3.15), (54, 3.2)) {
    draw.circle(P(lx(h), ly(v)), radius: 3.2 * u, fill: white, stroke: 1pt + black)
  }
  // 误差棒（52 h 处的上与下）
  draw.line(P(lx(52), ly(3.15)), P(lx(52), ly(3.35)), stroke: 1pt + black)
  draw.line(P(lx(52), ly(3.15)), P(lx(52), ly(2.95)), stroke: 1pt + black)

  // 有丝分裂指数曲线（实心圆）
  let mit = ((4, 2.4), (15, 2.4), (19, 2.7), (20.5, 4.0), (21.5, 6.6), (22.5, 7.8), (24, 6.0),
    (25, 4.2), (26, 2.8), (28, 2.0), (32, 1.5), (36, 1.5), (37, 2.0), (40, 4.6))
  let mpts = ()
  for (h, m) in mit { mpts.push(P(lx(h), my(m))) }
  draw.line(..mpts, stroke: 1.2pt + black)
  for (h, m) in mit {
    if h != 4 and h != 15 and h != 32 and h != 36 {
      draw.circle(P(lx(h), my(m)), radius: 3.2 * u, fill: black, stroke: none)
    }
  }
  // 左侧水平虚线段（3–16 h）
  draw.line(P(lx(3), my(2.4)), P(lx(15), my(2.4)), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  for (h, m) in ((3, 2.4), (8, 2.4), (15, 2.4)) {
    draw.circle(P(lx(h), my(m)), radius: 3.2 * u, fill: black, stroke: none)
  }
  // 虚线：40 h 处上冲（点线）
  draw.line(P(lx(36), my(2.0)), P(lx(40), my(4.6)), stroke: (paint: black, thickness: 1pt, dash: "densely-dashed"))
  draw.circle(P(lx(40), my(4.6)), radius: 3.2 * u, fill: black, stroke: none)

  // ================= 右图 =================
  draw.rect(P(520, 20), P(910, 360), fill: none, stroke: 1.2pt + black)
  // 对数纵轴刻度 0.005..3.0
  for (t, v) in (("0.005", 0.005), ("0.01", 0.01), ("0.02", 0.02), ("0.05", 0.05), ("0.1", 0.1),
    ("0.2", 0.2), ("0.5", 0.5), ("1.0", 1.0), ("2.0", 2.0), ("3.0", 3.0)) {
    let y = ry(v)
    draw.line(P(520, y), P(528, y), stroke: 1pt + black)
    draw.content(P(514, y), text(size: 7.5pt)[#t], anchor: "mid-east")
  }
  for k in range(7) {
    let d = k * 100
    let x = rx(d)
    draw.line(P(x, 360), P(x, 352), stroke: 1pt + black)
    draw.content(P(x, 376), text(size: 7.5pt)[#d], anchor: "center")
  }
  draw.content(P(715, 396), text(size: 8.5pt)[剂量 (rads)], anchor: "center")
  draw.content(P(495, 190), rotate(-90deg, reflow: true, text(size: 8.5pt)[存活分数]), anchor: "center")

  // 五条存活曲线：(标签, 各点(剂量, 存活分数))
  let curves = (
    ("5 h", ((0, 1.0), (290, 0.34), (400, 0.20), (500, 0.11))),
    ("19 h", ((0, 1.0), (290, 0.29), (400, 0.16), (500, 0.075))),
    ("14 h", ((0, 1.0), (290, 0.19), (400, 0.075), (500, 0.043))),
    ("随机", ((0, 1.0), (290, 0.13), (400, 0.030), (500, 0.012))),
    ("0 h", ((0, 1.0), (190, 0.10), (290, 0.021), (380, 0.006))),
  )
  for (name, ptsd) in curves {
    let ps = ()
    for (d, v) in ptsd { ps.push(P(rx(d), ry(v))) }
    draw.line(..ps, stroke: 1.2pt + black)
    for (d, v) in ptsd {
      if d != 0 { draw.circle(P(rx(d), ry(v)), radius: 3.2 * u, fill: black, stroke: none) }
    }
  }
  // 曲线标签
  draw.content(P(915, 182), text(size: 8pt)[5 h], anchor: "mid-west")
  draw.content(P(915, 218), text(size: 8pt)[19 h], anchor: "mid-west")
  draw.content(P(915, 262), text(size: 8pt)[14 h], anchor: "mid-west")
  draw.content(P(870, 330), text(size: 8pt)[随机群体], anchor: "center")
  draw.content(P(870, 372), text(size: 8pt)[0 h], anchor: "center")
})
