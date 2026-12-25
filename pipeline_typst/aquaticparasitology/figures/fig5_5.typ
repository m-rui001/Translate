// =====================================================================
// 图 5.5  单殖吸虫幼虫（oncomiracidium / 幼虫期）解剖结构模式图
// 原图 1250 x 1066 px；坐标沿用原图像素（左上原点，y 向下）。
// 左：虫体内部解剖（M 口，PH 咽，IN 肠，S 颗粒区/分泌物）；
// 右：自由游泳幼虫（CI 体纤毛，CF 感觉纤毛束，LG 侧腺，DO 口/吸盘，
// S 吸盘），体表密布纤毛，后方为圆形后吸器。
// =====================================================================
#set page(width: 18cm, height: 15.35cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1066
#let u = 18cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, anchor: "center", bold: false) = draw.content(
  P(x, y), text(size: size, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 1pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1.6pt + rgb("#2e2e2e"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.6pt + rgb("#2e2e2e")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)
// 沿闭合轮廓绘制纤毛（外法线方向），length 可为函数
#let cilia(pts, len: 26, step: 6, sw: 1.3pt) = {
  let sm = smooth(pts, n: 10)
  let m = sm.len()
  for i in range(m) {
    if calc.rem(i, step) == 0 {
      let a = sm.at(i)
      let b = sm.at(calc.rem(i + 1, m))
      let c = sm.at(calc.rem(i - 1, m))
      let tx = b.at(0) - c.at(0)
      let ty = b.at(1) - c.at(1)
      let n = calc.sqrt(tx * tx + ty * ty)
      if n > 0.0001 {
        let nx = ty / n
        let ny = -tx / n
        let l = if type(len) == function { len(i / m) } else { len }
        let j = calc.rem(i * 7, 5) - 2
        draw.line(P(a.at(0), a.at(1)), P(a.at(0) + nx * l + tx / n * j * 2, a.at(1) + ny * l + ty / n * j * 2), stroke: sw + rgb("#2e2e2e"))
      }
    }
  }
}
// 标注引线（线 + 箭头）
#let lead(x1, y1, x2, y2, head: true) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: 2.6pt + rgb("#1e1e1e"))
  if head {
    let ang = calc.atan2(y2 - y1, x2 - x1) / 1rad
    let hl = 17
    draw.line(
      P(x2, y2),
      P(x2 - calc.cos(ang * 1deg) * hl - calc.sin(ang * 1deg) * hl * 0.55, y2 - calc.sin(ang * 1deg) * hl + calc.cos(ang * 1deg) * hl * 0.55),
      P(x2 - calc.cos(ang * 1deg) * hl + calc.sin(ang * 1deg) * hl * 0.55, y2 - calc.sin(ang * 1deg) * hl - calc.cos(ang * 1deg) * hl * 0.55),
      close: true, fill: rgb("#1e1e1e"), stroke: none)
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (18cm, -15.35cm), fill: white, stroke: none)

  // ===================== 左图：虫体内部解剖 =====================
  // 前部（颈部，漏斗状）
  let body = (
    (150, 30), (240, 20), (330, 28), (360, 70), (352, 150), (350, 240), (356, 320), (380, 350), (420, 380),
    (452, 440), (466, 540), (470, 660), (460, 780), (430, 890), (380, 976), (300, 1030), (220, 1040), (150, 1000),
    (100, 940), (66, 850), (48, 740), (40, 620), (50, 500), (90, 400), (150, 350), (166, 300), (166, 180), (164, 100), (156, 56),
  )
  // 体表细胞网格（浅色圆角块）
  blob(body, fill: rgb("#efead4"), stroke: 2.4pt + rgb("#3e3a2e"))
  for row in range(18) {
    for col in range(9) {
      let xx = 74 + col * 44 + (if calc.rem(row, 2) != 0 { 20 } else { 0 })
      let yy = 380 + row * 34
      if calc.sqrt((xx - 250) * (xx - 250) * 0.9 + (yy - 690) * (yy - 690) * 0.45) < 210 {
        draw.rect(P(xx, yy), P(xx + 34, yy + 22), radius: 4pt, fill: rgb("#e4deca"), stroke: 1.2pt + rgb("#c8c2ac"))
      }
    }
  }
  // 前部顶端：口（M）漏斗与两根导管
  blob(((150, 40), (200, 14), (290, 12), (340, 36), (330, 78), (290, 60), (230, 54), (176, 80)), fill: rgb("#e4dcc0"), stroke: 1.8pt + rgb("#3e3a2e"))
  curve(((232, 70), (224, 130), (220, 180)), stroke: 2pt + rgb("#7a7258"))
  curve(((280, 66), (274, 130), (268, 180)), stroke: 2pt + rgb("#7a7258"))
  // 咽（PH）：一对带横纹的球状咽
  for cx in (236, 292) {
    blob(((cx, 212), (cx - 24, 202), (cx - 26, 240), (cx - 20, 276), (cx, 288), (cx + 20, 276), (cx + 26, 240), (cx + 24, 202)), fill: rgb("#d8d0b6"), stroke: 1.8pt + rgb("#3e3a2e"))
    for k in range(7) {
      draw.line(P(cx - 20, 212 + k * 10), P(cx + 20, 208 + k * 10), stroke: 1.2pt + rgb("#5e5a48"))
    }
  }
  // 咽旁小腺点
  for k in range(9) {
    circ(246 + calc.rem(k * 17, 46), 132 + calc.rem(k * 11, 34), 3, fill: rgb("#3e3a2e"))
  }
  // 食管（自咽向下）
  draw.line(P(264, 288), P(262, 360), stroke: 9pt + rgb("#cfc6a8"))
  draw.line(P(264, 288), P(262, 360), stroke: 1.6pt + rgb("#5e5a48"))
  // 肠道（IN）：柱状上皮环 + S 形盘曲
  let gut1 = ((192, 400), (232, 380), (278, 388), (310, 420), (300, 470), (270, 500), (256, 540), (282, 580), (312, 606), (296, 630), (252, 616), (220, 580), (204, 530), (208, 470), (190, 440))
  blob(gut1, fill: rgb("#d8d0b6"), stroke: 1.8pt + rgb("#3e3a2e"))
  // 肠壁柱状细胞（沿管两侧的小矩形）
  for k in range(16) {
    let t = k / 16
    let cx = 258 + 42 * calc.sin(t * 6.6)
    let cy = 400 + t * 210
    draw.rect(P(cx - 30, cy - 4), P(cx - 20, cy + 8), radius: 2pt, fill: rgb("#f2ecd8"), stroke: 1.2pt + rgb("#3e3a2e"))
    draw.rect(P(cx + 12, cy - 4), P(cx + 22, cy + 8), radius: 2pt, fill: rgb("#f2ecd8"), stroke: 1.2pt + rgb("#3e3a2e"))
  }
  // 肠道后段的盘曲细管（S 形）
  curve(((300, 596), (330, 618), (300, 646), (330, 668), (306, 694)), stroke: 8pt + rgb("#e8dcc0"))
  curve(((300, 596), (330, 618), (300, 646), (330, 668), (306, 694)), stroke: 1.6pt + rgb("#3e3a2e"))
  // 中后部：灰色大囊（含卵）
  let sac = ((188, 630), (240, 610), (300, 620), (326, 680), (330, 760), (316, 850), (276, 930), (216, 968), (168, 950), (140, 880), (132, 780), (150, 690))
  blob(sac, fill: rgb("#c8ccd2"), stroke: 1.8pt + rgb("#3e3a2e"))
  // 囊内卵（小椭圆，带点）
  for p in ((206, 660, -20deg), (256, 690, 10deg), (180, 730, -30deg), (230, 760, 0deg), (280, 780, 20deg), (190, 840, -10deg), (240, 880, 10deg), (160, 900, -20deg), (280, 860, 20deg)) {
    ell(p.at(0), p.at(1), 9, 16, fill: rgb("#f2f2ec"), stroke: 1.2pt + rgb("#3e3a2e"), angle: p.at(2))
    circ(p.at(0), p.at(1), 3, fill: rgb("#3e3a2e"))
  }
  // 深色球（黑色带白点，精巢/卵）
  circ(186, 730, 34, fill: rgb("#141414"))
  for k in range(9) {
    circ(186 + calc.cos(k * 0.7) * 18, 730 + calc.sin(k * 0.7) * 18, 4.4, fill: rgb("#f2f2ec"))
  }
  // 两个淡粉球
  circ(290, 770, 30, fill: rgb("#f0d8d0"), stroke: rgb("#5e4e48"), sw: 1.6pt)
  circ(270, 850, 32, fill: rgb("#f0d8d0"), stroke: rgb("#5e4e48"), sw: 1.6pt)
  // 颗粒区（S）
  for k in range(90) {
    circ(320 + calc.rem(k * 37, 110), 720 + calc.rem(k * 53, 80), 2, fill: rgb("#b8b09a"))
  }
  // 细管（受精囊管）纵贯
  draw.line(P(270, 610), P(250, 960), stroke: 8pt + rgb("#b0a890"))
  draw.line(P(270, 610), P(250, 960), stroke: 1.4pt + rgb("#5e5a48"))

  // ===================== 右图：自由游泳幼虫 =====================
  let larva = (
    (760, 70), (840, 40), (930, 40), (1000, 70), (1040, 130), (1052, 220), (1044, 320), (1030, 420), (1050, 480),
    (1100, 540), (1140, 620), (1160, 720), (1150, 820), (1110, 900), (1040, 960), (960, 992), (880, 990), (800, 960),
    (740, 900), (700, 820), (690, 740), (700, 660), (730, 580), (770, 510), (790, 460), (780, 380), (762, 300),
    (750, 220), (748, 140),
  )
  // 纤毛（体表；前后端较长，中段较长）
  cilia(larva, len: t => 24 + 18 * calc.abs(calc.sin(t * 12)) + (if t > 0.55 { 20 } else { 0 }), step: 3, sw: 1.3pt)
  blob(larva, fill: rgb("#efead4"), stroke: 2.4pt + rgb("#3e3a2e"))
  // 口（前端口吸盘）
  ell(890, 152, 38, 24, fill: rgb("#d8c8b0"), stroke: rgb("#3e3a2e"), sw: 1.8pt)
  // 咽（PH）：带横纹的柱状
  let ph = ((856, 250), (888, 238), (920, 248), (930, 280), (930, 344), (916, 366), (892, 370), (864, 352), (854, 306))
  blob(ph, fill: rgb("#e4dcc4"), stroke: 1.6pt + rgb("#3e3a2e"))
  for k in range(12) {
    draw.line(P(860, 258 + k * 9), P(926, 252 + k * 9), stroke: 1.1pt + rgb("#6e6a58"))
  }
  // 口到咽的细管
  blob(((880, 172), (900, 172), (900, 244), (880, 244)), fill: rgb("#e4dcc4"), stroke: 1.4pt + rgb("#3e3a2e"))
  // 侧腺（LG）：两团黑色腺体
  for p in ((792, 312, -20deg, 34, 60), (980, 306, 20deg, 34, 60)) {
    ell(p.at(0), p.at(1), p.at(3), p.at(4), fill: rgb("#1e1e1e"), stroke: rgb("#1e1e1e"), sw: 1pt, angle: p.at(2))
    for k in range(8) {
      let a = k * 0.88
      let xx = p.at(0) + calc.cos(a) * 22
      let yy = p.at(1) + calc.sin(a) * 34
      ell(xx, yy, 7, 11, fill: rgb("#1e1e1e"), angle: (k * 40deg))
    }
  }
  // 肠（IN）：U 形/L 形灰色管，边缘带点
  let gutp = ((872, 368), (906, 368), (910, 300), (930, 300), (930, 380), (920, 450), (890, 470), (856, 452), (844, 412), (860, 384))
  blob(((844, 384), (880, 366), (924, 368), (944, 408), (942, 456), (910, 482), (868, 478), (834, 452), (828, 412)), fill: rgb("#d8d2bc"), stroke: 1.8pt + rgb("#3e3a2e"))
  for k in range(26) {
    let t = k / 26
    let a = 3.5 * t - 0.2
    let xx = 886 + calc.cos(3.2 * t) * 50
    let yy = 424 + calc.sin(3.2 * t) * 42
    circ(xx + calc.rem(k, 3) * 2, yy, 2.6, fill: rgb("#3e3a2e"))
  }
  // 眼点/感觉小体（吸盘上方两枚）
  for p in ((848, 602), (908, 602)) {
    circ(p.at(0), p.at(1), 18, fill: rgb("#f2ecd8"), stroke: rgb("#3e3a2e"), sw: 1.6pt)
    circ(p.at(0), p.at(1), 8, fill: rgb("#5e5a48"))
    circ(p.at(0), p.at(1), 3.4, fill: rgb("#f2ecd8"))
  }
  // 后吸器（DO）：大圆盘，放射纹 + 中央圆孔
  circ(896, 772, 140, fill: rgb("#ece4ca"), stroke: rgb("#3e3a2e"), sw: 2.4pt)
  for k in range(48) {
    let a = (k * 7.5) * 1deg
    draw.line(P(896 + calc.cos(a) * 74, 772 + calc.sin(a) * 74), P(896 + calc.cos(a) * 134, 772 + calc.sin(a) * 134), stroke: 1.2pt + rgb("#8a8268"))
  }
  circ(896, 772, 74, fill: rgb("#f2ecd8"), stroke: rgb("#3e3a2e"), sw: 2pt)
  circ(896, 772, 62, fill: rgb("#ece4ca"), stroke: rgb("#3e3a2e"), sw: 1.6pt)
  // 盘下部的 4 枚深色斑块（附着小体）
  for p in ((760, 890, -24deg), (836, 916, 0deg), (956, 912, 8deg), (1014, 886, 26deg)) {
    ell(p.at(0), p.at(1), 40, 22, fill: rgb("#7a7a72"), stroke: rgb("#2e2e2e"), sw: 1.6pt, angle: p.at(2))
    for k in range(8) {
      circ(p.at(0) + (calc.rem(k * 3, 7) - 3) * 8, p.at(1) + (calc.rem(k * 5, 3) - 1) * 7, 3.6, fill: rgb("#2e2e2e"))
    }
  }
  // 盘两侧的 4 枚斑块（CF 附近的附着小体）
  for p in ((700, 560, -50deg), (758, 600, -34deg), (1040, 556, 46deg), (984, 594, 30deg)) {
    ell(p.at(0), p.at(1), 40, 22, fill: rgb("#7a7a72"), stroke: rgb("#2e2e2e"), sw: 1.6pt, angle: p.at(2))
    for k in range(8) {
      circ(p.at(0) + (calc.rem(k * 3, 7) - 3) * 8, p.at(1) + (calc.rem(k * 5, 3) - 1) * 7, 3.6, fill: rgb("#2e2e2e"))
    }
  }

  // ===================== 标注与引线 =====================
  T(520, 118, [M], size: 18pt, bold: true)
  lead(560, 108, 342, 44)
  lead(680, 108, 914, 138)
  T(550, 246, [PH], size: 18pt, bold: true)
  lead(610, 240, 322, 232)
  lead(610, 252, 852, 286)
  T(580, 410, [IN], size: 18pt, bold: true)
  lead(630, 410, 318, 408)
  lead(638, 416, 834, 430)
  T(490, 736, [S], size: 18pt, bold: true)
  lead(456, 740, 372, 744)
  T(1124, 130, [CI], size: 18pt, bold: true)
  lead(1078, 130, 1012, 118)
  T(1104, 322, [LG], size: 18pt, bold: true)
  lead(1056, 322, 1016, 318)
  T(1136, 560, [CF], size: 18pt, bold: true)
  lead(1088, 560, 1028, 578)
  T(1146, 720, [DO], size: 18pt, bold: true)
  lead(1096, 724, 962, 762)
})
