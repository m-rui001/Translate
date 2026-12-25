// =====================================================================
// 图 5.26 —— 放疗后从分钟到数年发生的正常组织反应与纤维化/坏死
// 原图：fig_5.26.png（1248×880 px）
// 纯 CeTZ 手绘：左侧炎症/凝血/内皮/免疫细胞图标列，中央大圆内
// 血管生成、肌成纤维细胞、衰老、巨噬细胞极化、EMT、基质重塑、
// 免疫反应；右侧 Fibrosis Necrosis 框；底部时间轴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 880
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 不规则细胞（多叶）
#let blob(cx, cy, r, fill, stroke: none, n: 40, amp: 0.12) = {
  let pts = ()
  for i in range(n) {
    let a = i / n * 360deg
    let rr = r * (1 + amp * calc.sin(5 * a / 1deg))
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// 紫色星星形（凝血）
#let star(cx, cy, r, fill) = {
  let pts = ()
  for i in range(10) {
    let a = i / 10 * 360deg - 90deg
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.42 }
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

// 紫色粗箭头（向右）
#let right-arrow(x1, y, x2, color: rgb("#b04a9d")) = {
  draw.rect(P(x1, y - 6), P(x2 - 18, y + 6), fill: color, stroke: none)
  draw.line(P(x2 - 18, y - 14), P(x2, y), P(x2 - 18, y + 14), close: true, fill: color, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧图标列 =================
  // 1) 凝血系统激活
  draw.circle(P(98, 48), radius: 36 * u, fill: white, stroke: (paint: rgb("#c95a5a"), thickness: 3pt))
  for (dx, dy) in ((-10, -8), (12, -10), (0, 10), (16, 12), (-14, 12)) {
    star(98 + dx, 48 + dy, 11, rgb("#c94a4a"))
  }
  T(98, 108, [凝血系统], size: 9pt)
  T(98, 129, [激活], size: 9pt)

  // 2) 内皮细胞激活
  draw.rect(P(38, 152), P(158, 196), fill: rgb("#f2b8bc"), stroke: (paint: rgb("#c95a5a"), thickness: 1.4pt), radius: 18pt)
  draw.circle(P(120, 174), radius: 9 * u, fill: rgb("#e07a80"), stroke: none)
  T(98, 222, [内皮细胞], size: 9pt)
  T(98, 243, [激活], size: 9pt)

  // 3) 炎症反应 + 循环细胞募集
  T(98, 296, [炎症反应], size: 10pt, weight: "bold")
  // 红色发光渐变
  for k in range(10) {
    let kk = 10 - k
    draw.circle(P(98, 364), radius: (42 - kk * 3) * u, fill: rgb("#fbe0e0").lighten(kk * 4%), stroke: none)
  }
  draw.circle(P(98, 346), radius: 10 * u, fill: rgb("#9a7aa0"), stroke: none)
  draw.circle(P(82, 354), radius: 7 * u, fill: rgb("#a98ab0"), stroke: none)
  // 内皮管腔
  draw.rect(P(18, 394), P(178, 430), fill: rgb("#f7c6c8"), stroke: (paint: rgb("#c95a5a"), thickness: 1pt))
  for (dx, c) in ((-58, "#c3a0c8"), (-28, "#e08a8a"), (0, "#7fb0d0"), (34, "#c94a4a"), (62, "#c3a0c8")) {
    draw.circle(P(98 + dx, 412), radius: 8 * u, fill: rgb(c), stroke: none)
  }
  T(106, 462, [循环细胞], size: 9pt)
  T(106, 483, [募集], size: 9pt)

  // 4) DNA 损伤/修复与存活
  draw.circle(P(132, 520), radius: 30 * u, fill: white, stroke: (paint: rgb("#555555"), thickness: 1pt))
  T(132, 516, [DNA], size: 5.5pt)
  T(132, 530, [损伤], size: 5.5pt)
  // 双螺旋小图标
  for k in range(4) {
    draw.line(P(120 + k * 6, 538), P(123 + k * 6, 548), P(120 + k * 6, 556), stroke: rgb("#c94a4a"))
  }
  draw.circle(P(80, 580), radius: 22 * u, fill: rgb("#d9a6d0"), stroke: none)
  draw.circle(P(84, 582), radius: 9 * u, fill: rgb("#b46aa8"), stroke: none)
  blob(142, 580, 22, rgb("#c7a0cc"), amp: 0.2)
  draw.circle(P(140, 580), radius: 7 * u, fill: rgb("#9a6aa0"), stroke: none)
  T(108, 628, [DNA 修复], size: 9pt)
  T(108, 649, [细胞死亡/存活], size: 9pt)

  // ================= 中央大圆 =================
  draw.circle(P(612, 364), radius: 338 * u, fill: rgb("#eef5fb"), stroke: (paint: rgb("#9ab5d6"), thickness: 1.6pt))

  // 肌成纤维细胞分化（上方紫色梭形细胞群）
  for (x, y, ang) in ((535, 88, -8deg), (585, 78, 6deg), (615, 100, -4deg), (558, 106, 8deg)) {
    let pts = (P(x - 28, y), P(x, y - 13), P(x + 28, y), P(x, y + 13))
    draw.line(..pts, close: true, fill: rgb("#8e5aa0"), stroke: rgb("#6a3a7c"))
    draw.circle(P(x, y), radius: 5 * u, fill: rgb("#5e2f70"), stroke: none)
  }
  T(575, 146, [肌成纤维细胞], size: 8.5pt)
  T(575, 165, [分化], size: 8.5pt)

  // 血管生成（左上）
  draw.line(P(342, 236), P(420, 236), stroke: (paint: rgb("#e0918a"), thickness: 9pt))
  draw.line(P(378, 236), P(388, 196), P(404, 174), P(398, 150), stroke: (paint: rgb("#e0918a"), thickness: 7pt))
  draw.line(P(394, 188), P(372, 166), stroke: (paint: rgb("#e0918a"), thickness: 5pt))
  // 顶端分支小细胞
  for (dx, dy) in ((0, 0), (-12, -8), (10, -12), (-4, -18)) {
    draw.circle(P(398 + dx, 146 + dy), radius: 5 * u, fill: rgb("#c97a6a"), stroke: none)
  }
  T(392, 268, [血管生成], size: 8.5pt)

  // 衰老（左中浅蓝）
  blob(352, 346, 48, rgb("#9fd2ea"), stroke: rgb("#6fa8c8"), amp: 0.14)
  draw.circle(P(366, 340), radius: 16 * u, fill: rgb("#3a3a6a"), stroke: none)
  T(366, 430, [衰老], size: 8.5pt)

  // 巨噬细胞极化（左下两个紫色细胞）
  blob(432, 532, 42, rgb("#9a7ab0"), stroke: rgb("#6a4a80"), amp: 0.14)
  draw.circle(P(444, 536), radius: 19 * u, fill: rgb("#6a3a7c"), stroke: none)
  blob(518, 538, 42, rgb("#7a4a8a"), stroke: rgb("#4a2a5a"), amp: 0.16)
  draw.circle(P(530, 542), radius: 20 * u, fill: rgb("#3e2050"), stroke: none)
  for k in range(10) {
    let a = k * 36deg
    draw.circle(P(518 + 22 * calc.cos(a), 538 + 22 * calc.sin(a)), radius: 3 * u, fill: rgb("#3e2050"), stroke: none)
  }
  T(468, 598, [巨噬细胞], size: 8.5pt)
  T(468, 617, [极化], size: 8.5pt)

  // EMT（右上：红色环 + 灰色上皮细胞）
  draw.circle(P(720, 228), radius: 44 * u, fill: none, stroke: (paint: rgb("#d98a80"), thickness: 7pt))
  for (x, y, w) in ((798, 206, 16), (818, 200, 18), (838, 206, 16), (858, 220, 22)) {
    draw.rect(P(x, y), P(x + w, y + 40), fill: rgb("#d8cbbf"), stroke: rgb("#9a8a7a"), radius: 2pt)
    draw.circle(P(x + w / 2, y + 16), radius: 5 * u, fill: rgb("#8a7a6a"), stroke: none)
  }
  draw.line(P(798, 246), P(880, 248), stroke: (paint: rgb("#9a8a7a"), thickness: 2pt))
  T(730, 290, [内皮/上皮], size: 8.5pt)
  T(730, 309, [间质转化], size: 8.5pt)

  // 基质重塑（右中：紫色波浪线）
  for k in range(5) {
    let pts = ()
    for i in range(30) {
      let t = i / 29
      pts.push(P(700 + t * 150, 348 + k * 9 - 12 + 3 * calc.sin(t * 720deg)))
    }
    draw.line(..pts, stroke: (paint: rgb("#8e5aa0"), thickness: 1.4pt))
  }
  T(775, 404, [基质重塑], size: 8.5pt)

  // 免疫反应（右下三个小圆细胞）
  blob(700, 478, 26, rgb("#b9a8c9"), stroke: rgb("#8a7aa0"), amp: 0.15)
  draw.circle(P(700, 478), radius: 9 * u, fill: rgb("#8a6a9a"), stroke: none)
  blob(760, 484, 24, rgb("#d98a8a"), stroke: rgb("#b05a5a"), amp: 0.15)
  draw.circle(P(760, 484), radius: 9 * u, fill: rgb("#a04a4a"), stroke: none)
  blob(728, 530, 28, rgb("#8fbde0"), stroke: rgb("#5a8ab0"), amp: 0.12)
  draw.circle(P(728, 530), radius: 11 * u, fill: rgb("#4a78a0"), stroke: none)
  T(730, 588, [免疫应答], size: 8.5pt)

  // 右侧 Fibrosis Necrosis 框
  right-arrow(932, 356, 1024)
  draw.rect(P(1028, 300), P(1226, 400), fill: rgb("#9a3a96"), stroke: rgb("#7a2a76"), radius: 10pt)
  T(1127, 338, [纤维化], size: 12pt, fill: white, weight: "bold")
  T(1127, 366, [坏死], size: 12pt, fill: white, weight: "bold")

  // ================= 底部时间轴 =================
  // 辐射图标
  draw.circle(P(46, 738), radius: 27 * u, fill: rgb("#f2d64b"), stroke: (paint: black, thickness: 1.6pt))
  for k in range(3) {
    let a0 = (-90 + k * 120 - 28) * 1deg
    let a1 = (-90 + k * 120 + 28) * 1deg
    let pts = (P(46, 738), P(46 + 20 * calc.cos(a0), 738 + 20 * calc.sin(a0)))
    for j in range(1, 7) {
      let a = a0 + (a1 - a0) * j / 6
      pts.push(P(46 + 20 * calc.cos(a), 738 + 20 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: black, stroke: none)
  }
  draw.circle(P(46, 738), radius: 6 * u, fill: black, stroke: none)
  // 闪电
  draw.line(P(24, 770), P(58, 796), P(42, 802), P(70, 828), P(48, 804), P(64, 796), close: true, fill: rgb("#b04a9d"), stroke: none)
  // 时间轴
  draw.line(P(72, 792), P(1200, 792), stroke: (paint: black, thickness: 2.2pt))
  draw.line(P(1200, 792), P(1180, 783), stroke: (paint: black, thickness: 2.2pt))
  draw.line(P(1200, 792), P(1180, 801), stroke: (paint: black, thickness: 2.2pt))
  let ticks = ((196, "分钟"), (348, "小时"), (522, "天"), (718, "周"), (918, "月"), (1112, "年"))
  for (x, lab) in ticks {
    draw.line(P(x, 750), P(x, 810), stroke: (paint: black, thickness: 1.2pt))
    T(x, 738, lab, size: 10pt)
  }
})
