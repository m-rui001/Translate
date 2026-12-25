// =====================================================================
// 图 9.5 —— 低 LET 与高 LET 辐射的 DNA 损伤分布：单次电离 vs 复杂成簇
// 损伤，及 DNA 修复与四类损伤类型
// 原图：fig_9.5.png（1241×694 px）
// 纯 CeTZ 手绘：左侧低 LET（光/β 粒子，稀疏电离星）；中间高 LET
// （α 粒子，密集成簇电离）；右侧 DNA repair 图标、复杂损伤大括号
// 及四类 DNA 损伤小图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1241
#let H = 694
#let wcm = 17
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let purple = rgb("#8e3a8e")

// 电离星（橙红小爆发）
#let ionization(cx, cy, r: 12) = {
  draw.circle(P(cx, cy), radius: r * 0.42 * u, fill: rgb("#f2e0c0"), stroke: rgb("#c95a2a"))
  for k in range(12) {
    let a = k * 30deg
    draw.line(P(cx, cy), P(cx + r * calc.cos(a), cy + r * calc.sin(a)), stroke: (paint: rgb("#e86a2a"), thickness: 1.8pt))
  }
}

// DNA 双螺旋（两条带纹深紫带 + 碱基横线）
#let helix(cx, top, h, amp: 32, n: 26, thick: 6pt) = {
  let pts1 = ()
  let pts2 = ()
  for i in range(n + 1) {
    let t = i / n
    let y = top + t * h
    let x = amp * calc.sin(t * 720deg)
    pts1.push(P(cx + x, y))
    pts2.push(P(cx - x, y))
  }
  // 碱基横线
  for i in range(0, n, step: 2) {
    let t = i / n
    let y = top + t * h
    let x = amp * calc.sin(t * 720deg)
    draw.line(P(cx - x, y), P(cx + x, y), stroke: (paint: rgb("#9a8ac0"), thickness: 2pt))
  }
  draw.line(..pts1, stroke: (paint: rgb("#5a2a6a"), thickness: thick))
  draw.line(..pts2, stroke: (paint: rgb("#8a4a8a"), thickness: thick))
}

// 紫色标题条
#let header(x1, x2, text-str) = {
  draw.rect(P(x1, 10), P(x2, 54), fill: purple, stroke: none)
  T((x1 + x2) / 2, 32, text-str, size: 11pt, fill: white, weight: "bold")
}

// 小图例损伤图标
#let lesion(kind, x, y) = {
  if kind == "dsb" {
    // 两条链断裂（红点缺口）
    draw.line(P(x, y), P(x + 70, y + 8), stroke: (paint: rgb("#b84a9a"), thickness: 4pt))
    draw.line(P(x, y + 16), P(x + 70, y + 24), stroke: (paint: rgb("#3a5ab5"), thickness: 4pt))
    draw.rect(P(x + 28, y - 8), P(x + 46, y + 36), fill: white, stroke: none)
    for (dx, dy) in ((34, 2), (40, 12), (36, 24)) {
      draw.circle(P(x + dx, y + dy), radius: 2.6 * u, fill: rgb("#e04a4a"), stroke: none)
    }
  } else if kind == "ssb" {
    draw.line(P(x, y), P(x + 70, y + 8), stroke: (paint: rgb("#b84a9a"), thickness: 4pt))
    draw.line(P(x, y + 16), P(x + 70, y + 24), stroke: (paint: rgb("#3a5ab5"), thickness: 4pt))
    draw.rect(P(x + 30, y - 8), P(x + 40, y + 16), fill: white, stroke: none)
    for (dx, dy) in ((32, 0), (38, 8)) {
      draw.circle(P(x + dx, y + dy), radius: 2.6 * u, fill: rgb("#e04a4a"), stroke: none)
    }
  } else if kind == "ap" {
    // 无嘌呤/无嘧啶位点：阶梯四碱基 + 缺一格
    let cols = (rgb("#3a8a4a"), rgb("#2a5ab5"), rgb("#5a2a8a"), rgb("#c02a2a"))
    for k in range(4) {
      draw.rect(P(x + k * 18, y), P(x + k * 18 + 14, y + 30), fill: cols.at(k), stroke: none)
      T(x + k * 18 + 7, y + 12, ("A", "T", "C", "G").at(k), size: 6pt, fill: white)
      T(x + k * 18 + 7, y + 24, ("A", "T", "C", "G").at(calc.rem(k + 1, 4)), size: 6pt, fill: white)
    }
    // 缺一格的空白
    draw.rect(P(x + 36, y - 2), P(x + 50, y + 32), fill: white, stroke: (paint: rgb("#999999"), thickness: 1pt, dash: (2pt, 2pt)))
  } else if kind == "oxo" {
    let cols = (rgb("#3a8a4a"), rgb("#2a5ab5"), rgb("#c02a2a"), rgb("#c02a2a"))
    for k in range(4) {
      draw.rect(P(x + k * 18, y), P(x + k * 18 + 14, y + 30), fill: cols.at(k), stroke: none)
      T(x + k * 18 + 7, y + 12, ("A", "T", "C", "G").at(k), size: 6pt, fill: white)
      T(x + k * 18 + 7, y + 24, ("A", "T", "C", "G").at(calc.rem(k + 1, 4)), size: 6pt, fill: white)
    }
    draw.circle(P(x + 50, y + 8), radius: 6 * u, fill: rgb("#e8a02a"), stroke: rgb("#c9a02a"))
    T(x + 50, y + 8, [O], size: 5pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 两个标题条 =================
  header(36, 420, [低 LET 辐射 DNA 损伤分布])
  header(440, 824, [高 LET 辐射 DNA 损伤分布])

  // ================= 左：低 LET =================
  helix(238, 66, 580, amp: 34, n: 32, thick: 7pt)
  T(20, 120, [光子或 β 粒子], size: 10.5pt, fill: rgb("#6a2a6a"), anchor: "west")
  // 入射光子（黄色小圆 + 箭头）
  draw.circle(P(180, 186), radius: 10 * u, fill: rgb("#e8e04a"), stroke: rgb("#c9c02a"))
  draw.line(P(190, 202), P(240, 246), stroke: (paint: rgb("#6a2a6a"), thickness: 2pt))
  draw.line(P(240, 246), P(232, 232), stroke: 2pt)
  draw.line(P(240, 246), P(224, 244), stroke: 2pt)
  // 稀疏电离（沿斜线分布）
  let lowpts = ((250, 262), (206, 308), (160, 350), (270, 340), (220, 386), (300, 420), (252, 470), (190, 520), (330, 520), (270, 570), (350, 610), (220, 640))
  for (i, (x, y)) in lowpts.enumerate() {
    if calc.rem(i, 2) == 0 {
      draw.line(P(240 + i * 4, 250 + i * 32), P(x, y), stroke: (paint: rgb("#8a7a9a"), thickness: 1.8pt))
    }
  }
  for (x, y) in lowpts {
    ionization(x, y, r: 12)
  }
  // 左下：图例
  ionization(46, 674, r: 12)
  T(68, 674, [电离事件], size: 11pt, anchor: "west")

  // ================= 中：高 LET =================
  helix(650, 66, 580, amp: 36, n: 32, thick: 7pt)
  T(500, 138, [α 粒子], size: 11.5pt, fill: rgb("#6a2a6a"), anchor: "west")
  // 四个蓝色填充圆（α 粒子）
  draw.circle(P(590, 162), radius: 14 * u, fill: rgb("#3a5ab5"), stroke: rgb("#1a3a8a"))
  draw.circle(P(606, 178), radius: 12 * u, fill: rgb("#8ab8d8"), stroke: rgb("#4a7aa8"))
  draw.circle(P(578, 180), radius: 11 * u, fill: rgb("#8ab8d8"), stroke: rgb("#4a7aa8"))
  draw.circle(P(602, 192), radius: 10 * u, fill: rgb("#3a5ab5"), stroke: rgb("#1a3a8a"))
  draw.line(P(592, 208), P(592, 246), stroke: (paint: rgb("#6a2a6a"), thickness: 2pt))
  draw.line(P(592, 246), P(586, 234), stroke: 2pt)
  draw.line(P(592, 246), P(598, 234), stroke: 2pt)
  T(600, 278, [由多种天然存在的], size: 10.5pt, fill: rgb("#6a2a6a"), anchor: "east")
  T(600, 306, [放射性核素发射], size: 10.5pt, fill: rgb("#6a2a6a"), anchor: "east")
  T(600, 334, [（NORs）], size: 10.5pt, fill: rgb("#6a2a6a"), anchor: "east")
  // 密集成簇电离（大椭圆）
  for (i, (x, y, r)) in ((626, 238, 14), (650, 224, 13), (670, 250, 15), (632, 274, 13), (662, 286, 15), (686, 272, 14), (618, 310, 12), (648, 316, 14), (676, 330, 15), (700, 306, 13), (628, 350, 14), (658, 366, 15), (688, 356, 14), (640, 392, 13), (670, 404, 15), (700, 388, 13), (648, 432, 14), (678, 448, 15), (706, 430, 13), (660, 474, 14), (690, 490, 14), (668, 516, 13)).enumerate() {
    ionization(x, y, r: r)
  }
  // 灰色箭头（指向损伤簇）
  draw.line(P(722, 352), P(766, 388), stroke: (paint: rgb("#666666"), thickness: 10pt))
  draw.line(P(766, 388), P(742, 384), stroke: (paint: rgb("#666666"), thickness: 6pt))
  draw.line(P(766, 388), P(752, 368), stroke: (paint: rgb("#666666"), thickness: 6pt))

  // ================= 右侧：复杂损伤标签 =================
  let br = (P(756, 236), P(788, 236), P(788, 252), P(802, 252), P(802, 400), P(788, 400), P(788, 416), P(756, 416))
  draw.line(..br, stroke: (paint: rgb("#6a2a6a"), thickness: 2.6pt))
  T(810, 286, [复杂 DNA 损伤], size: 10pt, fill: rgb("#4a2a5a"), anchor: "west")
  T(810, 312, [（彼此靠近、], size: 10pt, fill: rgb("#4a2a5a"), anchor: "west")
  T(810, 338, [成簇分布的], size: 10pt, fill: rgb("#4a2a5a"), anchor: "west")
  T(810, 364, [DNA 损伤）], size: 10pt, fill: rgb("#4a2a5a"), anchor: "west")

  // DNA repair 图标
  draw.line(P(1012, 310), P(1134, 310), stroke: (paint: rgb("#333333"), thickness: 3pt))
  draw.line(P(1134, 310), P(1112, 300), stroke: 3pt)
  draw.line(P(1134, 310), P(1112, 320), stroke: 3pt)
  // 双螺旋小图标 + 红叉 + 扳手
  draw.line(P(1122, 292), P(1152, 300), P(1122, 310), P(1152, 320), P(1122, 330), stroke: (paint: rgb("#2a3a8a"), thickness: 3pt))
  draw.line(P(1152, 292), P(1122, 300), P(1152, 310), P(1122, 320), P(1152, 330), stroke: (paint: rgb("#2a3a8a"), thickness: 3pt))
  draw.line(P(1140, 282), P(1154, 340), stroke: (paint: rgb("#c92a2a"), thickness: 4pt))
  draw.line(P(1180, 280), P(1172, 330), stroke: (paint: rgb("#777777"), thickness: 8pt))
  draw.line(P(1172, 330), P(1184, 340), stroke: (paint: rgb("#999999"), thickness: 4pt))
  T(1150, 362, [DNA 修复], size: 11pt)

  // 右下：四类损伤
  let br2 = (P(796, 450), P(828, 450), P(828, 466), P(844, 466), P(844, 676), P(828, 676), P(828, 692), P(796, 692))
  draw.line(..br2, stroke: (paint: rgb("#6a2a6a"), thickness: 2.6pt))
  T(820, 424, [DNA 损伤可来自相同或不同类型], size: 9pt, fill: rgb("#4a2a5a"), anchor: "west")
  let kinds = (
    (470, "DNA 双链断裂", "dsb"),
    (532, "DNA 单链断裂", "ssb"),
    (596, "脱嘌呤/脱嘧啶位点", "ap"),
    (658, "氧化碱基损伤", "oxo"),
  )
  for (yy, lab, kind) in kinds {
    T(974, yy - 14, lab, size: 10pt)
    lesion(kind, 938, yy + 2)
  }
})
