// =====================================================================
// 图 11.15 —— 辐射缓解剂（RADIOMITIGATORS）的时间尺度与作用环节：
// 上部：闪电（照射）→ 五个/六个圆（DNA oxidation、DNA Breaks、
//   Proliferation/Degeneration、Cell death、Cell survival、Mutation/
//   Carcinogenesis），时间轴 Seconds to Hours → Hours to Years；
// 中部：Modulation of damage 紫色条与 RADIOMITIGATORS 三角形；
// 下部：左侧四项（信号转导/基因表达/DNA 损伤修复与减轻）与右侧五项
//   （宿主细胞激活/分化/炎症/生理效应/再增殖），中央三条说明文字。
// 原图：fig_11.15.png（1248×778 px）
// 纯 CeTZ：圆环/弧/曲线连接、色块、圆角框与全部文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 778
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.4pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 7.4pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let purple = rgb("#5a2a6a")
#let lpurple = rgb("#e6dcf2")
#let gold = rgb("#d8a020")
#let orange = rgb("#e09a20")
#let ink = rgb("#1a1a1a")
#let gray = rgb("#4a4a4a")

#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: ink, th: 1pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
#let disc(cx, cy, r, fill: none, stroke: none, th: 1pt) = draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
// 圆弧（屏幕角度：a0..a1，y 向上取 sin）
#let arc(cx, cy, r, a0, a1, fill: purple, th: 5pt) = {
  let prev = P(cx + r * calc.cos(a0 * 1deg), cy - r * calc.sin(a0 * 1deg))
  for i in range(1, 31) {
    let a = (a0 + (a1 - a0) * i / 30) * 1deg
    let pt = P(cx + r * calc.cos(a), cy - r * calc.sin(a))
    draw.line(prev, pt, stroke: (paint: fill, thickness: th))
    prev = pt
  }
}
// 圆角框（黄色边）
#let ybox(x1, y1, x2, y2, s) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: gold, thickness: 1.3pt), radius: 9 * u)
  T((x1 + x2) / 2, (y1 + y2) / 2, s, size: 7pt)
}
// 二次曲线（橙色虚线，无箭头）
#let qcurve(x0, y0, cx, cy, x1, y1, fill: orange, th: 1.1pt) = {
  let prev = P(x0, y0)
  for i in range(1, 17) {
    let t = i / 16
    let x = (1 - t) * (1 - t) * x0 + 2 * (1 - t) * t * cx + t * t * x1
    let y = (1 - t) * (1 - t) * y0 + 2 * (1 - t) * t * cy + t * t * y1
    draw.line(prev, P(x, y), stroke: (paint: fill, thickness: th, dash: (array: (2pt, 3pt), phase: 0pt)))
    prev = P(x, y)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部时间轴 =================
  T(302, 36, [时间尺度：], size: 8pt, weight: "bold")
  T(490, 36, [数秒至数小时], size: 8pt)
  T(860, 36, [数小时至数年], size: 8pt)
  L(240, 52, 705, 52, fill: ink, th: 1.4pt)
  L(760, 52, 1150, 52, fill: ink, th: 1.4pt)
  // 闪电图标（橙色，两个折角）
  fpg(P(115, 28), P(150, 28), P(132, 62), P(158, 62), P(112, 112), P(128, 72), P(102, 72), fill: orange)
  fpg(P(150, 40), P(168, 32), P(162, 62), P(180, 58), P(150, 96), P(158, 70), P(142, 74), fill: orange)
  // 闪电引出的虚线弧到第一个圆
  qcurve(160, 110, 205, 130, 190, 185, fill: ink, th: 1.2pt)

  // ================= 大圆角轮廓（包围下部） =================
  draw.rect(P(85, 197), P(1155, 408), fill: none, stroke: (paint: ink, thickness: 1.4pt), radius: 22 * u)

  // ================= 橙色虚线连接（圆之间） =================
  qcurve(275, 295, 330, 330, 380, 290, fill: orange, th: 1.2pt)
  qcurve(450, 278, 520, 300, 560, 275, fill: orange, th: 1.2pt)
  qcurve(650, 185, 690, 165, 715, 168, fill: orange, th: 1.2pt)
  qcurve(650, 265, 700, 295, 715, 300, fill: orange, th: 1.2pt)
  qcurve(855, 280, 890, 292, 922, 300, fill: orange, th: 1.2pt)

  // ================= 五个/六个圆 =================
  // 圆 1：DNA oxidation
  disc(232, 228, 93, fill: white, stroke: gray, th: 1.3pt)
  arc(232, 228, 93, 105, 160, fill: purple, th: 5pt)
  // 图标：DNA 双链 + 紫色圆点
  for (yy, col) in ((198, rgb("#8a8a8a")), (210, rgb("#8a8a8a"))) {
    let prev = P(165, yy)
    for i in range(1, 21) {
      let t = i / 20
      let x = 165 + t * 100
      let y = yy + 5 * calc.sin(t * 4 * 2 * calc.pi)
      draw.line(prev, P(x, y), stroke: (paint: col, thickness: 1.6pt))
      prev = P(x, y)
    }
  }
  for (cx, cy, r) in ((205, 175, 6), (240, 172, 6), (270, 185, 6), (220, 220, 5), (255, 225, 5)) {
    disc(cx, cy, r, fill: rgb("#7a3a8a"))
  }
  T(232, 243, [DNA 氧化], size: 7.4pt, fill: purple, weight: "bold")

  // 圆 2：DNA Breaks
  disc(395, 225, 95, fill: white, stroke: gray, th: 1.3pt)
  arc(395, 225, 95, 105, 160, fill: purple, th: 5pt)
  // 灰色双螺旋 + 断裂
  for (yy, col) in ((192, gray), (206, gray)) {
    let prev = P(325, yy)
    for i in range(1, 29) {
      let t = i / 28
      let x = 325 + t * 140
      let y = yy + 5 * calc.sin(t * 4 * 2 * calc.pi)
      draw.line(prev, P(x, y), stroke: (paint: col, thickness: 1.8pt))
      prev = P(x, y)
    }
  }
  for x in range(330, 460, step: 14) {
    L(x, 192, x + 4, 206, fill: rgb("#6a6a6a"), th: 0.8pt)
  }
  // 断裂处点状缺口
  L(378, 188, 386, 198, fill: rgb("#7a3a8a"), th: 2.4pt)
  L(386, 186, 378, 198, fill: rgb("#7a3a8a"), th: 2.4pt)
  for (dx, dy) in ((392, 188), (398, 194), (392, 200), (402, 188)) {
    disc(dx, dy, 2.5, fill: rgb("#7a3a8a"))
  }
  T(395, 240, [DNA 断裂], size: 7.4pt, fill: purple, weight: "bold")

  // 圆 3：Proliferation/Degeneration
  disc(568, 225, 95, fill: white, stroke: gray, th: 1.3pt)
  arc(568, 225, 95, 105, 160, fill: purple, th: 5pt)
  // 粉色细胞簇（多边形星状/梭形）
  for (cx, cy, r) in ((535, 175, 20), (560, 165, 18), (585, 180, 20), (545, 195, 16), (575, 198, 18)) {
    for i in range(5) {
      let a = (i * 72 + 20) * 1deg
      let ax = cx + r * 1.5 * calc.cos(a)
      let ay = cy + r * 0.7 * calc.sin(a)
      L(cx, cy, ax, ay, fill: rgb("#c08a9a"), th: 3pt)
    }
    disc(cx, cy, 12, fill: rgb("#e0b0c0"))
  }
  T(568, 233, [增殖/], size: 7.2pt, fill: purple, weight: "bold")
  T(568, 252, [退变], size: 7.2pt, fill: purple, weight: "bold")

  // 圆 4：Cell death（上）
  disc(780, 170, 92, fill: white, stroke: gray, th: 1.3pt)
  arc(780, 170, 92, 105, 160, fill: purple, th: 5pt)
  // 细胞团簇（紫粉圆形+碎裂小点）
  for (cx, cy, r) in ((760, 135, 20), (785, 128, 22), (805, 145, 18), (775, 155, 16), (795, 158, 14)) {
    disc(cx, cy, r, fill: rgb("#b08ab8"))
  }
  for (cx, cy) in ((745, 130), (770, 118), (798, 120), (815, 135), (820, 155), (750, 150), (760, 168)) {
    disc(cx, cy, 4, fill: rgb("#7a3a8a"))
  }
  T(782, 195, [细胞死亡], size: 7.4pt, fill: purple, weight: "bold")

  // 圆 5：Cell survival
  disc(780, 300, 95, fill: white, stroke: gray, th: 1.3pt)
  arc(780, 300, 95, 105, 160, fill: purple, th: 5pt)
  // 三个灰/紫细胞球
  disc(750, 260, 22, fill: rgb("#b8b0c0"))
  disc(772, 272, 26, fill: rgb("#a09ab0"))
  disc(795, 260, 22, fill: rgb("#c8c0d0"))
  disc(782, 248, 18, fill: rgb("#d8d0e0"))
  T(782, 322, [细胞存活], size: 7.4pt, fill: purple, weight: "bold")

  // 圆 6：Mutation/Carcinogenesis
  disc(1010, 300, 93, fill: white, stroke: gray, th: 1.3pt)
  arc(1010, 300, 93, 105, 160, fill: purple, th: 5pt)
  // 细胞（带核）+ 受体 + 水平 DNA + 彩色条带
  disc(968, 285, 20, fill: rgb("#c8a0b8"))
  disc(968, 285, 9, fill: rgb("#8a3a8a"))
  L(995, 322, 995, 255, fill: rgb("#8a8a8a"), th: 5pt)
  L(995, 262, 985, 252, fill: rgb("#8a8a8a"), th: 4pt)
  L(995, 262, 1005, 252, fill: rgb("#8a8a8a"), th: 4pt)
  L(1008, 300, 1070, 300, fill: gray, th: 3pt)
  for (dx, col) in ((1020, rgb("#c04a6a")), (1032, rgb("#4a6aa8")), (1044, rgb("#c04a6a")), (1056, rgb("#4a6aa8"))) {
    draw.rect(P(dx, 288), P(dx + 6, 312), fill: col, stroke: none)
  }
  T(1010, 348, [突变/], size: 7.4pt, fill: purple, weight: "bold")
  T(1010, 368, [癌变], size: 7.4pt, fill: purple, weight: "bold")

  // ================= 中央：Modulation of damage 条 =================
  draw.rect(P(395, 398), P(785, 428), fill: purple, stroke: none, radius: 10 * u)
  T(590, 413, [损伤调控], size: 8.4pt, fill: white, weight: "bold")

  // ================= 淡紫三角 + RADIOMITIGATORS =================
  fpg(P(592, 430), P(460, 532), P(720, 532), fill: lpurple)
  T(590, 500, [辐射缓解剂], size: 9.2pt, weight: "bold")
  // 两条紫色斜线（从条底延伸到底部）
  L(590, 430, 205, 785, fill: purple, th: 1.8pt)
  L(590, 430, 935, 785, fill: purple, th: 1.8pt)

  // ================= 左右圆角框列表 =================
  ybox(185, 530, 425, 566, [信号转导])
  ybox(132, 590, 447, 626, [基因表达])
  ybox(65, 648, 365, 686, [加速 DNA 损伤修复])
  ybox(15, 703, 315, 741, [减轻 DNA 损伤])
  ybox(755, 530, 995, 566, [宿主细胞激活])
  ybox(762, 582, 1085, 618, [分化])
  ybox(828, 640, 1115, 676, [炎症])
  ybox(880, 696, 1180, 732, [生理效应])
  ybox(935, 745, 1238, 781, [再增殖/增殖])

  // ================= 中央说明文字 =================
  T(590, 588, [即使在辐射完成后，仍可], size: 7pt)
  T(590, 606, [将毒性降至最低。], size: 7pt)
  T(590, 652, [控制炎症反应以预防], size: 7pt)
  T(590, 670, [慢性副作用。], size: 7pt)
  T(590, 712, [刺激造血干/祖细胞（HSPC）], size: 7pt)
  T(590, 732, [及间充质基质细胞（MSC）], size: 7pt)
  T(590, 752, [动员。], size: 7pt)
})
