// 图 27.5(b)　He 与水的界面性质随距表面距离的变化
// 黑线：水密度；蓝线：He PMF；绿线：He 受平均力；灰线：He 动能；背景为液/气两侧水分子示意。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 748
#let H = 632
#let w-cm = 8.5
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 3.6pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let blue = rgb("#2a3fae")
  let green = rgb("#1a8a1a")
  let grey = rgb("#b0b0b0")
  // 绘图区：左 130 右 700；上 44 下 545
  let X(d) = 130 + (d + 10) / 20 * 570
  let Y(v) = 545 - (v + 1.4) / 12.2 * 501
  draw.rect(P(130, 44), P(700, 545), stroke: 1.4pt + ink, fill: none)
  // x 轴：-10..10 每 5 标数
  for k in range(0, 21) {
    let d = -10 + k
    let len = if calc.rem(k, 5) == 0 { 16 } else { 8 }
    draw.line(P(X(d), 545), P(X(d), 545 - len), stroke: 1.0pt + ink)
    draw.line(P(X(d), 44), P(X(d), 44 + len), stroke: 1.0pt + ink)
    if calc.rem(k, 5) == 0 {
      draw.content(P(X(d), 588), text(size: 7.2pt)[#d])
    }
  }
  draw.content(P(415, 630), text(size: 7.6pt)[距表面距离（Å）])
  // y 轴：0..10 每 2
  for k in range(0, 6) {
    draw.line(P(130, Y(k * 2)), P(152, Y(k * 2)), stroke: 1.0pt + ink)
    draw.content(P(98, Y(k * 2)), text(size: 7.2pt)[#(k * 2)])
  }
  draw.content(P(74, Y(0)), text(size: 7.2pt)[0])
  // 水平点线（9.3 与 0）
  draw.line(P(130, Y(9.3)), P(600, Y(9.3)), stroke: (paint: ink, thickness: 1.6pt, dash: "dotted"))
  draw.line(P(130, Y(0)), P(700, Y(0)), stroke: (paint: ink, thickness: 1.6pt, dash: "dotted"))

  // 水密度（黑线）：-10..-3 平台 9.35，-2 附近陡降，0 后趋于 0
  let dens = ((-10, 9.28), (-8, 9.30), (-6, 9.32), (-4.5, 9.40), (-3.2, 9.55), (-2.7, 9.62), (-2.2, 9.55), (-1.8, 9.42), (-1.5, 9.05), (-1.2, 8.25), (-0.9, 6.85), (-0.65, 4.9), (-0.4, 3.0), (-0.15, 1.55), (0.1, 0.72), (0.4, 0.32), (0.9, 0.12), (1.8, 0.04), (4, 0.01), (9, 0.0))
  draw.line(..dens.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: 2.4pt + ink)

  // He PMF（蓝线）：左侧 9.25，-3 附近峰 9.9，之后骤降到谷，再回升 0 附近
  let pmf = ((-10, 9.25), (-8.5, 9.25), (-7, 9.28), (-5.8, 9.42), (-4.8, 9.70), (-4.0, 9.88), (-3.5, 9.95), (-3.0, 9.88), (-2.6, 9.72), (-2.2, 9.25), (-1.9, 8.35), (-1.6, 7.05), (-1.3, 5.5), (-1.0, 4.0), (-0.7, 2.65), (-0.4, 1.55), (-0.1, 0.82), (0.25, 0.36), (0.6, 0.13), (1.1, 0.02), (1.8, -0.04), (2.4, 0.03), (3.0, -0.03), (3.6, 0.10), (4.2, 0.34), (4.8, 0.02), (5.4, 0.16), (6.2, -0.22), (6.8, 0.10), (7.5, -0.55), (8.2, -0.74), (8.8, 0.02), (9.3, -0.55), (9.8, 0.12))
  draw.line(..pmf.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: 2.2pt + blue)

  // 平均力（绿线）：液态区 0 附近微涨，界面窄峰 ~7，之后归零
  let mf = ((-10, -0.25), (-9, 0.02), (-8, 0.05), (-7, 0.12), (-6, -0.05), (-5.4, -1.25), (-4.8, -1.55), (-4.2, -0.85), (-3.8, 0.25), (-3.4, 1.65), (-3.0, 3.9), (-2.6, 5.8), (-2.3, 6.55), (-2.0, 6.75), (-1.7, 6.85), (-1.35, 7.05), (-1.05, 6.9), (-0.8, 6.5), (-0.55, 5.6), (-0.3, 4.5), (-0.05, 3.55), (0.25, 2.7), (0.55, 1.75), (0.9, 0.95), (1.3, 0.42), (1.8, 0.14), (2.4, 0.03), (3.0, 0.02), (3.6, 0.14), (4.2, 0.02), (5.0, 0.10), (5.8, 0.0))
  draw.line(..mf.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: 2.2pt + green)

  // He 动能（灰线）：-6 以下 0，随表面上升至 9.9，再缓降到 8 附近
  let ke = ((-10, 0), (-8, 0), (-6.2, 0.02), (-5.2, 0.12), (-4.4, 0.42), (-3.8, 0.95), (-3.2, 1.65), (-2.6, 2.35), (-2.0, 3.25), (-1.4, 4.45), (-0.9, 5.75), (-0.5, 6.9), (-0.2, 7.9), (0.15, 8.9), (0.5, 9.55), (0.9, 9.9), (1.3, 9.95), (1.8, 9.7), (2.4, 9.35), (3.0, 9.0), (3.8, 8.85), (4.6, 8.55), (5.5, 8.35), (6.5, 8.15), (7.5, 8.1), (8.5, 8.3), (9.5, 8.45), (10, 8.5))
  draw.line(..ke.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: 2.0pt + grey)

  // 文字标签
  draw.content(P(205, 135), text(size: 6.8pt, weight: "bold")[He])
  draw.content(P(160, 152), text(size: 6.8pt, weight: "bold")[水])
  draw.content(P(160, 198), text(size: 6.8pt, weight: "bold")[密度])
  draw.content(P(225, 152), text(size: 6.4pt, fill: blue)[平均力势])
  draw.content(P(505, 195), text(size: 6.8pt, fill: green)[He 所受])
  draw.content(P(505, 232), text(size: 6.8pt, fill: green)[平均力])
  draw.content(P(545, 115), text(size: 6pt, fill: grey)[He 动能])
  draw.content(P(660, 70), text(size: 6pt)[(b)])
  draw.content(P(150, 465), text(size: 6.8pt)[液相])
  draw.content(P(610, 455), text(size: 6.8pt)[气相])

  // 水分子示意（红球 + 黄球 He）：液态区 4 个分子
  let water(cx, cy, s: 1.0) = {
    draw.circle(P(cx, cy - 8 * s), radius: 8 * s * u, fill: rgb("#e02020"), stroke: none)
    draw.circle(P(cx - 12 * s, cy + 7 * s), radius: 8 * s * u, fill: rgb("#e02020"), stroke: none)
    draw.circle(P(cx + 12 * s, cy + 7 * s), radius: 8 * s * u, fill: rgb("#e02020"), stroke: none)
  }
  water(215, 315); water(190, 365); water(245, 370); water(270, 320)
  draw.circle(P(235, 342), radius: 7 * u, fill: rgb("#ffe000"), stroke: none)
  // 界面区：水分子 + He
  water(410, 330); water(430, 385); water(385, 400)
  draw.circle(P(423, 370), radius: 9 * u, fill: rgb("#ffe000"), stroke: none)
  draw.line(P(423, 370), P(392, 352), stroke: 1.5pt + ink, mark: (end: "stealth", fill: ink, scale: 0.5))
  draw.line(P(423, 370), P(408, 390), stroke: 1.5pt + ink, mark: (end: "stealth", fill: ink, scale: 0.5))
  draw.line(P(423, 370), P(440, 394), stroke: 1.5pt + ink, mark: (end: "stealth", fill: ink, scale: 0.5))
  // 气态区：4 个水分子 + He
  water(560, 290); water(590, 345); water(555, 355); water(585, 405)
  draw.circle(P(615, 305), radius: 9 * u, fill: rgb("#ffe000"), stroke: none)
})
