// =====================================================================
// 图 2.9 —— 天然本底辐射（80%）与人工辐射（20%）的来源构成
// 原图：pipeline_typst/radiobiology/figures/fig_2.9.png（933×456 px）
// 左侧：天然来源饼图（吸入、宇宙辐射、陆地外照射、食入、氡吸入）
// 右侧：人工来源饼图（医学诊断 20%，其他人工来源 0.03%）
// 中间浅蓝扇区以两条连线与右图相连，表示“人工来源”被放大展开。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 933
#set page(width: W * 1cm, height: 456 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 扇区路径：屏幕角度以“正上方为 0°、顺时针为正”计
#let sector(cx, cy, r, a0, a1, fill) = {
  let pts = ((cx, cy),)
  let n = calc.max(2, int((a1 - a0) / 3))
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + r * calc.sin(a), cy - r * calc.cos(a)))
  }
  let path = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..path, fill: fill, stroke: none, close: true)
}

// 颜色常量（取色自原图）
#let c-radon = rgb(85, 43, 115)
#let c-land = rgb(163, 137, 176)
#let c-cosmic = rgb(193, 146, 191)
#let c-ingest = rgb(151, 77, 156)
#let c-light = rgb(179, 224, 245)
#let c-blue = rgb(31, 110, 163)
#let c-orange = rgb(220, 130, 45)

#context canvas({
  draw.rect(P(0, 0), P(933, 456), fill: white, stroke: none)

  // ---------- 顶部两条标题横幅 ----------
  draw.rect(P(104, 8), P(420, 40), fill: rgb(140, 100, 160), stroke: none, radius: 4pt)
  draw.content(P(262, 24), text(size: 10pt, fill: white)[天然源：80%], anchor: "center")
  draw.rect(P(620, 8), P(900, 40), fill: rgb(45, 95, 145), stroke: none, radius: 4pt)
  draw.content(P(760, 24), text(size: 10pt, fill: white)[人工源：20%], anchor: "center")

  // ---------- 左侧天然来源饼图（圆心 264,262，半径 191） ----------
  // 各扇区角度按原图实测（正上为 0°，顺时针）
  sector(264, 262, 191, 166, 274, c-radon)   // 氡吸入 42%
  sector(264, 262, 191, 274, 322, c-land)    // 陆地外照射 16%
  sector(264, 262, 191, 322, 356, c-ingest)  // 食入 10%
  sector(264, 262, 191, 356, 388, c-cosmic)  // 宇宙辐射 13%
  sector(264, 262, 191, 64, 120, c-light)    // 右侧分离的浅蓝扇区（人工来源）

  // 扇区内百分比（白色）
  draw.content(P(213, 305), text(size: 9pt, fill: white)[10%], anchor: "center")
  draw.content(P(291, 338), text(size: 9pt, fill: white)[13%], anchor: "center")
  draw.content(P(139, 425), text(size: 9pt, fill: white)[16%], anchor: "center")
  draw.content(P(262, 450), text(size: 9pt, fill: white)[42%], anchor: "center")

  // 饼图外标签
  draw.content(P(208, 105), text(size: 9pt, fill: c-ingest)[食入], anchor: "center")
  draw.content(P(345, 125), text(size: 9pt, fill: rgb(154, 110, 160))[宇宙辐射], anchor: "center")
  draw.content(P(66, 205), text(size: 9pt, fill: c-land)[陆地外照射], anchor: "center")
  draw.content(P(230, 470), text(size: 9pt, fill: c-radon)[氡吸入], anchor: "center")

  // ---------- 右侧人工来源饼图（圆心 760,275，半径 138） ----------
  draw.circle(P(760, 275), radius: 138 * u, fill: c-blue, stroke: none)
  // 橙色小扇区（约 0.03%，示意为一条细楔形）
  sector(760, 275, 138, 112, 118, c-orange)
  draw.content(P(775, 180), text(size: 9pt, fill: white)[20%], anchor: "center")
  draw.content(P(850, 300), text(size: 8pt, fill: c-orange, weight: "bold")[0.03%], anchor: "center")

  // 右图外标签
  draw.content(P(760, 125), text(size: 9pt, fill: c-blue)[医学诊断], anchor: "center")
  draw.content(P(886, 340), text(size: 9pt, fill: c-orange)[其他人工源], anchor: "center")

  // ---------- 浅蓝扇区到右图的两条连线 ----------
  draw.line(P(530, 158), P(624, 138), stroke: 0.5pt + rgb(120, 120, 120))
  draw.line(P(530, 330), P(624, 405), stroke: 0.5pt + rgb(120, 120, 120))
})
