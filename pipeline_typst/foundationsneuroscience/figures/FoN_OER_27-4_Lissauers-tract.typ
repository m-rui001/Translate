// ============================================================
//  图：利绍尔束与背角（FoN_OER_27-4_Lissauers-tract，1281x~650）
//  A：人体与脊髓背角切面——伤害性感受器经背根神经节进入背角；
//  B：放大显示 Lissauer 束（背角背外侧的紫色环）与背角。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 简化脊髓背角象限（灰底 + 蓝色背角）
#let dorsal-quad(cx, cy, s: 1) = {
  draw.circle(P(cx, cy), radius: 120 * s * u, fill: rgb("#c9c9c9"), stroke: 1.8pt + black)
  // 背角（蓝色三角锥）
  draw.line(..(P(cx, cy - 100 * s), P(cx + 70 * s, cy - 20 * s), P(cx + 80 * s, cy + 40 * s), P(cx + 20 * s, cy + 70 * s), P(cx, cy + 50 * s), P(cx + 10 * s, cy), P(cx, cy - 40 * s)), close: true, fill: rgb("#5a8ab8"), stroke: 1.4pt + black)
  draw.line(P(cx, cy - 100 * s), P(cx - 70 * s, cy - 20 * s), P(cx - 80 * s, cy + 40 * s), stroke: 1.4pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  // ---------- A ----------
  T(P(35, 55), [A], size: 13pt, weight: "bold")
  // 人体轮廓（简化正面）
  let oc = 1.6pt + black
  draw.circle(P(210, 110), radius: 36 * u, fill: white, stroke: oc)
  draw.line(P(192, 144), P(188, 170), stroke: oc)
  draw.line(P(228, 144), P(232, 170), stroke: oc)
  draw.line(..(P(188, 170), P(150, 195), P(145, 300), P(155, 420), P(180, 450), P(240, 450), P(265, 420), P(275, 300), P(270, 195), P(232, 170)), close: true, fill: white, stroke: oc)
  draw.line(..(P(150, 195), P(120, 260), P(115, 350), P(130, 400), P(142, 390), P(140, 300), P(145, 240)), close: true, fill: white, stroke: oc)
  draw.line(..(P(270, 195), P(300, 260), P(305, 350), P(290, 400), P(278, 390), P(280, 300), P(275, 240)), close: true, fill: white, stroke: oc)
  draw.line(..(P(180, 450), P(172, 560), P(178, 640), P(198, 642), P(202, 560), P(208, 460)), close: true, fill: white, stroke: oc)
  draw.line(..(P(240, 450), P(248, 560), P(242, 640), P(222, 642), P(218, 560), P(212, 460)), close: true, fill: white, stroke: oc)
  // 脑与脊髓
  draw.circle(P(210, 105), radius: 22 * u, fill: rgb("#c9c9c9"), stroke: 1.2pt + black)
  draw.line(P(210, 125), P(210, 450), stroke: 3pt + rgb("#c9c9c9"))
  T(P(60, 430), [伤害感受器], size: 11pt)
  ARR(P(120, 410), P(130, 380), stroke: 0.9pt + black, scale: 0.4)
  // 三段脊髓背角切面（右侧纵向排列）
  dorsal-quad(560, 180, s: 0.85)
  dorsal-quad(560, 390, s: 0.85)
  dorsal-quad(560, 600, s: 0.85)
  // 背根神经节（粉色小圆）
  draw.circle(P(450, 270), radius: 0.10, fill: rgb("#f0a0c0"), stroke: 1pt + black)
  draw.circle(P(450, 480), radius: 0.10, fill: rgb("#f0a0c0"), stroke: 1pt + black)
  draw.circle(P(450, 690), radius: 0.10, fill: rgb("#f0a0c0"), stroke: 1pt + black)
  // 自脊髓至各切面的虚线（示意不同节段）
  draw.line(P(215, 260), P(450, 180), stroke: (paint: black, thickness: 1.4pt, dash: (4pt, 3pt)))
  draw.line(P(215, 400), P(450, 390), stroke: (paint: black, thickness: 1.4pt, dash: (4pt, 3pt)))
  draw.line(P(215, 520), P(450, 600), stroke: (paint: black, thickness: 1.4pt, dash: (4pt, 3pt)))
  // 切线到 B
  draw.line(P(560, 390), P(690, 390), stroke: 1.6pt + black)
  T(P(470, 310), [背根], size: 10.5pt)
  T(P(470, 338), [神经节], size: 10.5pt)
  ARR(P(480, 315), P(458, 282), stroke: 0.9pt + black, scale: 0.4)

  // 分隔线
  draw.line(P(650, 20), P(650, 640), stroke: 1.4pt + black)

  // ---------- B ----------
  T(P(680, 55), [B], size: 13pt, weight: "bold")
  // 放大的背角切面
  draw.circle(P(900, 360), radius: 210 * u, fill: rgb("#c9c9c9"), stroke: 2.4pt + black)
  // 背角（蓝色大三角）
  draw.line(..(P(860, 190), P(1020, 370), P(1030, 480), P(920, 540), P(880, 500), P(900, 400), P(880, 290)), close: true, fill: rgb("#5a8ab8"), stroke: 1.8pt + black)
  draw.line(P(860, 190), P(760, 380), P(760, 480), stroke: 1.8pt + black)
  // Lissauer 束（背角背外侧的紫色环）
  draw.circle(P(870, 265), radius: 0.28, fill: rgb("#8a5aa8"), stroke: 1.6pt + black)
  draw.circle(P(870, 265), radius: 0.14, fill: rgb("#c8a8e0"), stroke: 1.2pt + black)
  // 虚线上的背根纤维进入
  draw.bezier(P(700, 230), P(830, 260), P(760, 240), P(815, 255), stroke: (paint: black, thickness: 1.8pt, dash: (4pt, 3pt)))
  T(P(690, 190), [利绍尔束], size: 11pt)
  ARR(P(790, 205), P(850, 245), stroke: 0.9pt + black, scale: 0.42)
  T(P(700, 480), [背角], size: 11pt)
  ARR(P(795, 470), P(800, 420), stroke: 0.9pt + black, scale: 0.42)
})
