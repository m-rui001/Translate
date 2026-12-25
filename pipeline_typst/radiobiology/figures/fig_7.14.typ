// =====================================================================
// 图 7.14 —— DNA 损伤类型、修复通路与相关遗传综合征对照表
// 原图：fig_7.14.png（1245×524 px）
// 纯 CeTZ 手绘：左侧 LESION / PATHWAY / SYNDROMES 竖排标签；
// 四列分组的损伤示意图（单链断裂/大加合物/碱基错配/双链断裂）、
// 修复通路方框与蓝色综合征列表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1245
#let H = 524
#let wcm = 17
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let purple = rgb("#7a3a7a")
#let blue = rgb("#2a4a8a")

// 竖排蓝色标签
#let vlabel(x, y1, y2, text-str) = {
  draw.rect(P(x, y1), P(x + 38, y2), fill: blue, stroke: none, radius: 2pt)
  draw.content(P(x + 19, (y1 + y2) / 2), text(size: 10pt, fill: white, weight: "bold", rotate(-90deg, reflow: true)[#text-str]), anchor: "center")
}

// 标题框
#let hbox(x1, y1, x2, y2, lines, size: 9pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: purple, thickness: 1.6pt))
  let gap = if lines.len() >= 4 { 18 } else if lines.len() >= 3 { 22 } else { 25 }
  let yy = (y1 + y2) / 2 - (lines.len() - 1) * gap / 2
  for ln in lines {
    T((x1 + x2) / 2, yy, ln, size: size, fill: purple)
    yy += gap
  }
}

// DNA 双链（橙色上链、蓝色下链 + 碱基短棒）
#let dna(x1, x2, y, broken: 0, bulge: false) = {
  // 上下链
  draw.line(P(x1, y), P(x2, y), stroke: (paint: rgb("#e8a86a"), thickness: 4pt))
  draw.line(P(x1, y + 30), P(x2, y + 30), stroke: (paint: rgb("#3a5a9a"), thickness: 4pt))
  // 碱基
  for k in range(0, 30) {
    let xx = x1 + 8 + k * (x2 - x1 - 16) / 30
    draw.line(P(xx, y + 3), P(xx, y + 27), stroke: (paint: rgb("#c9a86a"), thickness: 1.6pt))
  }
  if broken > 0 {
    // 双链断裂缺口：遮盖并画碎屑
    draw.rect(P(broken - 14, y - 10), P(broken + 14, y + 42), fill: white, stroke: none)
    draw.line(P(broken - 6, y + 4), P(broken - 12, y + 38), stroke: (paint: rgb("#e8a86a"), thickness: 4pt))
    draw.line(P(broken + 6, y - 4), P(broken + 12, y + 30), stroke: (paint: rgb("#3a5a9a"), thickness: 4pt))
    for (dx, dy) in ((-8, 14), (0, 22), (8, 8), (-3, 34), (4, 42), (-10, 30), (10, 20)) {
      draw.circle(P(broken + dx, y + dy), radius: 3 * u, fill: rgb("#3a4a6a"), stroke: none)
    }
  }
  if bulge {
    // 大加合物：向上隆起
    draw.circle(P((x1 + x2) / 2 + 14, y + 12), radius: 30 * u, fill: rgb("#f6e0c0"), stroke: (paint: rgb("#e8a86a"), thickness: 2pt))
    for (dx, dy) in ((0, -6), (-10, 4), (8, 8), (2, 16)) {
      draw.circle(P((x1 + x2) / 2 + 14 + dx, y + 12 + dy), radius: 3 * u, fill: rgb("#3a4a6a"), stroke: none)
    }
  }
}

// 蓝色综合征列表
#let synd(x1, y1, x2, y2, lines, bullet: true, size: 8.5pt, lh: 24) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#d6e8f6"), stroke: none)
  let yy = y1 + 17
  for ln in lines {
    if bullet {
      T(x1 + 14, yy, ln, size: size, anchor: "west")
    } else {
      T((x1 + x2) / 2, yy, ln, size: size)
    }
    yy += lh
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左侧竖排标签
  vlabel(6, 8, 158, "损伤")
  vlabel(6, 172, 316, "通路")
  vlabel(6, 330, 520, "综合征")

  // 列坐标
  let c1 = (54, 392)
  let c2 = (402, 742)
  let c3 = (752, 950)
  let c4 = (960, 1238)

  // ================= 第 1 列：单链断裂 =================
  hbox(c1.at(0), 8, c1.at(1), 76, ([单链断裂], [单碱基损伤]))
  dna(66, 380, 104, broken: 236)
  // 单链小缺口表现（小点）
  for (dx, dy) in ((180, 98), (196, 88), (210, 114), (160, 116)) {
    draw.circle(P(dx, dy), radius: 3 * u, fill: rgb("#e8a86a"), stroke: none)
  }
  hbox(c1.at(0), 172, c1.at(1), 246, ([碱基切除修复], [（BER）]))
  synd(c1.at(0), 340, c1.at(1), 518, ([MYH 相关], [息肉病（MAP）]), bullet: false)

  // ================= 第 2 列：大加合物/交联 =================
  hbox(c2.at(0), 8, c2.at(1), 76, ([大加合物损伤], [交联]))
  dna(414, 730, 104, bulge: true)
  hbox(c2.at(0), 172, c2.at(1), 246, ([核苷酸切除修复（NER）],))
  synd(c2.at(0), 340, c2.at(1), 518, (
    "• 着色性干皮病（XP）",
    "• 光敏性毛发硫营养不良",
    "• 科凯恩综合征",
    "• 低丙种球蛋白血症",
    "  Lig I 缺乏",
  ))

  // ================= 第 3 列：碱基错配 =================
  hbox(c3.at(0), 8, c3.at(1), 76, ([碱基错配],))
  dna(770, 930, 104, broken: 0)
  // 错配：一个紫色碱基 + 箭头
  draw.line(P(850, 108), P(850, 122), stroke: (paint: purple, thickness: 5pt))
  draw.line(P(850, 140), P(850, 160), stroke: (paint: black, thickness: 2pt))
  draw.line(P(850, 160), P(844, 150), stroke: 2pt)
  draw.line(P(850, 160), P(856, 150), stroke: 2pt)
  hbox(c3.at(0), 172, c3.at(1), 246, ([错配介导修复], [（MMR）]))
  synd(c3.at(0), 340, c3.at(1), 518, (
    "• 遗传性非息肉病",
    "  性结直肠癌",
    "  （HNPCC）/Lynch",
    "  综合征",
    "• 特科特综合征",
  ), size: 8pt, lh: 23)

  // ================= 第 4 列：双链断裂 =================
  hbox(c4.at(0), 8, c4.at(1), 76, ([双链断裂（DSB）],))
  dna(970, 1228, 104, broken: 1100)
  hbox(c4.at(0), 172, c4.at(1), 246, ([同源重组（HR）、], [非同源末端连接（NHEJ）、], [及其他 DSB 信号], [与修复通路]), size: 6.8pt)
  synd(c4.at(0), 340, c4.at(1), 518, (
    "• 共济失调毛细血管扩张（A-T）",
    "• 奈梅亨断裂综合征（NBS）",
    "• 遗传性乳腺-卵巢癌综合征",
    "  （HBOC）",
    "• 范可尼贫血（FA）",
    "• Ligase IV 综合征（LIG4）",
    "• Werner 综合征",
    "• Rothmund-Thomson 综合征",
    "• Bloom 综合征",
    "• Li-Fraumeni 综合征",
  ), size: 7pt, lh: 17.2)
})
