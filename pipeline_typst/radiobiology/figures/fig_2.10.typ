// =====================================================================
// 图 2.10 —— 辐射直接/间接效应及氧化应激导致 DNA、蛋白质、脂质损伤
// 原图：fig_2.10.png（933×877 px）
// 纯 CeTZ：分支流程、天平 ROS/抗氧化剂、三个损伤框、细胞活力箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 877
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#7b3f8c")
#let dkpurple = rgb("#5a2d6b")

// 箭头
#let arrow(x1, y1, x2, y2, th: 1.4pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: th)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - ux * 9 - uy * 5, y2 - uy * 9 + ux * 5), stroke: th)
  draw.line(P(x2, y2), P(x2 - ux * 9 + uy * 5, y2 - uy * 9 - ux * 5), stroke: th)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部闪电
  let bolt = ((320, 10), (365, 10), (335, 70), (375, 70), (320, 150), (345, 80), (300, 80))
  for i in range(bolt.len() - 1) {
    draw.line(P(bolt.at(i).at(0), bolt.at(i).at(1)), P(bolt.at(i + 1).at(0), bolt.at(i + 1).at(1)), stroke: 1.2pt)
  }
  // 分支箭头
  draw.line(P(315, 155), P(150, 290), stroke: 1.4pt)
  draw.line(P(150, 290), P(163, 275), stroke: 1.4pt)
  draw.line(P(150, 290), P(168, 292), stroke: 1.4pt)
  draw.line(P(395, 155), P(530, 290), stroke: 1.4pt)
  draw.line(P(530, 290), P(513, 276), stroke: 1.4pt)
  draw.line(P(530, 290), P(512, 292), stroke: 1.4pt)

  T(235, 240, [直接效应], size: 12pt, fill: purple, weight: "bold")
  T(470, 240, [间接效应], size: 12pt, fill: purple, weight: "bold")

  // 汇合到 Alteration...
  draw.line(P(235, 280), P(300, 300), stroke: 1.4pt)
  draw.line(P(470, 280), P(410, 300), stroke: 1.4pt)
  draw.line(P(300, 300), P(292, 286), stroke: 1.4pt)
  draw.line(P(300, 300), P(284, 297), stroke: 1.4pt)
  draw.line(P(410, 300), P(402, 286), stroke: 1.4pt)
  draw.line(P(410, 300), P(418, 297), stroke: 1.4pt)

  T(430, 315, [细胞结构与功能的改变], size: 12pt, weight: "bold")
  draw.line(P(215, 332), P(645, 332), stroke: 1.2pt)

  // 间接效应右侧箭头 -> 圆圈
  arrow(600, 240, 705, 240)
  // 虚线圆
  let cx = 790
  let cy = 240
  for i in range(72) {
    let a0 = i * 5deg
    let a1 = (i + 1) * 5deg
    draw.line(P(cx + 92 * calc.cos(a0), cy + 92 * calc.sin(a0)), P(cx + 92 * calc.cos(a1), cy + 92 * calc.sin(a1)), stroke: (paint: purple, thickness: 1.8pt, dash: "dashed"))
  }
  // 天平
  draw.line(P(cx, 165), P(cx, 225), stroke: 2.2pt)
  draw.line(P(cx - 45, 175), P(cx + 45, 175), stroke: 2.2pt)
  draw.line(P(cx - 45, 175), P(cx - 55, 210), stroke: 1.4pt)
  draw.line(P(cx - 45, 175), P(cx - 35, 210), stroke: 1.4pt)
  draw.line(P(cx - 55, 210), P(cx - 35, 210), stroke: 2pt)
  draw.line(P(cx + 45, 175), P(cx + 35, 205), stroke: 1.4pt)
  draw.line(P(cx + 45, 175), P(cx + 55, 205), stroke: 1.4pt)
  draw.line(P(cx + 35, 205), P(cx + 55, 205), stroke: 2pt)
  // ROS 爆炸星
  let star = ()
  for i in range(16) {
    let a = i * 22.5deg
    let rr = if calc.rem(i, 2) == 0 { 30 } else { 20 }
    star.push(P(735 + rr * calc.cos(a), 225 + rr * calc.sin(a)))
  }
  for i in range(16) {
    draw.line(star.at(i), star.at(calc.rem(i + 1, 16)), stroke: (paint: rgb("#e08a2e"), thickness: 1pt))
  }
  T(735, 225, [ROS], size: 11pt, weight: "bold")
  // 抗氧化剂紫框
  draw.rect(P(775, 208), P(880, 242), fill: rgb("#6a3d8c"), stroke: none)
  T(827, 225, [抗氧化剂], size: 9pt, fill: white)
  // 向下箭头
  arrow(cx, 310, cx, 345)
  T(cx, 370, [氧化应激], size: 9pt, weight: "bold")

  // ================= 三个损伤框 =================
  let boxes = (
    (325, 505, "DNA"),
    (545, 725, "PROTEINS"),
    (795, 965, "LIPIDS"),
  )
  // DNA 框
  draw.rect(P(25, 370), P(725, 470), fill: white, stroke: (paint: rgb("#9a9ab0"), thickness: 1.2pt))
  // 覆盖文字背景
  draw.rect(P(320, 354), P(405, 370), fill: white, stroke: none)
  T(362, 362, [DNA], size: 12pt, weight: "bold")
  // DNA 双螺旋简画
  let prev1 = none
  let prev2 = none
  for i in range(0, 120) {
    let xx = 235 + i * 2.2
    let yy = 406 + 13 * calc.sin(i * 2.4 * calc.pi / 20)
    let yy2 = 406 - 13 * calc.sin(i * 2.4 * calc.pi / 20)
    if prev1 != none {
      draw.line(prev1, P(xx, yy), stroke: (paint: rgb("#b993c9"), thickness: 1.4pt))
      draw.line(prev2, P(xx, yy2), stroke: (paint: rgb("#b993c9"), thickness: 1.4pt))
      if calc.rem(i, 5) == 0 {
        draw.line(P(xx, yy), P(xx, yy2), stroke: (paint: rgb("#c0a8cc"), thickness: 0.8pt))
      }
    }
    prev1 = P(xx, yy)
    prev2 = P(xx, yy2)
  }
  T(375, 448, [DNA 断裂（SSB/DSB）、碱基损伤、糖基破坏、交联……], size: 10.5pt)

  // PROTEINS 框
  draw.rect(P(25, 490), P(725, 590), fill: white, stroke: (paint: rgb("#9a9ab0"), thickness: 1.2pt))
  draw.rect(P(295, 470), P(470, 490), fill: white, stroke: none)
  T(380, 479, [蛋白质], size: 12pt, weight: "bold")
  // 蛋白曲线简画
  let pp = ()
  for i in range(40) {
    let xx = 340 + i * 4
    let yy = 522 + 9 * calc.sin(i * 0.7) * calc.cos(i * 0.23)
    pp.push(P(xx, yy))
  }
  for i in range(pp.len() - 1) {
    draw.line(pp.at(i), pp.at(i + 1), stroke: (paint: rgb("#b993c9"), thickness: 2pt))
  }
  T(375, 548, [翻译后修饰破坏、羰基化、氧化、], size: 10.5pt)
  T(375, 575, [蛋白骨架断裂……], size: 10.5pt)

  // LIPIDS 框
  draw.rect(P(25, 610), P(725, 725), fill: white, stroke: (paint: rgb("#9a9ab0"), thickness: 1.2pt))
  draw.rect(P(315, 590), P(420, 610), fill: white, stroke: none)
  T(368, 599, [脂质], size: 12pt, weight: "bold")
  // 脂双层简画
  for k in range(2) {
    let yy = 628 + k * 14
    for i in range(12) {
      let xx = 330 + i * 12
      draw.circle(P(xx, yy), radius: 4 * u, fill: rgb("#e8d0e8"), stroke: (paint: rgb("#c0a0c0"), thickness: 0.6pt))
      draw.line(P(xx, yy + 4), P(xx + (if k == 0 { 5 } else { -5 }), yy + 9), stroke: (paint: rgb("#c0a0c0"), thickness: 0.8pt))
    }
  }
  T(375, 675, [脂质过氧化（LPO）→ 4HNE → 加合物 → 凋亡], size: 10.5pt)
  T(375, 703, [膜脂双层的通透性与流动性改变……], size: 10.5pt)

  // 向下箭头 -> Cell viability
  arrow(360, 728, 360, 765)
  // 叉号（淡黄色）
  draw.line(P(290, 765), P(445, 805), stroke: (paint: rgb("#f0d98a"), thickness: 8pt))
  draw.line(P(445, 763), P(290, 805), stroke: (paint: rgb("#f0d98a"), thickness: 8pt))
  T(380, 788, [细胞活力], size: 13pt, weight: "bold")
})
