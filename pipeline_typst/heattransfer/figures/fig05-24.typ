// 图 5.24 两个尺寸不同但相似的物体的形状因子
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 7.69cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1371
#let ph = 767
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ===== 小物体（左） =====
  let c1 = (190.0, 470.0)
  let r1i = 125.0
  let r1o = 350.0
  // 外弧与内弧（四分之一圆，角度 180°→90°）
  let arc(c, r, a0: calc.pi, a1: calc.pi / 2) = {
    let pts = ()
    for j in range(0, 41) {
      let a = a0 + (a1 - a0) * j / 40.0
      pts = pts + (P(c.at(0) + r * calc.cos(a), c.at(1) + r * calc.sin(a)),)
    }
    pts
  }
  draw.line(..arc(c1, r1o), stroke: 3.0pt)
  draw.line(..arc(c1, r1o - 20), stroke: 1.2pt)
  draw.line(..arc(c1, r1i), stroke: 3.0pt)
  // 径向边界
  draw.line(P(c1.at(0), c1.at(1) - r1o), P(c1.at(0), c1.at(1) - r1i), stroke: 3.0pt)
  draw.line(P(c1.at(0) + r1i, c1.at(1)), P(c1.at(0) + r1o, c1.at(1)), stroke: 3.0pt)
  // 两侧剖面线（绝热边界）
  for k in range(0, 14) {
    let yy = c1.at(1) - r1o + 10 + k * 0 + k * 16
    if yy < c1.at(1) - r1i - 8 {
      draw.line(P(c1.at(0) - 4, yy), P(c1.at(0) - 24, yy - 12), stroke: 0.9pt)
    }
  }
  for k in range(0, 8) {
    let xx = c1.at(0) + r1i + 10 + k * 28
    if xx < c1.at(0) + r1o - 6 {
      draw.line(P(xx, c1.at(1) + 4), P(xx + 18, c1.at(1) + 22), stroke: 0.9pt)
    }
  }
  // 内部分格：两条径向线、两条中间等温弧
  for a in (calc.pi * 0.78, calc.pi * 0.58) {
    draw.line(P(c1.at(0) + r1i * calc.cos(a), c1.at(1) + r1i * calc.sin(a)), P(c1.at(0) + r1o * calc.cos(a), c1.at(1) + r1o * calc.sin(a)), stroke: 1.5pt)
  }
  for r in (r1i + (r1o - r1i) / 2.1, r1i + 1.35 * (r1o - r1i) / 2.1) {
    draw.line(..arc(c1, r), stroke: 1.5pt)
  }
  // 圆心十字
  draw.line(P(175, 575), P(205, 575), stroke: 1.5pt)
  draw.line(P(190, 560), P(190, 590), stroke: 1.5pt)
  // 标注 T1、T2
  L(135, 495, $T_1$, size: 13pt)
  draw.line(P(160, 488), P(275, 470), stroke: 1.3pt)
  draw.circle(P(285, 470), radius: 4.5 * u, fill: black, stroke: none)
  L(470, 185, $T_2$, size: 13pt)
  draw.line(P(445, 185), P(370, 230), stroke: 1.3pt)
  draw.circle(P(360, 236), radius: 4.5 * u, fill: black, stroke: none)

  // ===== 大物体（右） =====
  let c2 = (920.0, 985.0)
  let r2i = 160.0
  let r2o = 610.0
  draw.line(..arc(c2, r2o), stroke: 3.4pt)
  draw.line(..arc(c2, r2o - 22), stroke: 1.3pt)
  draw.line(..arc(c2, r2i), stroke: 3.4pt)
  draw.line(P(c2.at(0), c2.at(1) - r2o), P(c2.at(0), c2.at(1) - r2i), stroke: 3.4pt)
  draw.line(P(c2.at(0) + r2i, c2.at(1)), P(c2.at(0) + r2o, c2.at(1)), stroke: 3.4pt)
  // 剖面线
  for k in range(0, 20) {
    let yy = c2.at(1) - r2o + 20 + k * 24
    if yy < c2.at(1) - r2i - 8 {
      draw.line(P(c2.at(0) - 4, yy), P(c2.at(0) - 28, yy - 14), stroke: 1.0pt)
    }
  }
  for k in range(0, 12) {
    let xx = c2.at(0) + r2i + 20 + k * 36
    if xx < c2.at(0) + r2o - 8 {
      draw.line(P(xx, c2.at(1) + 4), P(xx + 22, c2.at(1) + 24), stroke: 1.0pt)
    }
  }
  // 内部网格：三条径向线、两条中间等温弧
  for a in (calc.pi * 0.80, calc.pi * 0.60, calc.pi * 0.40) {
    draw.line(P(c2.at(0) + r2i * calc.cos(a), c2.at(1) + r2i * calc.sin(a)), P(c2.at(0) + r2o * calc.cos(a), c2.at(1) + r2o * calc.sin(a)), stroke: 1.7pt)
  }
  for r in (r2i + (r2o - r2i) / 2.1, r2i + 1.32 * (r2o - r2i) / 2.1) {
    draw.line(..arc(c2, r), stroke: 1.7pt)
  }
  // 圆心十字
  draw.line(P(900, 1195), P(940, 1195), stroke: 1.8pt)
  draw.line(P(920, 1175), P(920, 1215), stroke: 1.8pt)
  // 标注 T1、T2
  L(820, 1100, $T_1$, size: 13pt)
  draw.line(P(860, 1090), P(1060, 1085), stroke: 1.3pt)
  draw.circle(P(1075, 1085), radius: 5 * u, fill: black, stroke: none)
  L(1450, 195, $T_2$, size: 13pt)
  draw.line(P(1420, 195), P(1340, 250), stroke: 1.3pt)
  draw.circle(P(1330, 256), radius: 5 * u, fill: black, stroke: none)

  // ===== 形状因子公式 =====
  L(320, 635, $S = N \/ I = 3 \/ 2.1 = 1.43$, size: 17pt)
})
