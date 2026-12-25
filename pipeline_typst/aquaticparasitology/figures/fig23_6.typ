// ─────────────────────────────────────────────────────────────────────────────
// 图 23.6  影响养殖鱼若干寄生虫病管理的措施实例（矩阵式示意图）
//   列：Amoebic Gill Disease (Atlantic Salmon)、Sea lice infection (Atlantic Salmon)、
//       Blood fluke infection (bluefin tuna)、Monogenean infection (amberjack)；
//   行：MANAGEMENT OPTION、Functional Diet、Biological Control、Physical and mechanical controls、
//       Chemical treatments、Non-chemical treatments、Vaccination、Selective breeding。
//   灰底＝该病无对应措施；其余单元格为文字说明与手绘示意图（鱼、网箱、海藻、卵、药浴等）。
//   表格线、文字与图标位置按原图像素量取；鱼与设施为示意性手绘近似。
// ─────────────────────────────────────────────────────────────────────────────
#set page(width: 13.0cm, height: 14.58cm, margin: 0pt)
#set text(font: "Arial", size: 6.8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1873
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))

#let cTeal = rgb("#35bdb5")
#let cDark = rgb("#211f20")
#let cGrey = rgb("#d2d3d5")
#let cBlue = rgb("#4a6fb0")
#let cRed = rgb("#e86c6c")
#let cKelp = rgb("#2f9a8e")

// 文本
#let lab(x, y, s, size: 6.8pt, fill: black, weight: "regular", anchor: "west") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, s), anchor: anchor)

// 通用鱼：白身黑边、青绿鳍；kind 0 鲑（纺锤形）、1 金枪鱼（细长新月尾）、2 鲹（流线）
#let fishArt(cx, cy, ln, kind: 0) = {
  let hw = ln / 2
  let hh = ln * (if kind == 1 { 0.155 } else { 0.18 })
  let bst = (paint: black, thickness: 1.4pt, join: "round")
  let fst = (paint: black, thickness: 1.2pt, join: "round")
  // 尾鳍（青绿）
  if kind == 1 {
    draw.line(P(cx - hw * 0.80, cy), P(cx - hw * 1.02, cy - hh * 2.0), P(cx - hw * 1.18, cy), P(cx - hw * 1.02, cy + hh * 2.0), close: true, fill: cTeal, stroke: fst)
  } else {
    draw.line(P(cx - hw * 0.82, cy), P(cx - hw * 1.28, cy - hh * 1.25), P(cx - hw * 1.12, cy), P(cx - hw * 1.28, cy + hh * 1.25), close: true, fill: cTeal, stroke: fst)
  }
  // 背鳍
  draw.line(P(cx - hw * 0.28, cy - hh * 0.82), P(cx - hw * 0.05, cy - hh * 1.75), P(cx + hw * 0.22, cy - hh * 0.82), close: true, fill: cTeal, stroke: fst)
  // 臀鳍
  draw.line(P(cx - hw * 0.28, cy + hh * 0.82), P(cx - hw * 0.05, cy + hh * 1.55), P(cx + hw * 0.16, cy + hh * 0.82), close: true, fill: cTeal, stroke: fst)
  // 胸鳍
  draw.line(P(cx + hw * 0.10, cy + hh * 0.15), P(cx - hw * 0.10, cy + hh * 0.95), P(cx + hw * 0.28, cy + hh * 0.42), close: true, fill: cTeal, stroke: fst)
  // 身体
  draw.circle(P(cx, cy), radius: (hw * u, hh * u), fill: white, stroke: bst)
  // 头/眼/鳃
  draw.circle(P(cx + hw * 0.62, cy - hh * 0.18), radius: 2.2 * u, fill: white, stroke: bst)
  draw.circle(P(cx + hw * 0.62, cy - hh * 0.18), radius: 0.9 * u, fill: black, stroke: none)
  draw.arc(P(cx + hw * 0.45, cy), start: 300deg, stop: 60deg, radius: (hh * 0.9 * u, hh * 1.0 * u), stroke: (paint: black, thickness: 1pt))
  // 侧线（点线）
  for k in range(0, 9) {
    draw.circle(P(cx - hw * 0.55 + k * hw * 0.11, cy + hh * 0.1 + k * hh * 0.03), radius: 0.8 * u, fill: black, stroke: none)
  }
}

// 小清洁鱼（青绿色）
#let miniFish(cx, cy, ln, dir: 1) = {
  let hw = ln / 2
  let hh = ln * 0.24
  draw.line(P(cx - dir * hw * 0.8, cy), P(cx - dir * hw * 1.3, cy - hh), P(cx - dir * hw * 1.3, cy + hh), close: true, fill: cKelp, stroke: (paint: black, thickness: 0.8pt))
  draw.circle(P(cx, cy), radius: (hw * u, hh * u), fill: cTeal, stroke: (paint: black, thickness: 0.8pt))
  draw.circle(P(cx + dir * hw * 0.5, cy - hh * 0.2), radius: 1.2 * u, fill: white, stroke: none)
  draw.circle(P(cx + dir * hw * 0.5, cy - hh * 0.2), radius: 0.5 * u, fill: black, stroke: none)
}

// 深色鱼剪影（网箱内）
#let silFish(cx, cy, ln, dir: 1) = {
  let hw = ln / 2
  let hh = ln * 0.24
  draw.line(P(cx - dir * hw * 0.8, cy), P(cx - dir * hw * 1.25, cy - hh), P(cx - dir * hw * 1.25, cy + hh), close: true, fill: cDark, stroke: none)
  draw.circle(P(cx, cy), radius: (hw * u, hh * u), fill: cDark, stroke: none)
}

// 波浪水线：y 起 3 条，宽 w，青绿/蓝色
#let waves(x, y, w, col: cTeal, n: 3, gap: 9) = {
  for k in range(0, n) {
    let yy = y + k * gap
    let pts = range(0, 9).map(i => (x + w * i / 8, yy + (if calc.even(i) { -4 } else { 4 })))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: 2pt, join: "round", cap: "round"))
  }
}

// 网箱示意：cx 中心、topY 顶部、w 宽、h 高；variant: "skirt" / "snorkel" / "bubble" / "plain"
#let netPen(cx, topY, w, h, variant: "plain", nfish: 3) = {
  let x0 = cx - w / 2
  let x1 = cx + w / 2
  let bot = topY + h
  // 顶部栏杆
  draw.line(P(x0 - 8, topY), P(x1 + 8, topY), stroke: (paint: black, thickness: 2pt))
  for k in range(0, 7) {
    let xx = x0 - 4 + k * (w + 8) / 6
    draw.line(P(xx, topY - 12), P(xx, topY + 4), stroke: (paint: black, thickness: 1.4pt))
  }
  // 网箱轮廓（底部尖角）
  draw.line(P(x0, topY), P(x0, bot - 14), P(cx, bot), P(x1, bot - 14), P(x1, topY), stroke: (paint: black, thickness: 1.8pt, join: "round"))
  if variant == "snorkel" {
    // 顶部蓝色集鱼/浮筒带 + 竖管
    draw.rect(P(x0 - 6, topY + 6), P(x1 + 6, topY + 30), fill: rgb("#5d7fc0"), stroke: (paint: black, thickness: 1.4pt))
    draw.line(P(cx, topY - 34), P(cx, topY + 6), stroke: (paint: black, thickness: 6pt))
    draw.line(P(cx, topY - 34), P(cx, topY + 6), stroke: (paint: rgb("#5d7fc0"), thickness: 3pt))
  }
  if variant == "skirt" {
    // 顶部裙网（虚线矩形）
    draw.rect(P(x0, topY + 8), P(x1, topY + 80), fill: rgb("#8fa6cc"), stroke: (paint: rgb("#33456b"), thickness: 1.4pt, dash: (array: (3pt, 2pt), phase: 0pt)))
  }
  // 水面波纹
  waves(x0 - 8, topY + 22, w + 16, col: cTeal, n: 1, gap: 0)
  waves(x1 - 18, topY + 40, 26, col: cTeal, n: 1, gap: 0)
  if variant == "bubble" {
    for k in range(0, 10) {
      draw.circle(P(x0 + 8 + calc.rem(k * 37, 120), topY + 28 + calc.rem(k * 53, 90)), radius: (2 + calc.rem(k, 3)) * u, fill: none, stroke: (paint: cTeal, thickness: 1pt))
    }
  }
  // 鱼剪影
  let ys = if nfish == 3 { (0.42, 0.64, 0.84) } else { (0.48, 0.74) }
  for k in range(0, ys.len()) {
    let yy = topY + h * ys.at(k)
    let dir = if calc.even(k) { 1 } else { -1 }
    let xx = if dir == 1 { cx - w * 0.12 } else { cx + w * 0.10 }
    silFish(xx, yy, w * 0.36, dir: dir)
  }
}

// 海藻（水螅/藻类中间宿主示意）
#let kelp(cx, cy) = {
  // 根部
  draw.line(P(cx, cy + 55), P(cx - 8, cy + 92), stroke: (paint: rgb("#8a6a4a"), thickness: 2pt, join: "round"))
  draw.line(P(cx, cy + 55), P(cx + 8, cy + 95), stroke: (paint: rgb("#8a6a4a"), thickness: 2pt, join: "round"))
  draw.line(P(cx, cy + 55), P(cx + 2, cy + 100), stroke: (paint: rgb("#8a6a4a"), thickness: 2pt, join: "round"))
  // 多条带状藻体
  for k in range(0, 5) {
    let sx = cx
    let sy = cy + 45
    let ex = cx + (k - 2) * 22
    let ey = cy - 55 + calc.rem(k, 2) * 12
    draw.bezier(P(sx, sy), P(ex, ey), P(cx + (k - 2) * 30, cy + 10), P(ex + (k - 2) * 10, cy - 20), stroke: (paint: cKelp, thickness: 5pt, cap: "round"))
    draw.bezier(P(ex - 12, ey + 18), P(ex + 2, ey + 2), P(ex - 18, ey + 2), P(ex - 6, ey - 8), stroke: (paint: cKelp, thickness: 2.5pt, cap: "round"))
  }
}

// 寄生虫卵（带尾）
#let eggIcon(cx, cy, r: 20) = {
  draw.circle(P(cx, cy), radius: r * u, fill: cTeal, stroke: (paint: black, thickness: 1.6pt))
  draw.circle(P(cx - r * 0.15, cy - r * 0.1), radius: r * 0.5 * u, fill: rgb("#8fd8d2"), stroke: none)
  draw.bezier(P(cx, cy + r), P(cx + 26, cy + r + 40), P(cx - 4, cy + r + 22), P(cx + 14, cy + r + 28), stroke: (paint: black, thickness: 1.4pt))
  draw.circle(P(cx + 28, cy + r + 42), radius: 4 * u, fill: white, stroke: (paint: black, thickness: 1.2pt))
}

// 机械除虱喷嘴（扇形水流 + 刷弧）
#let delouse(cx, cy) = {
  // 喷嘴扇形
  draw.line(P(cx - 45, cy), P(cx + 8, cy - 22), P(cx + 8, cy + 22), close: true, fill: rgb("#4e78a8"), stroke: none)
  for k in range(0, 5) {
    let a = (-28 + k * 14) * 1deg
    draw.line(P(cx + 6, cy), P(cx + 40, cy + 30 * calc.sin(a)), stroke: (paint: rgb("#3f6a9a"), thickness: 2.2pt, cap: "round"))
  }
  // 刷弧（3 道弧 + 短线）
  for k in range(0, 3) {
    let rr = 26 + k * 12
    draw.arc(P(cx + 28 + rr, cy), start: 130deg, stop: 230deg, radius: (rr * u, rr * u), stroke: (paint: rgb("#4e78a8"), thickness: 3pt, cap: "round"))
  }
  for (dx, dy) in ((52, -34), (60, 0), (52, 34)) {
    draw.line(P(cx + 40, cy + dy * 0.7), P(cx + 40 + dx, cy + dy), stroke: (paint: rgb("#4e78a8"), thickness: 2pt, cap: "round"))
  }
}

// 红色上箭头（升温）
#let redUp(x, y) = {
  draw.line(P(x, y + 22), P(x, y - 6), stroke: (paint: cRed, thickness: 5pt, cap: "round"))
  draw.line(P(x - 11, y + 4), P(x, y - 12), P(x + 11, y + 4), close: true, fill: cRed, stroke: none)
}

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -14.58cm), fill: white, stroke: none)

  // ── 灰底单元格 ──
  draw.rect(P(318, 336), P(613.5, 493), fill: cGrey, stroke: none)       // Biological Control / AGD
  draw.rect(P(968, 336), P(1301, 493), fill: cGrey, stroke: none)       // Biological Control / Blood fluke
  draw.rect(P(1301, 336), P(1664, 493), fill: cGrey, stroke: none)      // Biological Control / Monogenean
  draw.rect(P(318, 495), P(613.5, 1026), fill: cGrey, stroke: none)     // Physical / AGD

  // ── 左列深色底 ──
  draw.rect(P(5, 5), P(318, 1867), fill: cDark, stroke: none)

  // ── 表头文字 ──
  lab(20, 132, [管理], size: 7.4pt, fill: white, weight: "bold")
  lab(20, 178, [方案], size: 7.4pt, fill: white, weight: "bold")
  lab(335, 36, [阿米巴鳃病], size: 6.8pt, weight: "bold")
  lab(335, 82, [（大西洋鲑）], size: 6.8pt, weight: "bold")
  lab(632, 36, [海虱感染], size: 6.8pt, weight: "bold")
  lab(632, 82, [（大西洋鲑）], size: 6.8pt, weight: "bold")
  lab(987, 36, [血吸虫感染], size: 6.8pt, weight: "bold")
  lab(987, 82, [（蓝鳍金枪鱼）], size: 6.8pt, weight: "bold")
  lab(1318, 36, [单殖吸虫感染], size: 6.8pt, weight: "bold")
  lab(1318, 82, [（鰤鱼）], size: 6.8pt, weight: "bold")

  // ── 表头鱼种示意 ──
  fishArt(462, 180, 225, kind: 0)    // Atlantic salmon
  fishArt(772, 180, 225, kind: 0)    // Atlantic salmon
  fishArt(1125, 175, 250, kind: 1)   // bluefin tuna
  fishArt(1460, 176, 255, kind: 2)   // amberjack

  // ── 行标题（仅深色列）──
  let rlab(y, s1, s2, s3) = {
    lab(20, y, s1, size: 7.2pt, fill: white, weight: "bold")
    if s2 != none { lab(20, y + 44, s2, size: 7.2pt, fill: white, weight: "bold") }
    if s3 != none { lab(20, y + 88, s3, size: 7.2pt, fill: white, weight: "bold") }
  }
  rlab(288, [功能性饲料], none, none)
  rlab(396, [生物], [防治], none)
  rlab(558, [物理与], [机械], [防治])
  rlab(1102, [化学], [治疗], none)
  rlab(1398, [非化学], [治疗], none)
  rlab(1706, [疫苗接种], none, none)
  rlab(1816, [选择性育种], none, none)

  // ── Functional Diet 行 ──
  lab(465, 290, [商业化], anchor: "center")
  lab(790, 290, [商业化], anchor: "center")
  lab(1135, 290, [不适用], anchor: "center")
  lab(1482, 290, [商业化], anchor: "center")

  // ── Biological Control 行 ──
  lab(632, 405, [清洁], size: 7.4pt)
  lab(632, 442, [鱼], size: 7.4pt)
  fishArt(835, 425, 210, kind: 0)
  miniFish(790, 352, 38, dir: 1)
  miniFish(900, 390, 34, dir: -1)
  miniFish(912, 490, 38, dir: 1)
  miniFish(864, 510, 34, dir: 1)

  // ── Physical and mechanical controls 行 ──
  lab(632, 518, [屏障：], size: 7.4pt, weight: "bold")
  lab(632, 578, [裙网], size: 7.4pt)
  netPen(878, 528, 150, 130, variant: "skirt", nfish: 3)
  lab(632, 692, [浮筒式], size: 7.4pt)
  lab(632, 730, [海网箱], size: 7.4pt)
  netPen(878, 690, 150, 162, variant: "snorkel", nfish: 3)
  lab(632, 832, [气泡幕], size: 7.4pt)
  netPen(878, 866, 150, 148, variant: "bubble", nfish: 3)

  lab(985, 686, [离岸], size: 7.4pt)
  lab(985, 724, [养殖], size: 7.4pt)
  netPen(1215, 596, 150, 120, variant: "plain", nfish: 3)
  lab(985, 866, [物理清除], size: 6.6pt)
  lab(985, 902, [中间宿主], size: 6.6pt)
  kelp(1235, 866)

  lab(1318, 590, [网箱], size: 7.4pt)
  lab(1318, 630, [排列/], size: 7.4pt)
  lab(1318, 668, [布设], size: 7.4pt)
  netPen(1570, 528, 140, 130, variant: "plain", nfish: 3)
  lab(1318, 888, [物理清除], size: 7.4pt)
  lab(1318, 928, [虫卵], size: 7.4pt)
  eggIcon(1490, 862)
  eggIcon(1552, 872)
  eggIcon(1532, 916)

  // ── Chemical treatments 行 ──
  lab(335, 1140, [过氧化氢], size: 7.4pt)
  lab(632, 1072, [甲维盐苯甲酸盐、], size: 7.2pt)
  lab(632, 1112, [甲基吡啶磷、], size: 7.2pt)
  lab(632, 1152, [溴氰菊酯、], size: 7.2pt)
  lab(632, 1192, [过氧化氢], size: 7.2pt)
  lab(1135, 1125, [吡喹酮], size: 7.4pt, anchor: "center")
  lab(1318, 1066, [吡喹酮、], size: 7.2pt)
  lab(1318, 1106, [芬苯达唑/非班太尔、], size: 6.8pt)
  lab(1318, 1146, [福尔马林、], size: 7.2pt)
  lab(1318, 1186, [过氧化氢], size: 7.2pt)

  // ── Non-chemical treatments 行 ──
  lab(335, 1330, [淡水], size: 7.4pt)
  waves(440, 1345, 88, col: cBlue, n: 2, gap: 10)

  lab(632, 1312, [温水], size: 7.4pt)
  waves(820, 1308, 100, col: cTeal, n: 3, gap: 10)
  redUp(842, 1262)
  redUp(875, 1262)

  lab(632, 1432, [淡水], size: 7.4pt)
  waves(820, 1425, 100, col: cBlue, n: 2, gap: 11)

  lab(632, 1532, [机械], size: 7.4pt)
  lab(632, 1572, [除虱], size: 7.4pt)
  delouse(830, 1555)

  lab(1135, 1395, [不适用], size: 7.4pt, anchor: "center")

  lab(1318, 1330, [淡水], size: 7.4pt)
  waves(1490, 1345, 88, col: cBlue, n: 2, gap: 10)

  // ── Vaccination 行 ──
  lab(465, 1712, [实验性], anchor: "center")
  lab(790, 1712, [商业化], anchor: "center")
  lab(1135, 1712, [不适用], anchor: "center")
  lab(1482, 1712, [不适用], anchor: "center")

  // ── Selective breeding 行 ──
  lab(465, 1822, [商业化], anchor: "center")
  lab(790, 1822, [商业化], anchor: "center")
  lab(1135, 1822, [不适用], anchor: "center")
  lab(1482, 1822, [商业化], anchor: "center")

  // ── 表格线 ──
  let th = 2.4pt
  draw.rect(P(5, 5), P(1664, 1867), fill: none, stroke: (paint: black, thickness: th))
  for y in (242.5, 335, 494.5, 1027.5, 1245, 1646.5, 1770.5) { draw.line(P(5, y), P(1664, y), stroke: (paint: black, thickness: th)) }
  for x in (318, 613.5, 968, 1301) { draw.line(P(x, 5), P(x, 1867), stroke: (paint: black, thickness: th)) }
})
