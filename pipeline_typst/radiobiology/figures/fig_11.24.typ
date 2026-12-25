// =====================================================================
// 图 11.24 —— 纳米粒子增敏放射治疗的机制（三阶段）：
// 顶部：Nanoparticles → Radiation exposure → Cell death（培养皿与细胞团簇），
// 右侧 5 种细胞死亡方式（Apoptosis/Necrosis/Mitotic cell death/
// Autophagy/Senescence）；
// 下部：Physical dose enhancement（光电/俄歇/康普顿效应、二次电子、簇电离）
// → Chemical effect（自由基生成、氧化应激：H2O/O2→ROS、O2•⁻、H2O2→•OH）
// → Biological phase（线粒体功能障碍、细胞周期紊乱、DNA 修复抑制、自噬）。
// 原图：fig_11.24.png（1248×772 px）
// 纯 CeTZ：培养皿/细胞团/大细胞/细胞器/电子为简化矢量示意，文字重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 772
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.94pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 5.94pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let ink = rgb("#1a1a1a")
#let blue = rgb("#1a4a9a")
#let purple = rgb("#7a3a8a")
#let orange = rgb("#e0801a")
#let gold = rgb("#e0a020")

#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: ink, th: 1pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
#let disc(cx, cy, r, fill: none, stroke: none, th: 1pt) = draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let ell(cx, cy, rx, ry, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(36) {
    let a = i / 36 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}
// 闪电
#let bolt(x, y, h: 55, col: rgb("#f08a1a")) = {
  fpg(P(x, y), P(x + 22, y), P(x + 8, y + h * 0.5), P(x + 24, y + h * 0.5), P(x - 4, y + h), P(x + 8, y + h * 0.55), P(x - 6, y + h * 0.55), fill: col)
}
// 培养皿
#let dish(cx, y) = {
  ell(cx, y + 18, 82, 18, fill: rgb("#e8d8ec"), stroke: rgb("#b09ab8"), th: 1.4pt)
  draw.rect(P(cx - 82, y), P(cx + 82, y + 18), fill: rgb("#f0e4f4"), stroke: none)
  ell(cx, y, 82, 18, fill: rgb("#f4ecf8"), stroke: rgb("#b09ab8"), th: 1.4pt)
  ell(cx, y + 6, 68, 12, fill: rgb("#e4d4ea"), stroke: none)
}
// 紫色细胞团（圆内 20 余个小细胞）
#let cluster(cx, cy, r, cols, n: 30, seed: 1) = {
  disc(cx, cy, r, fill: rgb("#f4ecf8"), stroke: rgb("#a88ab8"), th: 1.6pt)
  for i in range(n) {
    let a = i * 2.399963 * (1 + seed * 0.13)
    let rr = r * 0.75 * calc.sqrt((i + 0.5) / n)
    let x = cx + rr * calc.cos(a)
    let y = cy + rr * calc.sin(a)
    let col = cols.at(calc.rem(i, cols.len()))
    disc(x, y, r * 0.14, fill: col, stroke: rgb("#8a6a9a"), th: 0.6pt)
  }
}
// 紫色漏斗（细胞团 → 培养皿）
#let funnel(cx, cy, r, y1) = {
  fpg(P(cx - r * 0.55, cy + r * 0.9), P(cx + r * 0.55, cy + r * 0.9), P(cx + 14, y1), P(cx - 14, y1), fill: rgb("#9a4aa8"))
}
// 电子（蓝圈 e⁻）
#let electron(cx, cy) = {
  disc(cx, cy, 13, fill: white, stroke: rgb("#1a4a9a"), th: 2pt)
  T(cx, cy, [e], size: 6.3pt, weight: "bold")
  L(cx + 7, cy - 8, cx + 13, cy - 8, fill: rgb("#1a4a9a"), th: 1.4pt)
}
// 蓝色渐变条（右侧细胞死亡方式）
#let bluestrip(x1, y1, x2, y2, s) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#c8d8ec"), stroke: none)
  draw.rect(P(x1 + 40, y1), P(x2 - 40, y2), fill: rgb("#8aa8d0"), stroke: none)
  draw.rect(P(x1 + 80, y1), P(x2 - 80, y2), fill: rgb("#4a6aa8"), stroke: none)
  T((x1 + x2) / 2 - 20, (y1 + y2) / 2, s, size: 5.2pt, fill: rgb("#1a1a1a"))
}
// ROS 橙星
#let star_burst(cx, cy, r, n: 10, fill: rgb("#f0c060")) = {
  let pts = ()
  for i in range(2 * n) {
    let a = i * 180 / n * 1deg
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.65 }
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部三个培养皿与细胞团 =================
  // 1) Nanoparticles（滴管）
  T(275, 28, [纳米粒子], size: 5.2pt)
  draw.line(P(212, 10), P(248, 46), fill: rgb("#8a5a3a"), th: 15pt)
  draw.line(P(202, 6), P(214, 18), fill: rgb("#d8d8d8"), th: 10pt)
  cluster(272, 150, 86, (rgb("#b08ac0"), rgb("#c8a8d8"), rgb("#9a6aaa")), n: 32, seed: 1)
  funnel(272, 150, 86, 225)
  dish(272, 238)
  // 2) Radiation exposure
  T(555, 22, [辐射], size: 5.2pt)
  T(565, 46, [暴露], size: 5.2pt)
  bolt(525, 45, h: 55, col: rgb("#f08a1a"))
  cluster(565, 150, 86, (rgb("#b08ac0"), rgb("#c8a8d8"), rgb("#9a6aaa")), n: 32, seed: 2)
  funnel(565, 150, 86, 225)
  dish(565, 238)
  // 3) Cell death（蓝紫混合细胞）
  cluster(805, 150, 86, (rgb("#8aa0c8"), rgb("#b08ac0"), rgb("#6a8ab8"), rgb("#c0a0d0")), n: 34, seed: 3)
  funnel(805, 150, 86, 225)
  dish(805, 238)
  T(895, 128, [细胞死亡], size: 5.85pt, fill: white, weight: "bold")
  draw.rect(P(848, 110), P(940, 144), fill: rgb("#c8d8ec"), stroke: none)
  draw.rect(P(844, 114), P(930, 140), fill: rgb("#7a9ac8"), stroke: none)
  T(895, 127, [细胞死亡], size: 5.2pt, fill: white, weight: "bold")

  // ================= 右侧：5 种细胞死亡方式 =================
  let deaths = (
    (10, "凋亡", () => { disc(1160, 25, 12, fill: rgb("#8aa0c8")); for i in range(6) { let a = i * 60deg; disc(1160 + 12 * calc.cos(a), 25 + 12 * calc.sin(a), 4, fill: rgb("#b0c0e0")) } }),
    (55, "坏死", () => { disc(1158, 70, 13, fill: rgb("#8aa0c8")); for (dx, dy) in ((-14, -8), (16, -6), (0, 15), (-15, 12)) { disc(1158 + dx, 70 + dy, 3.4, fill: rgb("#6a8ab8")) } }),
    (100, "有丝分裂死亡", () => { disc(1160, 115, 11, fill: rgb("#a8b8d8")); for i in range(3) { let a = i * 120deg; L(1160, 115, 1160 + 16 * calc.cos(a), 115 + 16 * calc.sin(a), fill: rgb("#8aa0c8"), th: 2pt) } }),
    (145, "自噬", () => { disc(1160, 160, 13, fill: rgb("#e8e8f0"), stroke: rgb("#8aa0c8"), th: 2pt); for (dx, dy) in ((-4, -3), (4, 2), (-3, 5)) { disc(1160 + dx, 160 + dy, 3, fill: rgb("#c08a6a")) } }),
    (190, "衰老", () => { disc(1160, 205, 13, fill: rgb("#a8b8d8")); for (dx, dy) in ((-8, -8), (8, -8), (-8, 8), (8, 8), (0, -12), (0, 12)) { disc(1160 + dx, 205 + dy, 4, fill: rgb("#8aa0c8")) } }),
  )
  for (y, s, ic) in deaths {
    bluestrip(965, y, 1140, y + 32, s)
    ic()
  }
  // 右侧灰括弧
  let brk = ((962, 12), (946, 12), (946, 215), (962, 215))
  for i in range(brk.len() - 1) { L(brk.at(i).at(0), brk.at(i).at(1), brk.at(i + 1).at(0), brk.at(i + 1).at(1), fill: rgb("#3a3a3a"), th: 1.6pt) }
  // 培养皿 → 大细胞连线
  L(540, 262, 180, 330, fill: rgb("#3a3a3a"), th: 1.2pt)
  L(565, 262, 662, 300, fill: rgb("#3a3a3a"), th: 1.2pt)

  // ================= 左侧：Physical dose enhancement =================
  draw.rect(P(18, 355), P(272, 518), fill: rgb("#ececec"), stroke: none)
  draw.rect(P(22, 362), P(268, 425), fill: rgb("#f0f0f0"), stroke: (paint: orange, thickness: 1.4pt))
  for (i, s) in (("光电效应、", 374), ("俄歇效应、康普顿", 388), ("效应、二次电子、", 402), ("簇电离", 416)) {
    T(145, s, i, size: 5.22pt)
  }
  bolt(118, 435, h: 45, col: rgb("#f08a1a"))
  // 灰色小球与电子轨迹（波浪线）
  for (cx, cy, r) in ((95, 565, 5), (130, 560, 5), (160, 580, 5), (102, 600, 5), (180, 605, 5), (140, 620, 5)) {
    disc(cx, cy, r, fill: rgb("#b0b0b0"))
  }
  // 波浪轨迹
  for (x0, x1, y0, y1) in ((40, 95, 530, 560), (95, 150, 560, 590), (150, 75, 590, 615), (75, 95, 615, 625), (160, 225, 590, 620)) {
    let prev = P(x0, y0)
    for i in range(1, 12) {
      let t = i / 11
      let x = x0 + (x1 - x0) * t
      let y = y0 + (y1 - y0) * t + 6 * calc.sin(t * 3 * calc.pi)
      draw.line(prev, P(x, y), stroke: (paint: ink, thickness: 1.2pt))
      prev = P(x, y)
    }
  }
  // 电子
  electron(25, 530)
  electron(45, 620)
  electron(190, 530)
  electron(140, 660)
  electron(245, 630)
  T(130, 706, [物理剂量增强], size: 6.11pt, fill: orange, weight: "bold")

  // ================= 中部：Chemical effect =================
  draw.rect(P(395, 360), P(602, 632), fill: rgb("#e8e8e8"), stroke: none)
  draw.rect(P(398, 365), P(600, 420), fill: rgb("#f0f0f0"), stroke: (paint: blue, thickness: 1.4pt))
  T(498, 380, [自由基生成、], size: 6.3pt)
  T(498, 398, [氧化应激], size: 6.3pt)
  // H2O/O2 → ROS
  T(448, 440, [H#sub[2]O/O#sub[2]], size: 6.3pt)
  let prev = P(485, 445)
  for i in range(1, 13) {
    let t = i / 12
    let x = 485 + 42 * t
    let y = 445 + 18 * calc.sin(t * calc.pi) - 16 * t
    draw.line(prev, P(x, y), stroke: (paint: ink, thickness: 1.4pt))
    prev = P(x, y)
  }
  L(527, 439, 530, 430, fill: ink, th: 1.4pt)
  L(527, 439, 520, 434, fill: ink, th: 1.4pt)
  star_burst(532, 435, 22, n: 9)
  T(532, 435, [ROS], size: 6.66pt, weight: "bold")
  // O2•−
  L(480, 470, 505, 488, fill: ink, th: 1.4pt)
  L(505, 488, 497, 478, fill: ink, th: 1.4pt)
  T(520, 495, [O#sub[2]], size: 5.2pt, weight: "bold")
  L(530, 488, 538, 481, fill: ink, th: 1.2pt)
  disc(542, 478, 3, fill: ink)
  // H2O2 → •OH
  T(455, 548, [H#sub[2]O#sub[2]], size: 6.84pt)
  let prev2 = P(482, 550)
  for i in range(1, 13) {
    let t = i / 12
    let x = 482 + 42 * t
    let y = 550 + 18 * calc.sin(t * calc.pi) - 14 * t
    draw.line(prev2, P(x, y), stroke: (paint: ink, thickness: 1.4pt))
    prev2 = P(x, y)
  }
  disc(525, 540, 3, fill: ink)
  star_burst(538, 550, 22, n: 12, fill: rgb("#f0a060"))
  T(538, 550, [OH], size: 6.66pt, weight: "bold")
  L(520, 550, 520, 586, fill: ink, th: 1.4pt)
  L(514, 576, 520, 586, fill: ink, th: 1.4pt)
  L(526, 576, 520, 586, fill: ink, th: 1.4pt)
  electron(592, 520)
  electron(585, 665)
  T(448, 706, [化学效应], size: 6.11pt, fill: blue, weight: "bold")

  // ================= 右侧：Biological phase（大细胞） =================
  // 细胞外形（浅粉不规则圆角块）
  fpg(P(662, 380), P(676, 330), P(720, 300), P(790, 290), P(880, 292), P(980, 286), P(1080, 300), P(1150, 330), P(1190, 390), P(1196, 470), P(1175, 560), P(1120, 630), P(1030, 665), P(930, 670), P(840, 660), P(760, 630), P(710, 580), P(680, 520), P(664, 450), fill: rgb("#f6eef4"), stroke: rgb("#c8a8c0"), th: 2pt)
  // 细胞核（紫）与核仁、染色质
  disc(932, 502, 92, fill: rgb("#b07ab8"), stroke: rgb("#7a3a8a"), th: 2pt)
  disc(948, 512, 28, fill: rgb("#6a2a7a"))
  for k in range(8) {
    let a0 = k * 45 * calc.pi / 180
    let prev = P(932 + 50 * calc.cos(a0), 502 + 50 * calc.sin(a0))
    for j in range(1, 10) {
      let t = j / 9
      let x = 932 + (50 + 30 * t) * calc.cos(a0 + t * 1.6 * calc.pi)
      let y = 502 + (50 + 30 * t) * calc.sin(a0 + t * 1.6 * calc.pi)
      draw.line(prev, P(x, y), stroke: (paint: rgb("#8a4a9a"), thickness: 1.4pt))
      prev = P(x, y)
    }
  }
  // 内质网（围绕核的粗面内质网弧带）
  for rr in (112, 124, 136) {
    let prev = P(932 + rr * calc.cos(150deg), 502 - rr * calc.sin(150deg))
    for i in range(1, 26) {
      let a = (150 + i * 8) * 1deg
      draw.line(prev, P(932 + rr * calc.cos(a), 502 - rr * calc.sin(a)), stroke: (paint: rgb("#d8b0d8"), thickness: 3pt))
      prev = P(932 + rr * calc.cos(a), 502 - rr * calc.sin(a))
    }
  }
  // 高尔基体（核左下，灰蓝）
  for k in range(4) {
    let prev = P(760 + k * 8, 600)
    for i in range(1, 12) {
      let t = i / 11
      let x = 760 + k * 8 + t * 70
      let y = 600 - 18 * calc.sin(t * calc.pi) + k * 8
      draw.line(prev, P(x, y), stroke: (paint: rgb("#b8b8c8"), thickness: 3pt))
      prev = P(x, y)
    }
  }
  // 线粒体（绿色椭圆 + 嵴）
  for (cx, cy, ang) in ((1000, 380, 30deg), (860, 610, -30deg), (1120, 470, 80deg), (820, 590, 20deg)) {
    let rx = 30
    let ry = 14
    let ca = calc.cos(ang)
    let sa = calc.sin(ang)
    let pts = ()
    for i in range(16) {
      let a = i / 16 * 2 * calc.pi
      let ex = rx * calc.cos(a)
      let ey = ry * calc.sin(a)
      pts.push(P(cx + ex * ca - ey * sa, cy + ex * sa + ey * ca))
    }
    draw.line(..pts, close: true, fill: rgb("#8ab89a"), stroke: rgb("#4a7a5a"), th: 1.2pt)
    for j in range(-2, 3) {
      let p = j * 9
      L(cx + p * ca - 6 * sa, cy + p * sa + 6 * ca, cx + p * ca + 6 * sa, cy + p * sa - 6 * ca, fill: rgb("#5a9a6a"), th: 1.4pt)
    }
  }
  // 小囊泡
  for (cx, cy, r) in ((720, 350, 16), (760, 370, 10), (990, 320, 10), (840, 430, 12), (1070, 550, 14), (1150, 390, 12), (870, 350, 12)) {
    disc(cx, cy, r, fill: rgb("#f0e4f0"), stroke: rgb("#c8a8c8"), th: 1pt)
  }
  // 微管（浅蓝短杆）
  for (x, y, a) in ((1010, 610, -20deg), (1060, 600, -20deg), (1090, 570, -50deg), (1040, 630, 10deg)) {
    L(x, y, x + 34 * calc.cos(a), y + 34 * calc.sin(a), fill: rgb("#8ac0d8"), th: 4pt)
  }
  // 电子（核内与周边）
  electron(896, 520)
  electron(1022, 560)
  // 紫色说明框
  draw.rect(P(1015, 490), P(1242, 572), fill: rgb("#f4eef4"), stroke: (paint: purple, thickness: 1.4pt))
  for (i, s) in (("线粒体功能障碍、", 503), ("细胞周期紊乱、", 518), ("DNA 修复抑制、", 533), ("自噬", 548)) {
    T(1128, s, i, size: 5.58pt)
  }
  T(1085, 706, [生物学阶段], size: 6.11pt, fill: rgb("#6a3a7a"), weight: "bold")

  // ================= 虚线连接（左/中 → 细胞反应） =================
  let dash = (array: (2.5pt, 2.5pt), phase: 0pt)
  L(272, 510, 700, 510, fill: ink, th: 1pt, dash: dash)
  L(272, 545, 896, 545, fill: ink, th: 1pt, dash: dash)
  L(272, 580, 760, 580, fill: ink, th: 1pt, dash: dash)
  L(602, 516, 660, 516, fill: ink, th: 1pt, dash: dash)
  L(602, 585, 880, 585, fill: ink, th: 1pt, dash: dash)
  L(602, 660, 760, 660, fill: ink, th: 1pt, dash: dash)
  L(690, 510, 890, 510, fill: ink, th: 1pt, dash: dash)
  L(690, 660, 900, 660, fill: ink, th: 1pt, dash: dash)

  // ================= 底部时间渐变条 =================
  for i in range(30) {
    let x0 = i / 30 * W
    let x1 = (i + 1) / 30 * W
    let t = i / 29
    let col = if t < 0.5 { rgb("#d8c0e0") } else { rgb("#8a5aa0") }
    draw.rect(P(x0, 742), P(x1, 768), fill: col, stroke: none)
  }
  T(800, 755, [时间进程（纳秒至数天）], size: 5.85pt, fill: white, weight: "bold")
})
