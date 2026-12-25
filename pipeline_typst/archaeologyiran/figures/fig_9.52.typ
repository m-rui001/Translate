// =====================================================================
// 图 9.52 —— 石/骨器小件线描（上）与实物照片（下）五组
// 原图：figures/fig_9.52.jpg（1088×434）
// 说明：上排白底线描，下排黑底照片（浅黄/灰褐色实物），每件附编号与
//   黑白阶梯比例尺：
//   ① TUSB L101 NO.1：弯曲的獠牙/角状器（伴一黑石小块）；
//   ② TUSB L115 NO.15：直弯状尖器（一端深色石）；
//   ③ TUSB L121 NO.48：圆肩瓶/袋形石器（正、侧两视）；
//   ④ TUSB L121 NO.51：长方形小石块（正/底视）与弧形环（两视）；
//   ⑤ TUSB L121 NO.52：扁平圆角牌形石器（正、侧两视）。
//   下排编号写作 Tush L101 / L115 / L121 等。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1088
#let H = 434
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let tl = (paint: rgb("#3a3a3a"), thickness: 0.7pt)
#let tl2 = (paint: rgb("#6e6e6e"), thickness: 0.45pt)

// 阶梯比例尺
#let stepScale(x, y, n: 5, cell: 12, col: rgb("#111111"), onDark: false) = {
  let c = if onDark { rgb("#f4f4f0") } else { col }
  for k in range(n) {
    draw.rect(P(x + k * cell, y + cell), P(x + (k + 1) * cell, y + cell * 2), fill: c, stroke: none)
  }
  for k in range(n - 1) {
    draw.rect(P(x + cell * 0.5 + k * cell, y), P(x + cell * 1.5 + k * cell, y + cell), fill: c, stroke: none)
  }
}
// 三行藏品号
#let label3(x, y, l1, l2, l3, col: rgb("#1a1a1a")) = {
  draw.content(P(x, y), text(size: 7.5pt, fill: col)[#l1], anchor: "west")
  draw.content(P(x, y + 13), text(size: 7.5pt, fill: col)[#l2], anchor: "west")
  draw.content(P(x, y + 26), text(size: 7.5pt, fill: col)[#l3], anchor: "west")
}
// 弯曲尖器（獠牙/角，尖端朝上，根在下）
#let tusk(cx, cy, h, bend, tone: rgb("#e6e2d8"), line: tl, dark-tip: false, hatch: true) = {
  let w = h * 0.18
  let pts = (
    (cx - w * 0.5, cy + h * 0.5), (cx - w * 0.65, cy + h * 0.2), (cx - w * 0.5 + bend * 0.5, cy - h * 0.15),
    (cx - w * 0.2 + bend, cy - h * 0.46), (cx + bend, cy - h * 0.5),
    (cx + w * 0.05 + bend * 0.9, cy - h * 0.32), (cx + w * 0.15 + bend * 0.6, cy - h * 0.05),
    (cx + w * 0.25, cy + h * 0.2), (cx + w * 0.5, cy + h * 0.5),
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: tone, stroke: line)
  if hatch {
    for k in range(4) {
      draw.hobby(P(cx - w * 0.1 + bend * k / 5, cy + h * (0.3 - k * 0.14)),
        P(cx + w * 0.1 + bend * k / 5, cy + h * (0.26 - k * 0.14)), stroke: tl2)
    }
  }
  if dark-tip {
    draw.circle(P(cx + bend + w * 0.3, cy - h * 0.36), radius: w * 0.5 * u, fill: rgb("#2a2a28"), stroke: none)
  }
}
// 袋形/瓶形石器
#let sack(cx, cy, w, h, tone: rgb("#e6e2d8"), line: tl, face: 0) = {
  let pts = (
    (cx - w * 0.22, cy - h * 0.5), (cx + w * 0.22, cy - h * 0.5), (cx + w * 0.34, cy - h * 0.36),
    (cx + w * 0.5, cy - h * 0.06), (cx + w * 0.46, cy + h * 0.3), (cx + w * 0.28, cy + h * 0.48),
    (cx, cy + h * 0.5), (cx - w * 0.28, cy + h * 0.48), (cx - w * 0.46, cy + h * 0.3),
    (cx - w * 0.5, cy - h * 0.06), (cx - w * 0.34, cy - h * 0.36),
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: tone, stroke: line)
  // 口沿短横
  draw.line(P(cx - w * 0.22, cy - h * 0.5), P(cx + w * 0.22, cy - h * 0.5), stroke: (paint: line.paint, thickness: 1pt))
  if face == 1 {
    // 侧面轮廓（无纹、微弯）
    draw.hobby(P(cx - w * 0.1, cy - h * 0.4), P(cx - w * 0.18, cy), P(cx - w * 0.06, cy + h * 0.44), stroke: tl2)
  } else {
    // 正面小孔/凹点
    draw.circle(P(cx - w * 0.08, cy - h * 0.1), radius: 2.2 * u, fill: rgb("#4a4a48"), stroke: none)
    draw.circle(P(cx + w * 0.14, cy + h * 0.16), radius: 1.8 * u, fill: rgb("#4a4a48"), stroke: none)
    draw.hobby(P(cx - w * 0.2, cy - h * 0.3), P(cx - w * 0.1, cy - h * 0.36), P(cx + w * 0.1, cy - h * 0.34), stroke: tl2)
  }
}
// 扁平牌形石器
#let plaque(cx, cy, w, h, tone: rgb("#e6e2d8"), line: tl, side: false) = {
  if side {
    draw.line(P(cx - w * 0.18, cy - h * 0.5), P(cx + w * 0.2, cy - h * 0.46), P(cx + w * 0.26, cy + h * 0.1),
      P(cx + w * 0.16, cy + h * 0.46), P(cx - w * 0.12, cy + h * 0.5), P(cx - w * 0.24, cy + h * 0.14), close: true,
      fill: tone, stroke: line)
    draw.hobby(P(cx, cy - h * 0.4), P(cx + w * 0.06, cy), P(cx - w * 0.02, cy + h * 0.4), stroke: tl2)
  } else {
    draw.line(P(cx - w * 0.34, cy - h * 0.5), P(cx + w * 0.06, cy - h * 0.46), P(cx + w * 0.5, cy - h * 0.24),
      P(cx + w * 0.46, cy + h * 0.1), P(cx + w * 0.2, cy + h * 0.4), P(cx - w * 0.1, cy + h * 0.5),
      P(cx - w * 0.42, cy + h * 0.46), P(cx - w * 0.5, cy + h * 0.1), close: true, fill: tone, stroke: line)
    draw.hobby(P(cx - w * 0.34, cy - h * 0.3), P(cx - w * 0.1, cy - h * 0.42), P(cx + w * 0.16, cy - h * 0.34), stroke: tl2)
    draw.hobby(P(cx - w * 0.36, cy + h * 0.1), P(cx - w * 0.12, cy + h * 0.28), P(cx + w * 0.14, cy + h * 0.36), stroke: tl2)
    draw.hobby(P(cx + w * 0.04, cy - h * 0.2), P(cx + w * 0.16, cy + h * 0.04), P(cx + w * 0.2, cy + h * 0.2), stroke: tl2)
  }
}
// 小弧形环
#let arcRing(cx, cy, r, tone: rgb("#e6e2d8"), line: tl) = {
  let pts = ()
  for k in range(15) {
    let a = (180 + k * 12) * 1deg
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: line.paint, thickness: r * 0.34))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: tone, thickness: r * 0.26))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排：线描五组 =================
  // ① L101 NO.1：弯牙 + 黑石
  tusk(108, 60, 62, 14, dark-tip: false)
  tusk(160, 66, 40, 8, tone: rgb("#555552"), line: tl, hatch: false)
  draw.circle(P(168, 78), radius: 6 * u, fill: rgb("#2a2a28"), stroke: none)
  label3(50, 140, "TUSB", "L101", "NO.1")
  stepScale(118, 132, n: 5, cell: 12)

  // ② L115 NO.15：长弯尖器
  tusk(322, 56, 86, 14, dark-tip: true)
  draw.circle(P(352, 90), radius: 10 * u, fill: rgb("#2e2e2c"), stroke: none)
  label3(270, 140, "TUSB", "L115", "NO.15")
  stepScale(338, 132, n: 5, cell: 12)

  // ③ L121 NO.48：袋形石器（正、侧）
  sack(470, 62, 62, 86, face: 0)
  sack(530, 62, 40, 82, face: 1)
  label3(422, 140, "TUSB", "L121", "NO.48")
  stepScale(488, 132, n: 5, cell: 12)

  // ④ L121 NO.51：长方小石块 + 弧形环
  draw.rect(P(648, 18), P(716, 62), fill: rgb("#e6e2d8"), stroke: tl)
  draw.hobby(P(658, 30), P(680, 26), P(704, 34), stroke: tl2)
  draw.line(P(700, 34), P(704, 54), stroke: (paint: ink, thickness: 2.4pt))
  draw.circle(P(692, 34), radius: 4 * u, fill: rgb("#3a3a38"), stroke: none)
  arcRing(680, 92, 30)
  label3(614, 140, "TUSB", "L121", "NO.51")
  stepScale(680, 132, n: 5, cell: 12)

  // ⑤ L121 NO.52：扁平牌形石器（正、侧）
  plaque(880, 60, 96, 88, side: false)
  plaque(960, 60, 48, 84, side: true)
  label3(824, 140, "TUSB", "L121", "NO.52")
  stepScale(892, 132, n: 5, cell: 12)

  // ================= 下排：黑底照片五组 =================
  draw.rect(P(2, 204), P(1086, 432), fill: rgb("#0c0c0b"), stroke: none)
  let tan = rgb("#c8a870")
  let tand = rgb("#8a6a3a")

  // 照片 1：弯牙（黄褐）+ 黑石
  tusk(120, 286, 100, 30, tone: tan, line: (paint: tand, thickness: 0.8pt), hatch: false)
  draw.circle(P(184, 316), radius: 12 * u, fill: rgb("#22221e"), stroke: none)
  label3(60, 350, "Tush", "L101", "NO.1", col: rgb("#f0f0ea"))
  stepScale(128, 348, n: 5, cell: 12, onDark: true)

  // 照片 2：长弯尖器
  tusk(330, 280, 130, 30, tone: rgb("#c0a464"), line: (paint: tand, thickness: 0.8pt), hatch: false)
  draw.circle(P(366, 326), radius: 13 * u, fill: rgb("#22221e"), stroke: none)
  label3(280, 350, "Tush", "L115", "NO.15", col: rgb("#f0f0ea"))
  stepScale(348, 348, n: 5, cell: 12, onDark: true)

  // 照片 3：袋形石器（两视图）
  sack(478, 284, 78, 108, tone: rgb("#c8a86c"), line: (paint: tand, thickness: 0.8pt), face: 0)
  sack(548, 284, 48, 104, tone: rgb("#d0b078"), line: (paint: tand, thickness: 0.8pt), face: 1)
  label3(430, 350, "Tush", "L121", "NO.48", col: rgb("#f0f0ea"))
  stepScale(502, 348, n: 5, cell: 12, onDark: true)

  // 照片 4：长方小石块 + 弧形环
  draw.rect(P(674, 236), P(756, 292), fill: rgb("#c8a468"), stroke: (paint: tand, thickness: 0.8pt))
  draw.hobby(P(684, 250), P(712, 246), P(742, 256), stroke: (paint: rgb("#e2c894"), thickness: 1.5pt))
  arcRing(700, 332, 34, tone: rgb("#c8a468"), line: (paint: tand, thickness: 0.8pt))
  label3(648, 350, "Tush", "L121", "NO.51", col: rgb("#f0f0ea"))
  stepScale(716, 348, n: 5, cell: 12, onDark: true)

  // 照片 5：扁平牌形石器（两视图）
  plaque(888, 286, 120, 110, tone: rgb("#c8a66a"), line: (paint: tand, thickness: 0.8pt), side: false)
  plaque(982, 286, 62, 104, tone: rgb("#d0b27a"), line: (paint: tand, thickness: 0.8pt), side: true)
  draw.line(P(852, 340), P(860, 356), P(876, 362), stroke: (paint: rgb("#2a2012"), thickness: 3pt))
  label3(838, 350, "Tush", "L121", "NO.52", col: rgb("#f0f0ea"))
  stepScale(912, 348, n: 5, cell: 12, onDark: true)
})
