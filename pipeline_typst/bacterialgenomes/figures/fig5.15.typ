// =====================================================================
// 图 5.15 —— 沿 ori-ter 轴维持基因剂量的染色体重排
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.15.png（842×590）
// 左：D_inter（L ↔ R 易位基因对距离）的密度分布；实线为观测值，虚线为随机预期。
// 中上插图：环状染色体示意（O/L/R/T 四区，ori–ter 轴，虚线段表示对称区间）。
// 右上柱：D_inter ≤ 0.1 的基因百分比，L↔R 约 75%，Random 约 38%。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 842
#set page(width: W * 1cm, height: 590 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 主图坐标映射：x 0..0.52 → 175..818；y 0..14 → 468..22
#let mx(v) = 175 + (v - 0) / 0.52 * (818 - 175)
#let my(v) = 468 - v / 14 * (468 - 22)

// 观测密度曲线（逐点量取，自 0.005 起）
#let solid = (
  (0.004, 0.6), (0.006, 2.0), (0.008, 3.5), (0.010, 6.0), (0.012, 8.2), (0.014, 9.6),
  (0.016, 10.8), (0.018, 12.0), (0.020, 13.0), (0.022, 13.8), (0.024, 13.0), (0.027, 11.2),
  (0.030, 9.6), (0.034, 8.5), (0.040, 7.8), (0.047, 7.7), (0.055, 7.7), (0.063, 6.9),
  (0.073, 5.9), (0.080, 5.0), (0.088, 4.7), (0.095, 3.7), (0.105, 3.2), (0.118, 2.9),
  (0.130, 2.3), (0.145, 1.9), (0.160, 1.9), (0.172, 1.6), (0.185, 1.75), (0.200, 1.65),
  (0.215, 1.4), (0.230, 1.15), (0.250, 1.0), (0.270, 0.75), (0.290, 0.85), (0.310, 0.55),
  (0.330, 0.5), (0.350, 0.42), (0.380, 0.35), (0.420, 0.18), (0.470, 0.12), (0.510, 0.05),
)
// 随机预期虚线：先升后线性衰减
#let dashed = (
  (0.004, 0.0), (0.012, 1.6), (0.020, 3.0), (0.030, 3.9), (0.040, 4.05), (0.050, 4.0),
  (0.100, 3.6), (0.200, 2.8), (0.300, 2.0), (0.400, 1.2), (0.500, 0.35), (0.530, 0.0),
)

#context canvas({
  draw.rect(P(0, 0), P(842, 590), fill: white, stroke: none)

  // ---------------- 主坐标轴 ----------------
  draw.line(P(160, 18), P(160, 468), stroke: 0.8pt)
  draw.line(P(160, 468), P(830, 468), stroke: 0.8pt)
  for (v, lab) in ((0.0, "0.0"), (0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3"), (0.4, "0.4"), (0.5, "0.5")) {
    draw.line(P(mx(v), 468), P(mx(v), 474), stroke: 0.7pt)
    draw.content(P(mx(v), 480), text(size: 10pt)[#lab], anchor: "center")
  }
  for v in range(0, 15, step: 2) {
    draw.line(P(160, my(v)), P(166, my(v)), stroke: 0.7pt)
    draw.content(P(152, my(v)), text(size: 10pt)[#v], anchor: "east")
  }
  // 轴标题
  draw.content(P(60, 245), text(size: 11pt, rotate(-90deg, reflow: true)[密度]), anchor: "center")
  draw.content(P(500, 545), text(size: 11pt)[D#sub[inter] (L \<--> R)], anchor: "center")

  // 实线：折线连接各采样点
  for i in range(solid.len() - 1) {
    let a = solid.at(i)
    let b = solid.at(i + 1)
    draw.line(P(mx(a.at(0)), my(a.at(1))), P(mx(b.at(0)), my(b.at(1))), stroke: 1.4pt)
  }
  // 虚线：随机预期
  for i in range(dashed.len() - 1) {
    let a = dashed.at(i)
    let b = dashed.at(i + 1)
    draw.line(P(mx(a.at(0)), my(a.at(1))), P(mx(b.at(0)), my(b.at(1))), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  }

  // ---------------- 环状染色体插图 ----------------
  let cx = 482
  let cy = 165
  let r = 92
  // 顶/底主轴标记 ori 与 ter
  draw.content(P(cx, cy - r - 26), text(size: 11pt, weight: "bold")[ori], anchor: "center")
  draw.content(P(cx, cy + r + 26), text(size: 11pt, weight: "bold")[ter], anchor: "center")
  draw.line(P(cx, cy - r - 16), P(cx, cy - r - 2), stroke: 2pt)
  draw.line(P(cx, cy + r + 16), P(cx, cy + r + 2), stroke: 2pt)
  // 四个弧段：红（上，O 区）、深灰（左上 L）、绿（右 R）、深蓝（左下）
  // CeTZ 弧：position 为起点（椭圆上），角度为 y 向上坐标系
  // 角度：屏幕上方 = 90°；左侧 180°；右侧 0°；下 270°
  // 用密集折线绘制圆弧（每 1° 一段），屏幕角度：0°=右、90°=上、180°=左、270°=下
  let arc-seg(start-deg, end-deg, col, thick) = {
    let pt(deg) = (cx + r * calc.cos(deg * 1deg), cy - r * calc.sin(deg * 1deg))
    let n = calc.abs(end-deg - start-deg) + 1
    for i in range(0, int(n)) {
      let a1 = start-deg + (end-deg - start-deg) * i / n
      let a2 = start-deg + (end-deg - start-deg) * (i + 1) / n
      draw.line(P(..pt(a1)), P(..pt(a2)), stroke: (paint: col, thickness: thick))
    }
  }
  // 上红弧：95°→175°? 顶段从 100° 到 80° 横跨 ori；左上深灰从 80° 到 180°；
  // 右侧绿弧 0°→-80°（-80 = 280°），左下深蓝 180°→262°；底部蓝段 262°→278°
  arc-seg(108, 72, rgb("#e31a1c"), 5pt)   // 顶部红段（含 ori 上方）
  arc-seg(108, 180, rgb("#3b3b3b"), 5pt)  // 左上深灰 L
  arc-seg(72, -78, rgb("#1b8a3a"), 5pt)   // 右侧绿 R
  arc-seg(180, 262, rgb("#1f3f8f"), 5pt) // 左下深蓝
  arc-seg(262, 278, rgb("#2b5fd9"), 5pt) // 底部蓝段
  // 圆心附近的区段字母
  draw.content(P(cx, cy - 34), text(size: 11pt)[O], anchor: "center")
  draw.content(P(cx - 126, cy), text(size: 11pt)[L], anchor: "center")
  draw.content(P(cx + 126, cy), text(size: 11pt)[R], anchor: "center")
  draw.content(P(cx, cy + 34), text(size: 11pt)[T], anchor: "center")
  // 内部三条双向虚线箭头（表示 L↔R、O↔T 对称配对区间）
  for (yy, half) in ((-18, 40), (0, 40), (18, 40)) {
    draw.line(P(cx - half, cy + yy), P(cx + half, cy + yy), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
    draw.line(P(cx - half, cy + yy), P(cx - half + 7, cy + yy - 3), stroke: 0.8pt)
    draw.line(P(cx - half, cy + yy), P(cx - half + 7, cy + yy + 3), stroke: 0.8pt)
    draw.line(P(cx + half, cy + yy), P(cx + half - 7, cy + yy - 3), stroke: 0.8pt)
    draw.line(P(cx + half, cy + yy), P(cx + half - 7, cy + yy + 3), stroke: 0.8pt)
  }

  // ---------------- 右上柱状图 ----------------
  let bx0 = 676
  let bx1 = 742
  let by0 = 455
  let by1 = 40
  let bv(v) = by0 - v / 80 * (by0 - by1)
  // 轴
  draw.line(P(bx0 - 18, by0), P(bx0 - 18, by1 - 4), stroke: 0.8pt)
  draw.line(P(bx0 - 18, by0), P(bx1 + 18, by0), stroke: 0.8pt)
  for v in range(0, 81, step: 20) {
    draw.line(P(bx0 - 18, bv(v)), P(bx0 - 12, bv(v)), stroke: 0.7pt)
    draw.content(P(bx0 - 24, bv(v)), text(size: 8.5pt)[#v], anchor: "east")
  }
  // 柱：灰色，约 75%
  draw.rect(P(bx0 + 4, bv(75)), P(bx1 - 4, by0), fill: rgb("#c8c8c8"), stroke: 0.8pt + rgb("#333333"))
  // 右侧 Random 点（约 38%）
  draw.rect(P(bx1 + 16, bv(39.5)), P(bx1 + 34, bv(37.5)), fill: black, stroke: none)
  // 轴标题（旋转）
  draw.content(P(602, 250), text(size: 9.5pt, rotate(-90deg, reflow: true)[Percent genes with D#sub[inter] <= 0.1]), anchor: "center")
  // 下方斜排类别标签
  draw.content(P(bx0 + 34, 505), text(size: 9pt, rotate(40deg, reflow: true)[L \<--> R]), anchor: "center")
  draw.content(P(bx1 + 38, 515), text(size: 9pt, rotate(40deg, reflow: true)[随机]), anchor: "center")
})
