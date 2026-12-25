// =====================================================================
// 图 5.10 —— Michell 悬臂结构（最优桁架的特征线场）
// 原图：figures/fig5.10.jpg（343×290）
// 结构：虚线背景网格（同心族与一组横截虚线）；前景粗黑线为可行域
//       内的特征线网格（不等距）；左端 A 点受竖向力 F；右端汇聚于 B。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 343
#let H = 290
#let kit = kit(W, H, wcm: 10.5)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 10.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 背景：虚线特征线族（一组同心弧 + 一组径向）----
  let cen = (304, 150)
  for k in range(1, 8) {
    let r = 34 * k
    // 圆弧用折线近似
    let pts = ()
    for i in range(0, 201) {
      let a = (200 - i * 1) * 1deg
      pts.push((cen.at(0) + r * calc.cos(a), cen.at(1) - r * calc.sin(a) * 0.8))
    }
    pl(pts, stroke: st(rgb("#8a8a8a"), 0.8pt, dash: (3pt, 3pt)))
  }
  // 径向虚线
  for k in range(0, 12) {
    let a = (205 - k * 12.5) * 1deg
    let x1 = cen.at(0) + 250 * calc.cos(a)
    let y1 = cen.at(1) - 250 * calc.sin(a) * 0.8
    ln((cen.at(0), cen.at(1)), (x1, y1), stroke: st(rgb("#9a9a9a"), 0.7pt, dash: (3pt, 3pt)))
  }

  // ---- 前景黑色特征线场（橄榄形区域）----
  // 外边界：从 A(48, 146) 到 B(286, 160) 的上下两条曲线
  let top = ((48, 146), (70, 108), (116, 88), (170, 86), (226, 102), (264, 128), (286, 156))
  let bot = ((48, 146), (68, 176), (112, 198), (166, 204), (222, 192), (264, 174), (286, 160))
  pl(top, stroke: st(black, 2.0pt))
  pl(bot, stroke: st(black, 2.0pt))

  // 内部曲线族：从 A 区域发散到 B 的等参弧线
  for k in range(1, 7) {
    let t = k / 7
    let pts = ()
    for i in range(0, 21) {
      let s = i / 20
      // 从下边界斜向上边界并向右汇聚
      let bx = 48 + s * 238
      let yt = 146 - 60 * calc.sin(s * 3.1) + (1 - s) * 0
      let yb = 146 + 58 * calc.sin(s * 3.1)
      let y = yb + (yt - yb) * t
      let x = bx + 18 * t * calc.sin(s * 3.1)
      pts.push((x, y))
    }
    pl(pts, stroke: st(black, 1.2pt))
  }
  // 横向（另一族）曲线：从上下边界向 B 收拢
  for k in range(1, 10) {
    let s = k / 10
    let xb = 40 + s * 236
    let yc = 146 + 3 * s
    let half = 60 * calc.sin((0.12 + s * 0.86) * 3.05)
    pl(((xb, yc - half), (xb + 8 + 14 * s, yc - half * 0.5), (xb + 12 + 20 * s, yc), (xb + 8 + 14 * s, yc + half * 0.5), (xb, yc + half)), stroke: st(black, 1.2pt))
  }

  // ---- 力 F 与端点标注 ----
  // A 点小圆
  circle(48, 146, 3, fill: white, stroke: st(black, 1.0pt))
  // 向下箭头 F
  ln((60, 52), (60, 132), stroke: st(black, 1.8pt))
  pl(((53, 128), (67, 128), (60, 144)), close: true, fill: black, stroke: none)
  txt(72, 66, [$F$], size: 13pt, fill: black, weight: "bold")
  txt(36, 170, [$A$], size: 13pt, fill: black, weight: "bold")
  // B 点
  circle(286, 158, 7, fill: white, stroke: st(black, 1.2pt))
  circle(286, 158, 3, fill: black, stroke: none)
  txt(292, 142, [$B$], size: 13pt, fill: black, weight: "bold")
  // 右侧不远处小十字
  ln((300, 136), (308, 136), stroke: st(black, 0.8pt))
  ln((304, 132), (304, 140), stroke: st(black, 0.8pt))
})
