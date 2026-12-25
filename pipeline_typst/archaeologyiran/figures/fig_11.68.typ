// =====================================================================
// 图 11.68 —— War Kabud，精选铁器时代 III 随葬品（青铜器与陶器图版）
// 原图：figures/fig_11.68.jpg（1041×482）
// 说明：左侧：陶器 1–14（半边黑彩、斜线纹带）、马形来通杯 5、双联罐 6；
//       中部：青铜别针与短剑（Gul Khanan Murdah / Chamahzi Mumah /
//       Sar Kabud 三地对比）、剑 5、矛头 6–8、磨石 9、鹤嘴斧 10、
//       权杖头 11–13、铜盘 14；右侧：铜盘 1、碗 1–2、罐 3、饰牌 4、
//       手镯 5–6、指环 7、珠饰 8–9、别针 10、高柄铜器 11。
//       线图以手绘轮廓 + 黑色实心/斜线表示，器物位置按原图近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 482
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.0pt, lang: "zh", region: "cn")

#let ink = rgb("#151515")
#let faint = rgb("#8a8a8a")

// 半黑彩陶罐：左轮廓细线、右壁粗黑、口沿与平底
#let pot(cx, ytop, rw, bw, h, label: none, hat: 0, label-x: 0, label-y: 12) = {
  let yb = ytop + h
  // 左侧轮廓：口沿 → 颈 → 肩 → 腹 → 下腹 → 平底
  let L = (
    (cx - rw / 2, ytop), (cx - rw / 2, ytop + h * 0.08), (cx - rw / 2 - 2, ytop + h * 0.20),
    (cx - bw / 2, ytop + h * 0.38), (cx - bw / 2, ytop + h * 0.62),
    (cx - bw * 0.40, ytop + h * 0.85), (cx - bw * 0.30, yb),
  )
  draw.line(..L.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 0.6pt))
  // 右侧轮廓：粗黑壁
  let R = (
    (cx + rw / 2, ytop), (cx + rw / 2, ytop + h * 0.08), (cx + rw / 2 + 2, ytop + h * 0.20),
    (cx + bw / 2, ytop + h * 0.38), (cx + bw / 2, ytop + h * 0.62),
    (cx + bw * 0.40, ytop + h * 0.85), (cx + bw * 0.30, yb),
  )
  draw.line(..R.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 3.0pt))
  // 口沿、平底
  draw.line(P(cx - rw / 2, ytop), P(cx + rw / 2, ytop), stroke: (paint: ink, thickness: 1.3pt))
  draw.line(P(cx - rw / 2, ytop + 2), P(cx + rw / 2, ytop + 2), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(cx - bw * 0.30, yb), P(cx + bw * 0.30, yb), stroke: (paint: ink, thickness: 0.9pt))
  // 斜线纹带
  if hat >= 1 {
    let bx0 = cx - bw / 2 + 1
    let bx1 = cx + bw / 2 - 2
    for r in range(hat) {
      let ya = ytop + h * (0.22 + r * 0.16)
      let yb2 = ya + h * 0.13
      let n = 10
      for k in range(n) {
        let xa = bx0 + (bx1 - bx0) * k / n
        let xb = bx0 + (bx1 - bx0) * (k + 0.6) / n
        draw.line(P(xa, yb2), P(xb, ya), stroke: (paint: ink, thickness: 0.45pt))
      }
    }
  }
  if label != none {
    draw.content(P(cx + label-x, yb + label-y), text(size: 6.2pt)[#label], anchor: "center")
  }
}

// 双耳/鼓腹小罐（无黑彩，器身剖面线）
#let jar(cx, ytop, w, h, label: none, black: false) = {
  let hw = w / 2
  let yb = ytop + h
  draw.line(P(cx - hw * 0.6, ytop), P(cx - hw, ytop + h * 0.28), P(cx - hw, ytop + h * 0.62), P(cx - hw * 0.5, yb), P(cx + hw * 0.5, yb), P(cx + hw, ytop + h * 0.62), P(cx + hw, ytop + h * 0.28), P(cx + hw * 0.6, ytop), close: true, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  // 颈口
  draw.line(P(cx - hw * 0.55, ytop), P(cx - hw * 0.4, ytop - 7), P(cx + hw * 0.4, ytop - 7), P(cx + hw * 0.55, ytop), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(cx, ytop - 5), P(cx, yb), stroke: (paint: ink, thickness: 0.5pt))
  if black {
    draw.line(P(cx + hw, ytop + h * 0.28), P(cx + hw, ytop + h * 0.62), P(cx + hw * 0.5, yb), stroke: (paint: ink, thickness: 3.0pt))
  }
  if label != none {
    draw.content(P(cx, yb + 12), text(size: 6.2pt)[#label], anchor: "center")
  }
}

// 碗（剖面）
#let bowl(cx, ytop, w, h, label: none) = {
  let hw = w / 2
  draw.line(P(cx - hw, ytop), P(cx + hw, ytop), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(cx - hw, ytop), P(cx - hw * 0.8, ytop + h * 0.6), P(cx - hw * 0.35, ytop + h), P(cx + hw * 0.35, ytop + h), P(cx + hw * 0.8, ytop + h * 0.6), P(cx + hw, ytop), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(cx, ytop), P(cx, ytop + h), stroke: (paint: ink, thickness: 0.45pt))
  if label != none {
    draw.content(P(cx + hw - 4, ytop + h + 10), text(size: 6.2pt)[#label], anchor: "center")
  }
}

// 盘状器（同心圆）
#let disc(cx, cy, r, n: 7) = {
  for k in range(n) {
    draw.circle(P(cx, cy), radius: r * (1 - k * 0.11) * u, fill: none, stroke: (paint: ink, thickness: 0.6pt))
  }
  draw.circle(P(cx, cy), radius: r * 0.16 * u, fill: rgb("#555555"), stroke: (paint: ink, thickness: 0.5pt))
  draw.circle(P(cx, cy), radius: r * 0.30 * u, fill: none, stroke: (paint: ink, thickness: 0.5pt))
  // 盘沿细点
  for k in range(28) {
    let a = 2 * calc.pi * k / 28
    draw.circle(P(cx + r * 0.93 * calc.cos(a), cy + r * 0.93 * calc.sin(a)), radius: 0.7 * u, fill: ink, stroke: none)
  }
}

// 青铜别针：长柄 + 装饰头
#let pin(cx, ytop, h, head: "圆盘", label: none, label-y: 12, label-x: 0) = {
  let yb = ytop + h
  // 柄
  draw.line(P(cx - 2, ytop + 12), P(cx - 1.5, yb), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(cx + 2, ytop + 12), P(cx + 1.5, yb), stroke: (paint: ink, thickness: 1.0pt))
  // 柄上节
  for k in range(5) {
    draw.line(P(cx - 3, ytop + 22 + k * 10), P(cx + 3, ytop + 22 + k * 10), stroke: (paint: ink, thickness: 0.8pt))
  }
  if head == "圆盘" {
    // 圆盘头 + 小立兽
    draw.circle(P(cx, ytop + 4), radius: 10 * u, fill: white, stroke: (paint: ink, thickness: 0.8pt))
    draw.circle(P(cx, ytop + 4), radius: 6 * u, fill: rgb("#c9c9c9"), stroke: (paint: ink, thickness: 0.4pt))
    draw.line(P(cx - 10, ytop + 12), P(cx - 12, ytop + 20), P(cx, ytop + 22), P(cx + 12, ytop + 20), P(cx + 10, ytop + 12), stroke: (paint: ink, thickness: 0.8pt))
  } else if head == "十字" {
    // 新月/双角头
    draw.line(P(cx - 14, ytop + 14), P(cx - 8, ytop + 4), P(cx, ytop + 9), P(cx + 8, ytop + 4), P(cx + 14, ytop + 14), stroke: (paint: ink, thickness: 1.2pt))
    draw.circle(P(cx, ytop + 5), radius: 5 * u, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  } else if head == "fork" {
    // 三叉头
    draw.line(P(cx, ytop + 10), P(cx - 9, ytop), stroke: (paint: ink, thickness: 1.0pt))
    draw.line(P(cx, ytop + 10), P(cx, ytop - 2), stroke: (paint: ink, thickness: 1.0pt))
    draw.line(P(cx, ytop + 10), P(cx + 9, ytop), stroke: (paint: ink, thickness: 1.0pt))
  } else {
    // 菌状头
    draw.line(P(cx - 7, ytop + 10), P(cx - 9, ytop + 2), P(cx, ytop - 3), P(cx + 9, ytop + 2), P(cx + 7, ytop + 10), close: true, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  }
  if label != none {
    draw.content(P(cx + label-x, yb + label-y), text(size: 6.2pt)[#label], anchor: "center")
  }
}

// 剑 / 矛头（细长叶片形）
#let blade(cx, ytop, w, h, label: none, tip: 0.16) = {
  let hw = w / 2
  draw.line(P(cx, ytop), P(cx + hw, ytop + h * tip), P(cx + hw * 0.8, ytop + h * 0.75), P(cx, ytop + h), P(cx - hw * 0.8, ytop + h * 0.75), P(cx - hw, ytop + h * tip), close: true, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(cx, ytop + 4), P(cx, ytop + h - 4), stroke: (paint: ink, thickness: 0.45pt))
  if label != none {
    draw.content(P(cx + hw + 8, ytop + h * 0.9), text(size: 6.2pt)[#label], anchor: "center")
  }
}

// 手镯（开口粗环）
#let bracelet(cx, cy, r, gap: 24, label: none) = {
  // 用多段圆弧近似开口环
  let pts = ()
  let n = 26
  for i in range(n + 1) {
    let a = (gap / 2 + (360 - gap) * i / n) * calc.pi / 180 - calc.pi / 2
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: 3.2pt, cap: "round", join: "round"))
  draw.line(..pts.map(p => p), stroke: none)
  // 内圈细线
  let pts2 = ()
  for i in range(n + 1) {
    let a = (gap / 2 + (360 - gap) * i / n) * calc.pi / 180 - calc.pi / 2
    pts2.push(P(cx + (r - 4.5) * calc.cos(a), cy + (r - 4.5) * calc.sin(a)))
  }
  draw.line(..pts2, stroke: (paint: ink, thickness: 0.6pt))
  if label != none {
    draw.content(P(cx, cy + r + 16), text(size: 6.2pt)[#label], anchor: "center")
  }
}

// 比例尺（黑白小段，无文字）
#let sbar(x, y, w: 60, seg: 10) = {
  let n = int(w / seg)
  for i in range(n) {
    draw.rect(P(x + i * seg, y), P(x + (i + 1) * seg, y + 3), fill: if calc.rem(i, 2) == 0 { ink } else { white }, stroke: (paint: ink, thickness: 0.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：陶器 1–14 =================
  // 第一行 1–4
  pot(54, 30, 34, 58, 66, label: "1", label-y: 8)
  pot(132, 32, 32, 48, 62, label: "2", label-y: 8)
  pot(204, 36, 26, 40, 54, label: "3", label-y: 8)
  pot(316, 20, 44, 72, 92, label: "4", label-y: 8)
  // 顶部小圈足/流
  draw.circle(P(232, 42), radius: 6 * u, fill: white, stroke: (paint: ink, thickness: 0.8pt))

  // 马形来通杯 5（左侧中部）
  // 身
  draw.line(P(66, 155), P(60, 195), P(64, 265), P(76, 301), P(94, 309), P(120, 301), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(64, 191), P(120, 175), P(170, 165), P(198, 141), P(214, 133), stroke: (paint: ink, thickness: 0.7pt))
  // 头/颈
  draw.line(P(198, 141), P(214, 113), P(240, 105), P(248, 121), P(232, 133), P(214, 133), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(216, 123), P(230, 125), stroke: (paint: ink, thickness: 0.6pt))
  // 尾
  draw.line(P(58, 141), P(48, 137), P(44, 161), P(52, 181), P(60, 175), stroke: (paint: ink, thickness: 0.7pt))
  // 前支腿与来通管
  draw.line(P(186, 155), P(198, 205), P(206, 265), P(200, 307), P(180, 309), P(176, 275), P(182, 223), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(182, 223), P(176, 275), stroke: (paint: faint, thickness: 0.4pt))
  // 圆孔
  draw.circle(P(150, 161), radius: 12 * u, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(66, 265), P(64, 309), stroke: (paint: ink, thickness: 0.7pt))
  // 颈部鬃毛短线
  for k in range(5) {
    draw.line(P(196 + k * 4, 180 + k * 2), P(202 + k * 4, 200 + k * 1.5), stroke: (paint: ink, thickness: 0.45pt))
  }
  draw.content(P(104, 315), text(size: 6.2pt)[5], anchor: "center")

  // 双联罐 6
  jar(212, 262, 46, 56)
  jar(252, 256, 42, 62, black: true)
  // 连接管
  draw.line(P(228, 272), P(236, 272), stroke: (paint: ink, thickness: 3.0pt))
  draw.content(P(270, 334), text(size: 6.2pt)[6], anchor: "center")

  // 第二行 7–10
  pot(44, 330, 34, 56, 64, label: "7")
  pot(120, 340, 30, 46, 56, label: "8")
  pot(190, 330, 38, 56, 64, label: "9")
  pot(268, 330, 38, 58, 64, label: "10")

  // 第三行 11–14（带斜线纹）
  pot(46, 400, 30, 52, 60, label: "11", hat: 1)
  pot(116, 404, 34, 52, 56, label: "12", hat: 1)
  pot(184, 400, 28, 46, 60, label: "13", hat: 1)
  pot(264, 392, 34, 56, 68, label: "14", hat: 1)
  // 小剖面圆
  draw.circle(P(48, 470), radius: 9 * u, fill: rgb("#dddddd"), stroke: (paint: ink, thickness: 0.6pt))
  for k in range(5) {
    draw.line(P(41 + k * 3, 462), P(44 + k * 3, 478), stroke: (paint: ink, thickness: 0.4pt))
  }

  // 比例尺（陶器组上方）
  sbar(196, 158, w: 70, seg: 10)

  // ================= 中部：青铜别针与兵器 =================
  // 顶部四枚别针
  pin(392, 30, 68, head: "圆盘", label: "1", label-x: -14, label-y: 11)
  pin(462, 26, 70, head: "十字", label: "2", label-x: -14, label-y: 11)
  pin(524, 26, 68, head: "十字", label: "3", label-x: -14, label-y: 11)
  pin(590, 26, 66, head: "fork", label: "4", label-x: 0, label-y: 11)
  // 别针头部小圆盘/横椭圆
  draw.circle(P(462, 46), radius: 4 * u, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.circle(P(524, 48), radius: 4 * u, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 长青铜剑 5（右侧）
  blade(668, 22, 13, 230, label: "5", tip: 0.08)
  // 剑格
  draw.line(P(660, 30), P(676, 30), stroke: (paint: ink, thickness: 1.6pt))
  // 别针 6–8（矛头形）
  blade(518, 150, 8, 60, label: "6", tip: 0.22)
  blade(550, 146, 10, 146, label: "7", tip: 0.12)
  blade(618, 150, 8, 142, label: "8", tip: 0.12)
  // 环柄
  draw.circle(P(534, 300), radius: 7 * u, fill: none, stroke: (paint: ink, thickness: 1.2pt))
  draw.circle(P(600, 300), radius: 7 * u, fill: none, stroke: (paint: ink, thickness: 1.2pt))
  // 磨石 9（两块长条石）
  draw.line(P(386, 208), P(500, 210), P(506, 222), P(392, 220), close: true, fill: rgb("#dcdcdc"), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(388, 232), P(498, 236), P(494, 268), P(404, 264), close: true, fill: rgb("#dcdcdc"), stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(408, 214), radius: 5 * u, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(506, 272), text(size: 6.2pt)[9], anchor: "center")
  // 鹤嘴斧 10
  draw.line(P(356, 316), P(470, 304), P(500, 318), P(430, 328), P(420, 368), P(404, 368), P(398, 326), close: true, fill: rgb("#dcdcdc"), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(424, 328), P(500, 366), P(462, 374), P(412, 344), close: true, fill: rgb("#cfcfcf"), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(410, 310), P(410, 374), stroke: (paint: ink, thickness: 2.4pt))
  for k in range(4) {
    draw.line(P(400, 368 + k * 5), P(420, 368 + k * 5), stroke: (paint: ink, thickness: 1.0pt))
  }
  draw.content(P(452, 386), text(size: 6.2pt)[10], anchor: "center")
  // 权杖头 11–13
  for (mx, ml) in ((390, "11"), (434, "12"), (480, "13")) {
    draw.line(P(mx - 14, 150), P(mx - 16, 170), P(mx - 12, 192), P(mx + 12, 192), P(mx + 16, 170), P(mx + 14, 150), close: true, fill: rgb("#d8d8d8"), stroke: (paint: ink, thickness: 0.8pt))
    for k in range(4) {
      draw.line(P(mx - 14 + k * 1, 157 + k * 8), P(mx + 14 - k * 1, 157 + k * 8), stroke: (paint: ink, thickness: 0.5pt))
    }
    draw.line(P(mx - 10, 144), P(mx + 10, 144), stroke: (paint: ink, thickness: 1.4pt))
    draw.content(P(mx, 202), text(size: 6.2pt)[#ml], anchor: "center")
  }
  // 铜盘 14 + 下方小座
  disc(592, 360, 44, n: 8)
  draw.line(P(552, 410), P(632, 410), P(624, 426), P(604, 432), P(592, 426), P(580, 432), P(560, 426), close: true, fill: rgb("#e0e0e0"), stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(536, 420), text(size: 5.4pt)[恰马赫齐], anchor: "center")
  draw.content(P(536, 430), text(size: 5.4pt)[Mumah], anchor: "center")
  draw.content(P(638, 426), text(size: 6.2pt)[14], anchor: "center")
  // 小比例尺（中部）
  sbar(376, 288, w: 46, seg: 8)

  // 地名标签（顶部别针下方）
  draw.content(P(398, 120), text(size: 5.0pt)[Gul Khanan], anchor: "center")
  draw.content(P(398, 129), text(size: 5.0pt)[Murdah], anchor: "center")
  draw.content(P(468, 120), text(size: 5.0pt)[恰马赫齐], anchor: "center")
  draw.content(P(468, 129), text(size: 5.0pt)[Mumah], anchor: "center")
  draw.content(P(548, 124), text(size: 5.0pt)[Sar Kabud], anchor: "center")

  // ================= 右侧：铜盘、碗、罐、饰牌、手镯等 =================
  // 铜盘 1（右上）
  disc(752, 68, 48, n: 8)
  draw.content(P(760, 120), text(size: 6.2pt)[1], anchor: "center")
  // 碗 1、2（盘下方）
  bowl(752, 142, 76, 32, label: "1")
  bowl(850, 142, 78, 32, label: "2")
  // 罐 3
  draw.line(P(818, 46), P(806, 62), P(804, 84), P(812, 98), P(846, 100), P(858, 86), P(856, 62), P(840, 46), close: true, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(818, 46), P(840, 46), stroke: (paint: ink, thickness: 1.2pt))
  for k in range(3) {
    draw.line(P(806, 64 + k * 10), P(856, 62 + k * 10), stroke: (paint: ink, thickness: 0.6pt))
  }
  draw.content(P(858, 106), text(size: 6.2pt)[3], anchor: "center")
  // 小比例尺（盘右侧）
  sbar(786, 28, w: 30, seg: 6)
  // 长方形饰牌 4
  draw.rect(P(880, 52), P(950, 86), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.rect(P(884, 56), P(946, 82), fill: none, stroke: (paint: ink, thickness: 0.5pt))
  for k in range(8) {
    draw.line(P(886 + k * 7, 58), P(886 + k * 7, 80), stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.line(P(892, 68), P(938, 68), stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(958, 74), text(size: 6.2pt)[4], anchor: "center")
  // 手镯 5、6
  bracelet(788, 228, 36, gap: 26, label: "5")
  bracelet(886, 228, 36, gap: 26, label: "6")
  // 指环 7
  draw.circle(P(852, 316), radius: 14 * u, fill: none, stroke: (paint: ink, thickness: 2.0pt))
  draw.circle(P(852, 316), radius: 10 * u, fill: none, stroke: (paint: ink, thickness: 0.5pt))
  draw.circle(P(874, 312), radius: 4 * u, fill: ink, stroke: none)
  draw.content(P(852, 340), text(size: 6.2pt)[7], anchor: "center")
  // 珠饰 8、9
  let beads = ((738, 356, 5), (752, 364, 4), (766, 356, 4), (780, 364, 5), (794, 356, 4), (808, 360, 4), (896, 366, 7))
  for (bx, by, br) in beads {
    draw.circle(P(bx, by), radius: br * u, fill: rgb("#cfcfcf"), stroke: (paint: ink, thickness: 0.7pt))
  }
  draw.content(P(818, 388), text(size: 6.2pt)[9], anchor: "center")
  // 三角形小饰 8
  draw.line(P(880, 376), P(906, 368), P(914, 384), P(890, 390), close: true, fill: rgb("#cfcfcf"), stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(916, 400), text(size: 6.2pt)[8], anchor: "center")
  // 小别针 10（四枚）
  for (px, py) in ((776, 420), (792, 420), (822, 420), (846, 420)) {
    draw.circle(P(px, py), radius: 4 * u, fill: white, stroke: (paint: ink, thickness: 0.8pt))
    draw.circle(P(px + 8, py), radius: 3 * u, fill: white, stroke: (paint: ink, thickness: 0.8pt))
    draw.line(P(px + 2, py + 4), P(px + 4, py + 26), stroke: (paint: ink, thickness: 1.0pt))
  }
  draw.content(P(842, 456), text(size: 6.2pt)[10], anchor: "center")
  // 高柄铜器 11（右侧竖长）
  let sx = 986
  // 顶饰（带翼神兽/花饰）
  draw.line(P(sx - 14, 196), P(sx - 18, 180), P(sx - 8, 186), P(sx, 172), P(sx + 8, 186), P(sx + 18, 180), P(sx + 14, 196), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(sx - 6, 196), P(sx - 8, 210), P(sx, 220), P(sx + 8, 210), P(sx + 6, 196), stroke: (paint: ink, thickness: 1.0pt))
  draw.circle(P(sx, 232), radius: 9 * u, fill: rgb("#d8d8d8"), stroke: (paint: ink, thickness: 0.8pt))
  // 柄杆
  draw.line(P(sx - 4, 242), P(sx - 3, 420), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(sx + 4, 242), P(sx + 3, 420), stroke: (paint: ink, thickness: 1.2pt))
  // 节与底座
  for (yy, ww) in ((280, 12), (330, 12), (370, 14), (440, 18)) {
    draw.line(P(sx - ww, yy), P(sx + ww, yy), stroke: (paint: ink, thickness: 2.2pt))
  }
  draw.line(P(sx - 14, 450), P(sx + 14, 450), P(sx + 10, 466), P(sx - 10, 466), close: true, fill: rgb("#d0d0d0"), stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(1014, 458), text(size: 6.2pt)[11], anchor: "center")
})
