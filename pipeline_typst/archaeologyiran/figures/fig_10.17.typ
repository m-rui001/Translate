// =====================================================================
// 图 10.17 —— 美索不达米亚粉尘活动、区域气候代用指标与考古聚落事件对比图
// 原图：figures/fig_10.17.jpg（496×712）
// 说明：上（a） Mesopotamian Dust Activity：i. GZ14-1 Mg/Ca，ii. 阿曼湾白云石
//       平均含量（%wt）；中（b） Regional Climate：i. GZ14-1 δ18O，ii. Jeita 洞
//       δ18O，iii. Soreq 洞 δ13C，iv. G ruber δ18O；下（c）考古聚落事件时间轴。
//       横轴为 Age (ka b1950)；两条灰色竖带对应 4.0–4.2 与 4.4–4.5 ka。
//       曲线数据按原图走势逐段量取近似（锯齿细节略作简化）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 496
#let H = 712
#let u = 11.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.4pt, lang: "zh", region: "cn")

#let blue = rgb("#2b3ea8")
#let bandc = rgb("#c9c9c9")

// 年代 → 像素 x（3.7–5.0 ka 映射到 63–430）
#let Xa(a) = 63 + (a - 3.7) * (430 - 63) / 1.3

// 折线（数据为 (age, 屏幕 y) 对）
#let curve(pts, th: 0.55pt, col: black) = {
  let arr = ()
  for (a, yy) in pts { arr.push(P(Xa(a), yy)) }
  draw.line(..arr, stroke: (paint: col, thickness: th, join: "round"))
}
// 分段阶梯线（东西向）
#let steps(pts, th: 0.55pt) = {
  if pts.len() < 2 { return }
  for i in range(0, pts.len() - 1) {
    let (a1, y1) = pts.at(i)
    let (a2, y2) = pts.at(i + 1)
    draw.line(P(Xa(a1), y1), P(Xa(a2), y1), stroke: (paint: black, thickness: th))
    draw.line(P(Xa(a2), y1), P(Xa(a2), y2), stroke: (paint: black, thickness: th))
  }
}
// 蓝色误差棒与中心点（age 为中心，hw 为半宽，yy 为像素 y）
#let errbar(a, hw, yy) = {
  draw.line(P(Xa(a - hw), yy), P(Xa(a + hw), yy), stroke: (paint: blue, thickness: 0.55pt))
  draw.line(P(Xa(a - hw), yy - 3), P(Xa(a - hw), yy + 3), stroke: (paint: blue, thickness: 0.55pt))
  draw.line(P(Xa(a + hw), yy - 3), P(Xa(a + hw), yy + 3), stroke: (paint: blue, thickness: 0.55pt))
  draw.circle(P(Xa(a), yy), radius: 1.9 * u, fill: blue, stroke: none)
}
// 水平线段
#let hl(x1, y1, x2, y2, th: 0.5pt, col: black) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: th))
}
// 文字
#let t(x, y, s, s1: 5.4pt, anchor: "center", st: "normal") = {
  draw.content(P(x, y), text(size: s1, style: st)[#s], anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 灰色竖带（4.0–4.2 与 4.4–4.5 ka） ----------------
  draw.rect(P(Xa(4.0), 10), P(Xa(4.2), 235), fill: bandc, stroke: none)
  draw.rect(P(Xa(4.4), 10), P(Xa(4.5), 235), fill: bandc, stroke: none)
  draw.rect(P(Xa(4.0), 250), P(Xa(4.2), 600), fill: bandc, stroke: none)
  draw.rect(P(Xa(4.4), 250), P(Xa(4.5), 600), fill: bandc, stroke: none)

  // ================= 面板 a：Mesopotamia Dust Activity =================
  draw.rect(P(62, 10), P(430, 235), fill: none, stroke: (paint: black, thickness: 0.65pt))
  hl(62, 136, 430, 136, th: 0.5pt)
  t(80, 26, "i.", s1: 7.0pt, st: "italic")
  t(80, 156, "ii.", s1: 7.0pt, st: "italic")

  // a.i 阈值虚线（3sd / avg.）
  draw.line(P(62, 58), P(430, 58), stroke: (paint: black, thickness: 0.45pt, dash: (4pt, 2pt)))
  draw.line(P(62, 108), P(430, 108), stroke: (paint: black, thickness: 0.45pt, dash: (4pt, 2pt)))
  t(428, 54, "3sd", s1: 5.2pt, anchor: "east")
  t(428, 104, "平均", s1: 5.2pt, anchor: "east")

  // a.i GZ14-1 Mg/Ca 曲线（y: 0.9→115，1.4→40）
  let Ymg(v) = 115 - (v - 0.9) * 150
  let mg = (
    (3.72, 1.00), (3.73, 1.08), (3.75, 0.95), (3.78, 0.92), (3.82, 0.98),
    (3.86, 1.02), (3.90, 1.10), (3.92, 1.16), (3.95, 1.12), (3.98, 1.10),
    (4.00, 1.22), (4.02, 1.30), (4.05, 1.34), (4.07, 1.38), (4.10, 1.30),
    (4.12, 1.36), (4.15, 1.28), (4.18, 1.20), (4.20, 1.22), (4.22, 1.10),
    (4.25, 0.95), (4.28, 0.98), (4.30, 1.02), (4.33, 1.08), (4.35, 1.05),
    (4.37, 1.15), (4.40, 1.22), (4.42, 1.28), (4.45, 1.30), (4.48, 1.34),
    (4.50, 1.36), (4.52, 1.30), (4.55, 1.36), (4.58, 1.32), (4.60, 1.22),
    (4.62, 1.12), (4.65, 1.00), (4.67, 1.08), (4.70, 1.16), (4.72, 1.20),
    (4.74, 1.10), (4.76, 1.26), (4.78, 1.16), (4.80, 1.28), (4.82, 1.18),
    (4.84, 1.22), (4.86, 1.05), (4.88, 1.12), (4.90, 1.06), (4.92, 1.10),
    (4.94, 1.18), (4.96, 1.06), (4.98, 1.12), (5.00, 1.08),
  )
  let mgpts = ()
  for (a, v) in mg { mgpts.push((a, Ymg(v))) }
  curve(mgpts)

  // a.i 蓝色误差棒
  for (a, hw) in ((3.82, 0.045), (3.88, 0.03), (4.01, 0.06), (4.12, 0.035), (4.28, 0.04), (4.40, 0.035), (4.47, 0.03), (4.60, 0.05), (4.72, 0.04), (4.85, 0.05), (4.94, 0.03)) {
    errbar(a, hw, 18)
  }

  // a.ii 阿曼湾白云石含量（阶梯，2→222，10→150）
  let Ydo(v) = 222 - (v - 2.0) * 9.0
  let dol = (
    (3.72, 2.2), (3.80, 2.0), (3.88, 2.2), (3.92, 4.0), (3.96, 4.1),
    (4.00, 10.0), (4.10, 10.2), (4.14, 10.1), (4.15, 2.8), (4.18, 2.5),
    (4.25, 2.8), (4.30, 2.6), (4.35, 2.9), (4.40, 2.5), (4.50, 2.6),
    (4.55, 3.2), (4.60, 3.0), (4.70, 2.8), (4.80, 2.7), (4.88, 2.9),
    (4.90, 3.2), (5.00, 3.1),
  )
  let dolpts = ()
  for (a, v) in dol { dolpts.push((a, Ydo(v))) }
  steps(dolpts)
  // 误差棒
  for (a, hw) in ((4.03, 0.06), (4.10, 0.025), (4.38, 0.05), (4.55, 0.03), (4.75, 0.02)) {
    errbar(a, hw, 144)
  }
  // a.ii 右轴刻度
  for (v, yv) in ((10, 150), (8, 168), (6, 186), (4, 204), (2, 222)) {
    t(435, yv, str(v), s1: 5.4pt, anchor: "west")
  }
  // a.i 右轴刻度
  t(435, 40, "1.4", s1: 5.4pt, anchor: "west")
  t(435, 111, "0.9", s1: 5.4pt, anchor: "west")

  // 面板 a 轴标题
  draw.content(P(24, 150), text(size: 6.2pt, rotate(-90deg, reflow: true)[美索不达米亚粉尘活动:]), anchor: "center")
  t(12, 132, "a.", s1: 7.4pt, anchor: "center")
  draw.content(P(468, 78), text(size: 5.6pt, rotate(-90deg, reflow: true)[GZ14-1 Mg/Ca (mmol/mol)]), anchor: "center")
  draw.content(P(468, 190), text(size: 5.6pt, rotate(-90deg, reflow: true)[阿曼湾白云石平均含量 %wt]), anchor: "center")

  // ================= 面板 b：Regional Climate =================
  draw.rect(P(62, 250), P(430, 600), fill: none, stroke: (paint: black, thickness: 0.65pt))
  hl(62, 366, 430, 366, th: 0.5pt)
  hl(62, 456, 430, 456, th: 0.5pt)
  hl(62, 530, 430, 530, th: 0.5pt)
  t(80, 264, "i.", s1: 7.0pt, st: "italic")
  t(80, 384, "ii.", s1: 7.0pt, st: "italic")
  t(84, 470, "iii.", s1: 7.0pt, st: "italic")
  t(88, 548, "iv.", s1: 7.0pt, st: "italic")

  // b.i GZ14-1 δ18O（-7.4→282，-8.2→358）
  let Yb1(v) = 282 - (v + 7.4) * 95
  let b1 = (
    (3.72, -8.10), (3.76, -8.15), (3.80, -8.05), (3.84, -8.02), (3.88, -8.00),
    (3.92, -7.95), (3.95, -7.90), (3.98, -7.85), (4.00, -7.80), (4.03, -7.75),
    (4.05, -7.70), (4.08, -7.65), (4.10, -7.60), (4.13, -7.55), (4.16, -7.45),
    (4.17, -7.35), (4.20, -7.50), (4.23, -7.55), (4.26, -7.60), (4.30, -7.55),
    (4.33, -7.65), (4.36, -7.60), (4.40, -7.70), (4.42, -7.50), (4.44, -7.45),
    (4.46, -7.48), (4.48, -7.55), (4.50, -7.45), (4.52, -7.55), (4.55, -7.70),
    (4.58, -7.80), (4.60, -7.95), (4.62, -8.05), (4.65, -8.15), (4.67, -7.95),
    (4.70, -8.10), (4.72, -7.90), (4.75, -8.00), (4.78, -8.15), (4.80, -7.95),
    (4.82, -8.10), (4.85, -8.00), (4.88, -8.10), (4.90, -8.20), (4.92, -8.00),
    (4.94, -8.15), (4.97, -8.05), (5.00, -8.00),
  )
  let b1pts = ()
  for (a, v) in b1 { b1pts.push((a, Yb1(v))) }
  curve(b1pts)
  for (a, hw) in ((3.86, 0.04), (3.95, 0.03), (4.17, 0.04), (4.34, 0.04), (4.58, 0.04), (4.78, 0.03), (4.95, 0.04)) {
    errbar(a, hw, 380)
  }
  t(435, 282, "−7.4", s1: 5.2pt, anchor: "west")
  t(435, 320, "−7.8", s1: 5.2pt, anchor: "west")
  t(435, 358, "−8.2", s1: 5.2pt, anchor: "west")

  // b.ii Jeita Cave δ18O（-4.9→392，-5.3→448）
  let Yb2(v) = 392 - (v + 4.9) * 140
  let b2 = (
    (3.72, -5.10), (3.80, -5.15), (3.86, -5.20), (3.92, -5.10), (3.96, -5.15),
    (4.00, -4.95), (4.03, -4.90), (4.08, -4.92), (4.12, -4.88), (4.15, -4.90),
    (4.17, -5.15), (4.22, -5.18), (4.28, -5.15), (4.33, -5.10), (4.36, -4.95),
    (4.38, -4.88), (4.42, -4.90), (4.45, -4.95), (4.48, -4.90), (4.50, -4.85),
    (4.52, -4.95), (4.55, -5.10), (4.58, -5.15), (4.62, -5.10), (4.65, -5.05),
    (4.68, -4.95), (4.70, -5.05), (4.72, -5.20), (4.75, -5.25), (4.78, -5.30),
    (4.80, -5.35), (4.82, -5.25), (4.85, -5.30), (4.88, -5.35), (4.90, -5.20),
    (4.93, -5.15), (4.96, -5.05), (5.00, -5.00),
  )
  let b2pts = ()
  for (a, v) in b2 { b2pts.push((a, Yb2(v))) }
  curve(b2pts)
  for (a, hw) in ((4.15, 0.06), (4.20, 0.04), (4.42, 0.05), (4.55, 0.05), (4.75, 0.06), (4.92, 0.04)) {
    errbar(a, hw, 450)
  }
  t(435, 392, "−4.9", s1: 5.2pt, anchor: "west")
  t(435, 420, "−5.1", s1: 5.2pt, anchor: "west")
  t(435, 448, "−5.3", s1: 5.2pt, anchor: "west")

  // b.iii Soreq Cave δ13C（-10.4→470，-11.6→522）
  let Yb3(v) = 470 - (v + 10.4) * 43.3
  let b3 = (
    (3.72, -10.95), (3.80, -11.00), (3.86, -10.95), (3.90, -10.90), (3.98, -10.95),
    (4.02, -10.55), (4.05, -10.45), (4.09, -10.40), (4.11, -10.90), (4.15, -10.95),
    (4.20, -10.95), (4.25, -11.00), (4.30, -11.05), (4.32, -10.80), (4.35, -10.75),
    (4.38, -10.60), (4.42, -10.65), (4.45, -10.70), (4.47, -10.55), (4.50, -10.50),
    (4.52, -10.70), (4.55, -10.85), (4.60, -10.90), (4.63, -10.85), (4.66, -10.80),
    (4.68, -10.55), (4.70, -10.70), (4.72, -10.85), (4.75, -11.00), (4.78, -11.05),
    (4.80, -11.10), (4.83, -11.15), (4.86, -11.20), (4.88, -11.25), (4.90, -11.10),
    (4.93, -11.05), (4.96, -10.85), (5.00, -10.80),
  )
  let b3pts = ()
  for (a, v) in b3 { b3pts.push((a, Yb3(v))) }
  curve(b3pts)
  for (a, hw) in ((3.88, 0.03), (3.95, 0.02), (4.22, 0.04), (4.35, 0.04), (4.58, 0.04), (4.72, 0.05), (4.90, 0.04), (4.97, 0.03)) {
    errbar(a, hw, 466)
  }
  t(435, 470, "−10.4", s1: 5.2pt, anchor: "west")
  t(435, 487, "−10.8", s1: 5.2pt, anchor: "west")
  t(435, 505, "−11.2", s1: 5.2pt, anchor: "west")
  t(435, 522, "−11.6", s1: 5.2pt, anchor: "west")

  // b.iv G ruber δ18O（0.2→548，-1.0→594）
  let Yb4(v) = 548 - (v - 0.2) * 38.3
  let b4 = (
    (3.96, -0.90), (4.00, -0.85), (4.03, -0.70), (4.05, -0.55), (4.08, -0.45),
    (4.10, -0.35), (4.12, -0.25), (4.14, -0.30), (4.16, -0.15), (4.18, -0.05),
    (4.19, 0.00), (4.20, -0.05), (4.21, -0.10), (4.22, -0.35), (4.24, -0.55),
    (4.26, -0.65), (4.28, -0.70), (4.30, -0.60), (4.32, -0.55), (4.34, -0.45),
    (4.36, -0.55), (4.38, -0.70), (4.40, -0.80), (4.42, -0.75), (4.45, -0.70),
    (4.50, -0.72), (4.56, -0.75), (4.62, -0.78), (4.68, -0.80), (4.72, -0.75),
    (4.74, -0.65), (4.76, -0.55), (4.78, -0.45), (4.80, -0.50), (4.82, -0.65),
    (4.84, -0.75), (4.86, -0.85), (4.88, -0.95), (4.90, -1.05), (4.92, -1.00),
    (4.94, -0.85), (4.96, -0.80), (4.98, -0.90), (5.00, -0.95),
  )
  let b4pts = ()
  for (a, v) in b4 { b4pts.push((a, Yb4(v))) }
  curve(b4pts)
  for (a, hw) in ((3.98, 0.05), (4.06, 0.035), (4.22, 0.04), (4.38, 0.04), (4.55, 0.05), (4.72, 0.04)) {
    errbar(a, hw, 545)
  }
  t(435, 548, "0.2", s1: 5.2pt, anchor: "west")
  t(435, 563, "−0.2", s1: 5.2pt, anchor: "west")
  t(435, 579, "−0.6", s1: 5.2pt, anchor: "west")
  t(435, 594, "−1.0", s1: 5.2pt, anchor: "west")

  // 面板 b 轴标题
  draw.content(P(24, 425), text(size: 6.2pt, rotate(-90deg, reflow: true)[区域气候:]), anchor: "center")
  t(12, 428, "b.", s1: 7.4pt, anchor: "center")
  draw.content(P(468, 320), text(size: 5.4pt, rotate(-90deg, reflow: true)[GZ14-1 δ#super[18]O (‰)]), anchor: "center")
  draw.content(P(468, 420), text(size: 5.4pt, rotate(-90deg, reflow: true)[Jeita Cave δ#super[18]O (‰)]), anchor: "center")
  draw.content(P(468, 496), text(size: 5.4pt, rotate(-90deg, reflow: true)[Soreq Cave δ#super[13]C (‰)]), anchor: "center")
  draw.content(P(468, 570), text(size: 5.4pt, rotate(-90deg, reflow: true)[G ruber δ#super[18]O (‰)]), anchor: "center")

  // ================= 面板 c：Archaeological Settlements =================
  draw.rect(P(62, 612), P(430, 665), fill: none, stroke: (paint: black, thickness: 0.65pt))
  draw.content(P(24, 640), text(size: 5.8pt, rotate(-90deg, reflow: true)[考古聚落:]), anchor: "center")
  t(12, 638, "约", s1: 7.4pt, anchor: "center")

  // 时间轴基线与事件条
  let cy = 648
  draw.line(P(63, cy), P(430, cy), stroke: (paint: black, thickness: 0.55pt))
  // Re-settle Khapur plains
  t(140, 622, "再定居", s1: 4.6pt, st: "italic")
  t(140, 632, "Khapur plains", s1: 4.6pt, st: "italic")
  draw.line(P(63, cy), P(165, cy), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(118, cy - 5), P(118, cy + 5), stroke: (paint: black, thickness: 0.8pt))
  draw.circle(P(132, cy), radius: 2.3 * u, fill: black, stroke: none)
  // End of Akkadian Empire
  t(230, 626, "阿卡德帝国终结", s1: 4.6pt, st: "italic")
  t(230, 636, "帝国", s1: 4.6pt, st: "italic")
  draw.line(P(188, cy), P(240, cy), stroke: (paint: black, thickness: 1.6pt))
  draw.circle(P(220, cy), radius: 2.3 * u, fill: black, stroke: none)
  // Beginning of state-level society
  t(315, 626, "开始 的", s1: 4.6pt, st: "italic")
  t(315, 636, "国家层面社会", s1: 4.6pt, st: "italic")
  draw.line(P(264, cy), P(362, cy), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(305, cy - 5), P(305, cy + 5), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(322, cy - 5), P(322, cy + 5), stroke: (paint: black, thickness: 0.8pt))
  draw.circle(P(325, cy), radius: 2.3 * u, fill: black, stroke: none)
  // Small disperse settlements
  t(375, 626, "小型分散", s1: 4.6pt, st: "italic")
  t(375, 636, "聚落", s1: 4.6pt, st: "italic")
  draw.line(P(365, cy), P(430, cy), stroke: (paint: black, thickness: 1.6pt))

  // ================= 底部横轴 =================
  for i in range(0, 14) {
    let a = 3.7 + i * 0.1
    let x = Xa(a)
    draw.line(P(x, 665), P(x, 672), stroke: (paint: black, thickness: 0.5pt))
    draw.content(P(x, 683), text(size: 5.6pt)[#(calc.round(a, digits: 1))], anchor: "center")
  }
  draw.line(P(62, 665), P(430, 665), stroke: (paint: black, thickness: 0.65pt))
  draw.content(P(246, 702), text(size: 6.4pt)[年代 (ka b1950)], anchor: "center")
})