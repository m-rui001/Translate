// =====================================================================
// 图 5.11 —— 细菌中转录因子的演化（示意）
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.11.png（1571×730）
// 多个虚线圆圈表示细菌群体（每圈内含调控网络树：橙色=全局调控因子，
// 绿色=其他 TF，黄色=靶基因，灰绿=异源 TF，蓝星=突变）。
// 环境 X/Y 导致群体间与群体内的宏观/微观演化转变。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1571
#set page(width: W * 1cm, height: 730 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let cOrange = rgb("#e6550d")
#let cGreen = rgb("#74c476")
#let cYellow = rgb("#c9b458")
#let cXeno = rgb("#8c9c6a")
#let cStar = rgb("#1f3fff")

// 蓝色五角星
#let star(x, y, rad) = {
  let pts = ()
  for k in range(10) {
    let a = (k * 36 + 90) * 1deg
    let rr = if calc.rem(k, 2) == 0 { rad } else { rad * 0.42 }
    pts.push((x + rr * calc.cos(a), y - rr * calc.sin(a)))
  }
  draw.line(P(..pts.at(0)), P(..pts.at(1)), P(..pts.at(2)), P(..pts.at(3)), P(..pts.at(4)),
    P(..pts.at(5)), P(..pts.at(6)), P(..pts.at(7)), P(..pts.at(8)), P(..pts.at(9)),
    close: true, fill: cStar, stroke: none)
}

// 画一个群体：虚线圆 + 内部 4 节点小树
#let population(cx, cy, r: 80, mut: 0, xeno: false) = {
  // 虚线圆（用多段短线）
  for k in range(48) {
    let a1 = k * 7.5deg
    let a2 = (k * 7.5 + 4.0) * 1deg
    draw.line(
      P(cx + r * calc.cos(a1), cy - r * calc.sin(a1)),
      P(cx + r * calc.cos(a2), cy - r * calc.sin(a2)),
      stroke: 0.8pt + rgb("#333333"),
    )
  }
  // 内部树：左根（全局调控因子，橙）→ 右上下两枝
  let lx = cx - r * 0.45
  let rx = cx + r * 0.15
  draw.line(P(lx, cy), P(rx, cy), stroke: 1.1pt)
  draw.line(P(rx, cy), P(rx + r * 0.35, cy - r * 0.35), stroke: 1pt)
  draw.line(P(rx, cy), P(rx + r * 0.35, cy + r * 0.35), stroke: 1pt)
  // 节点方块
  draw.rect(P(lx - 8, cy - 12), P(lx + 2, cy + 12), fill: cOrange, stroke: 0.4pt)
  let mid1y = cy - r * 0.35
  let mid2y = cy + r * 0.35
  draw.rect(P(rx + r * 0.15, mid1y - 10), P(rx + r * 0.15 + 8, mid1y + 10), fill: cGreen, stroke: 0.4pt)
  draw.rect(P(rx + r * 0.35 - 3, mid1y - 12), P(rx + r * 0.35 + 5, mid1y + 12), fill: cYellow, stroke: 0.4pt)
  if xeno {
    draw.rect(P(rx + r * 0.08, cy - 12), P(rx + r * 0.08 + 8, cy + 12), fill: cXeno, stroke: 0.4pt)
  }
  draw.rect(P(rx + r * 0.15, mid2y - 10), P(rx + r * 0.15 + 8, mid2y + 10), fill: cGreen, stroke: 0.4pt)
  draw.rect(P(rx + r * 0.35 - 3, mid2y - 12), P(rx + r * 0.35 + 5, mid2y + 12), fill: cYellow, stroke: 0.4pt)
  // 蓝星（突变）
  for k in range(mut) {
    let sx = cx - r * 0.7 + k * 22
    let sy = cy - r * 0.55 + calc.rem(k * 17, 30) - 10
    star(sx, sy, 6)
  }
}

// 小柱状图
#let bars(x, y, vals, cols, w: 12) = {
  for i in range(vals.len()) {
    draw.rect(P(x + i * (w + 2), y - vals.at(i) * 34), P(x + i * (w + 2) + w, y), fill: cols.at(i), stroke: 0.5pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1571, 730), fill: white, stroke: none)

  // 左组：Environment X（祖先状态，保守）
  for (i, cy) in ((0, 180), (1, 440)) {
    for k in range(4) {
      population(120 + k * 128, cy, r: 62, mut: 0)
    }
  }
  // 左下多样性
  bars(260, 704, (34, 20, 44), (cOrange, cGreen, cYellow))
  draw.content(P(305, 718), text(size: 11pt, weight: "bold")[多样性], anchor: "center")

  // 上中组（Environment Y 方向）
  for k in range(4) {
    population(520 + k * 128, 84, r: 62, mut: 0)
  }
  // 左中：保守柱
  bars(20, 452, (44, 22, 30), (cOrange, cGreen, cYellow))
  draw.content(P(62, 472), text(size: 11pt, weight: "bold")[保守性], anchor: "center")

  // 右侧群体（Environment X，累积突变与差异）
  let muts = (1, 2, 1, 2, 2, 3, 2, 2, 1, 3, 2, 1, 2, 2, 3, 2)
  for i in range(16) {
    let col = calc.rem(i, 4)
    let row = int(i / 4)
    population(760 + col * 128 + row * 20, 64 + row * 126, r: 62, mut: muts.at(i), xeno: i == 6)
  }
  // 右侧柱状图 Mutations
  bars(1410, 250, (46, 20, 10), (cOrange, cGreen, cYellow))
  draw.content(P(1450, 270), text(size: 11pt, weight: "bold")[突变], anchor: "center")
  bars(1410, 530, (14, 24, 18), (cOrange, cGreen, cYellow))
  draw.content(P(1450, 550), text(size: 11pt, weight: "bold")[突变], anchor: "center")
  // 右上 Variants
  for k in range(3) {
    draw.rect(P(1430 + k * 32, 40), P(1452 + k * 32, 76), fill: cOrange, stroke: 0.4pt)
    draw.circle(P(1441 + k * 32, 56), radius: 3pt, fill: cStar, stroke: none)
  }
  draw.content(P(1500, 30), text(size: 10pt, weight: "bold")[变异], anchor: "center")

  // 文字标注
  draw.content(P(290, 128), text(size: 12pt, weight: "bold")[环境 Y], anchor: "center")
  draw.content(P(1180, 128), text(size: 12pt, weight: "bold")[环境 X], anchor: "center")
  draw.content(P(300, 630), text(size: 12pt, weight: "bold")[环境 X], anchor: "center")
  draw.content(P(880, 22), text(size: 12pt, weight: "bold")[TRN], anchor: "center")
  draw.content(P(1170, 26), text(size: 11pt, weight: "bold")[细菌群体], anchor: "center")

  // 宏观/微观演化箭头（弧线）
  // 左向上弧（Env Y）
  let arc-arrow(pts, dash: false) = {
    for i in range(pts.len() - 1) {
      if dash {
        draw.line(P(..pts.at(i)), P(..pts.at(i + 1)), stroke: (paint: black, thickness: 1pt, dash: (4pt, 3pt)))
      } else {
        draw.line(P(..pts.at(i)), P(..pts.at(i + 1)), stroke: 1pt)
      }
    }
  }
  // 用若干离散点组成弧线
  let arc(xc, yc, r, a0, a1, arrow: true) = {
    let n = int(calc.abs(a1 - a0))
    let prev = none
    for i in range(0, n + 1) {
      let a = (a0 + (a1 - a0) * i / n) * 1deg
      let p = (xc + r * calc.cos(a), yc - r * calc.sin(a))
      if prev != none { draw.line(P(..prev), P(..p), stroke: 1pt) }
      prev = p
    }
    // 箭头
    let aend = a1 * 1deg
    let tip = (xc + r * calc.cos(aend), yc - r * calc.sin(aend))
    let dir = if a1 > a0 { -1 } else { 1 }
    let tang = dir * 1deg
    let p1 = (tip.at(0) + 12 * calc.cos(aend + 90deg * dir), tip.at(1) - 12 * calc.sin(aend + 90deg * dir))
    let p2 = (tip.at(0) + 12 * calc.cos(aend - 90deg * dir), tip.at(1) - 12 * calc.sin(aend - 90deg * dir))
    draw.line(P(..p1), P(..tip), P(..p2), stroke: 1pt)
  }
  // 顶部左向宏观演化弧（Environment Y）
  let prev = none
  for i in range(0, 100) {
    let t = i / 99
    let p = (520 + (300 - 520) * t, 60 + 42 * calc.sin(t * 180deg) + 14 * t)
    if prev != none { draw.line(P(..prev), P(..p), stroke: 1.1pt) }
    prev = p
  }
  draw.line(P(310, 92), P(312, 100), P(318, 90), stroke: 1.5pt)
  // 底部弧形宏观演化
  prev = none
  for i in range(0, 60) {
    let t = i / 59
    let p = (520 + 260 * t, 690 - 32 * calc.sin(t * 180deg))
    if prev != none { draw.line(P(..prev), P(..p), stroke: 1.1pt) }
    prev = p
  }
  // 微观演化双向斜箭头（左右两簇之间）
  draw.line(P(560, 330), P(500, 360), stroke: 1pt)
  draw.line(P(500, 360), P(514, 356), stroke: 1pt)
  // 群体间的弧线箭头（右侧簇内部）
  for (x0, y0, x1, y1) in ((1140, 260, 1230, 250), (1220, 400, 1140, 420), (1260, 610, 1120, 640)) {
    draw.line(P(x0, y0), P((x0 + x1) / 2, calc.min(y0, y1) - 18), P(x1, y1), stroke: 1pt)
  }

  // 图例（右下）
  let ly = 612
  for (col, lab) in ((cOrange, "全局调控因子"), (cGreen, "其他 TF"), (cYellow, "靶基因"), (cXeno, "异源同源 TF")) {
    draw.rect(P(1420, ly - 9), P(1436, ly + 7), fill: col, stroke: 0.4pt)
    draw.content(P(1444, ly), text(size: 9.5pt)[#lab], anchor: "west")
    ly += 24
  }
  // 线型图例
  draw.line(P(1424, ly - 2), P(1448, ly - 8), stroke: (paint: black, thickness: 0.9pt, dash: (3pt, 2pt)))
  draw.line(P(1448, ly - 8), P(1442, ly - 4), stroke: 0.9pt)
  draw.content(P(1456, ly - 4), text(size: 9.5pt)[宏观演化], anchor: "west")
  draw.line(P(1424, ly + 12), P(1446, ly + 26), stroke: 0.9pt)
  draw.line(P(1446, ly + 26), P(1440, ly + 23), stroke: 0.9pt)
  draw.content(P(1456, ly + 22), text(size: 9.5pt)[微观演化], anchor: "west")
})
