// 图 6.7：由 Pl-Rh 等位基因遗传行为说明的副突变
// 混合图：a、b 花药照片（栅格保留，标注 Pl-Rh、Pl′）；c pl1 位点副突变示意图（CeTZ 重绘）。
// 说明：c 中全部标注为基因等位符号（Pl-Rh、Pl′），无英文说明文字。
#set page(width: 13cm, height: (13 * 613 / 1401) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1401
#let H = 613
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let red = rgb("#d82020")

// ===== 配色 =====
#let exon-fill = rgb("#cdbf97")
#let exon-edge = rgb("#5f4f28")
#let rna-blue = rgb("#3f6fb5")
#let bracket-col = rgb("#3a3a3a")

// ===== 叶片（闭合多边形，稍加弯曲） =====
#let leaf(bx, by, tx, ty, w, fill, edge) = {
  // 从叶基 (bx,by) 到叶尖 (tx,ty) 的梭形叶片
  let dx = tx - bx
  let dy = ty - by
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len * w
  let ny = dx / len * w
  let pts = (
    P(bx, by),
    P(bx + dx * 0.45 + nx, by + dy * 0.45 + ny),
    P(tx, ty),
    P(bx + dx * 0.45 - nx, by + dy * 0.45 - ny),
  )
  draw.line(..pts, close: true, fill: fill, stroke: 1.1pt + edge)
}

// 幼苗（绿茎绿叶，基部红色/橙色）
#let seedling(cx, cy, base-col: rgb("#d9472a")) = {
  let g = rgb("#7ca94a")
  let ge = rgb("#4f7a2a")
  // 茎：底部红、上接绿
  draw.line(P(cx, cy + 80), P(cx, cy + 42), stroke: 4.5pt + base-col)
  draw.line(P(cx, cy + 42), P(cx, cy - 55), stroke: 4.5pt + g)
  // 叶片（自下而上交替向两侧伸展）
  leaf(cx, cy + 35, cx - 52, cy + 12, 9, g, ge)
  leaf(cx, cy + 28, cx + 50, cy + 8, 9, g, ge)
  leaf(cx, cy + 5, cx - 48, cy - 36, 9, g, ge)
  leaf(cx, cy - 2, cx + 46, cy - 42, 9, g, ge)
  leaf(cx, cy - 22, cx - 30, cy - 68, 8, g, ge)
  leaf(cx, cy - 26, cx + 32, cy - 72, 8, g, ge)
  leaf(cx, cy - 42, cx - 8, cy - 82, 7, g, ge)
}

// 花（花瓣 + 深色花心 + 三枚下垂花药）
#let flower(cx, cy, petal-col, petal-edge, anther-col, anther-edge) = {
  // 上方花瓣
  draw.line(
    P(cx - 26, cy + 18), P(cx - 22, cy - 18), P(cx - 4, cy - 52), P(cx + 12, cy - 46),
    P(cx + 6, cy - 8), P(cx - 6, cy + 20), close: true,
    fill: petal-col, stroke: 1.2pt + petal-edge,
  )
  // 右侧花瓣
  draw.line(
    P(cx - 12, cy + 14), P(cx + 18, cy - 10), P(cx + 68, cy - 22), P(cx + 74, cy - 4),
    P(cx + 34, cy + 14), P(cx + 4, cy + 26), close: true,
    fill: petal-col, stroke: 1.2pt + petal-edge,
  )
  // 花心（深色）
  draw.circle(P(cx - 12, cy + 16), radius: (13 * u, 8 * u), fill: rgb("#3a3a3a"), stroke: none)
  // 三枚花药（圆角长条，自花心下垂）
  let at(x, y, rot) = {
    // 用细长圆角矩形近似花药
    draw.line(P(x - 8, y), P(x + 8, y), stroke: (paint: anther-edge, thickness: 15pt, cap: "round"))
    draw.line(P(x - 8, y), P(x + 8, y), stroke: (paint: anther-col, thickness: 11.5pt, cap: "round"))
    draw.line(P(x - 7, y), P(x + 7, y), stroke: (paint: anther-edge, thickness: 1.2pt))
  }
  // 花丝（细黑线）
  draw.line(P(cx - 12, cy + 22), P(cx - 24, cy + 54), stroke: 2pt + rgb("#3a3a3a"))
  draw.line(P(cx - 8, cy + 24), P(cx - 2, cy + 58), stroke: 2pt + rgb("#3a3a3a"))
  draw.line(P(cx - 4, cy + 22), P(cx + 22, cy + 52), stroke: 2pt + rgb("#3a3a3a"))
  // 花药本体（竖向，用旋转的短线无法旋转；用竖直圆角条近似）
  let anther(x, y) = {
    draw.rect(P(x - 8, y), P(x + 8, y + 46), fill: anther-col, stroke: 1.4pt + anther-edge, radius: 0.055)
    draw.line(P(x, y + 8), P(x, y + 38), stroke: 1.1pt + anther-edge)
  }
  anther(cx - 26, cy + 58)
  anther(cx - 4, cy + 62)
  anther(cx + 20, cy + 56)
}

// 蓝色波浪线（mRNA）：连续（实线）或分段（不稳定）
#let wavy(x0, x1, y, amp: 5, wl: 18, solid: true, lw: 2.6pt) = {
  let seg(xa, xb) = {
    let pts = ()
    let n = int((xb - xa) / 2)
    for i in range(n + 1) {
      let x = xa + (xb - xa) * i / n
      let yy = y - amp * calc.sin((x - xa) / wl * 360deg)
      pts.push(P(x, yy))
    }
    draw.line(..pts, stroke: lw + rna-blue)
  }
  if solid {
    seg(x0, x1)
  } else {
    seg(x0, x0 + 52)
    seg(x0 + 64, x0 + 118)
    seg(x0 + 130, x1)
  }
}

// 一个等位基因的转录本示意（外显子 + 骨架 + 启动子箭头 + mRNA）
#let allele(yc, rna-solid: true) = {
  // 骨架线
  draw.line(P(812, yc), P(1024, yc), stroke: 2.2pt + ink)
  // 三个外显子
  for (x0, x1) in ((832, 851), (873, 890), (910, 999)) {
    draw.rect(P(x0, yc - 11), P(x1, yc + 11), fill: exon-fill, stroke: 1.3pt + exon-edge, radius: 0)
  }
  // 启动子（折线箭头）
  draw.line(P(822, yc - 11), P(822, yc - 32), stroke: 2.2pt + ink)
  draw.line(P(822, yc - 32), P(844, yc - 32), stroke: 2.2pt + ink,
    mark: (end: "stealth", scale: 0.65, fill: ink))
  // 新生 mRNA
  wavy(840, 1002, yc - 28, solid: rna-solid)
}

// 一对等位基因的括号与内容
#let allele-pair(y1, y2, rna1: true, rna2: true) = {
  let top = y1 - 34
  let bot = y2 + 34
  // 左括号
  draw.line(P(830, top), P(830, bot), stroke: 2.2pt + bracket-col)
  draw.line(P(830, top), P(846, top), stroke: 2.2pt + bracket-col)
  draw.line(P(830, bot), P(846, bot), stroke: 2.2pt + bracket-col)
  // 右括号
  draw.line(P(1034, top), P(1034, bot), stroke: 2.2pt + bracket-col)
  draw.line(P(1034, top), P(1018, top), stroke: 2.2pt + bracket-col)
  draw.line(P(1034, bot), P(1018, bot), stroke: 2.2pt + bracket-col)
  allele(y1, rna-solid: rna1)
  allele(y2, rna-solid: rna2)
}

// 基因型文字（斜体衬线，两行叠写）
#let genotype(y1, y2, l1, l2) = {
  for (yy, lab) in ((y1, l1), (y2, l2)) {
    draw.content(P(606, yy), text(font: ("Times New Roman", "Noto Serif SC"), style: "italic", size: 10.5pt, fill: ink, lab), anchor: "center")
  }
}

// 配子分叉箭头与单倍体基因型
#let gametes(cy, l1, l2, tx: 1308) = {
  let c = rgb("#3a3a3a")
  draw.line(P(1218, cy), P(1294, cy - 32), stroke: 2.4pt + c, mark: (end: "stealth", scale: 0.75, fill: c))
  draw.line(P(1218, cy), P(1294, cy + 32), stroke: 2.4pt + c, mark: (end: "stealth", scale: 0.75, fill: c))
  draw.content(P(tx, cy - 32), text(font: ("Times New Roman", "Noto Serif SC"), style: "italic", size: 9.2pt, fill: ink, l1), anchor: "west")
  draw.content(P(tx, cy + 32), text(font: ("Times New Roman", "Noto Serif SC"), style: "italic", size: 9.2pt, fill: ink, l2), anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 面板 c 标识 =====
  draw.content(P(578, 46), text(size: 12pt, fill: ink, weight: "bold", "c"), anchor: "center")

  // ===== 第一行：Pl-Rh / Pl-Rh（强表达，实线 mRNA） =====
  genotype(106, 134, "Pl-Rh", "Pl-Rh")
  seedling(714, 110)
  allele-pair(92.5, 163, rna1: true, rna2: true)
  flower(1100, 112, rgb("#8a6fb5"), rgb("#5d4785"), rgb("#d93226"), rgb("#6a1a12"))
  gametes(120, "Pl-Rh", "Pl-Rh")

  // ===== 第二行：Pl′ / Pl′（弱表达，分段 mRNA） =====
  genotype(281, 309, "Pl′", "Pl′")
  seedling(714, 277)
  allele-pair(271, 341, rna1: false, rna2: false)
  flower(1100, 282, rgb("#7fb24a"), rgb("#4c7a2a"), rgb("#e88a2a"), rgb("#7a4a10"))
  gametes(290, "Pl′", "Pl′")

  // ===== 第三行：Pl-Rh / Pl′（副突变互作 → 均转为 Pl′） =====
  genotype(426, 460, "Pl-Rh", "Pl′")
  seedling(714, 447)
  allele-pair(449.5, 519, rna1: false, rna2: false)
  // 红色弧形箭头：Pl′ 等位基因反式作用于 Pl-Rh
  draw.bezier(P(800, 512), P(764, 504), P(762, 446), P(808, 428),
    stroke: 3.6pt + red, mark: (end: "stealth", scale: 0.8, fill: red))
  flower(1100, 452, rgb("#7fb24a"), rgb("#4c7a2a"), rgb("#e88a2a"), rgb("#7a4a10"))
  gametes(460, "Pl′", "Pl′")
})

// ===== 面板 a、b：花药照片（保留） =====
#place(top + left, dx: 0cm, dy: 0cm, image("fig_6_7_ab.png", width: 560 * u * 1cm))
