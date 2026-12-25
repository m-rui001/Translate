// 图 6.1：零间隙电解池（zero-gap cell）与带间隙电解池（gap cell）结构对比
// 左：零间隙池，阳极/阴极多孔电极紧贴隔膜，电解液自底部进入；右：间隙池，电极与隔膜之间留出间隙（gaps, l）。
// 原图 1075 × 865 px
#set page(width: 13cm, height: 13 * 865 / 1075 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1075
#let H = 865
#let CW = 13
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-bg = rgb("#f2f2f2")
#let c-or = rgb("#f4b68c")       // 阳极侧（橙色填充）
#let c-orl = rgb("#cd6017")      // 阳极侧橙色线条
#let c-bl = rgb("#6ea6ce")       // 阴极侧浅蓝填充
#let c-bll = rgb("#1a5d8e")      // 阴极侧深蓝线条

// 实心箭头（stealth）
#let _arrow(a, b, thickness: 2.4pt, scale: 1.6) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

// 双向箭头
#let _darrow(a, b, thickness: 2.2pt, scale: 1.3) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: scale),
           end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

// 圆形气泡（白色填充、彩色描边）
#let bubble(cx, cy, col) = {
  draw.circle(P(cx, cy), radius: 12.5 * u, fill: white, stroke: 1.4pt + col)
}

#context canvas({
  // 白色满幅底板，固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ======================= 左：零间隙电解池 =======================
  // 池体灰色背景
  draw.rect(P(100, 145), P(319, 737), fill: c-bg, stroke: none)
  // 中间隔膜（两条竖线）
  draw.rect(P(199, 145), P(219, 737), fill: rgb("#ededed"), stroke: none)
  draw.line(P(199, 145), P(199, 737), stroke: 1.2pt + c-ink)
  draw.line(P(219, 145), P(219, 737), stroke: 1.2pt + c-ink)
  // 外框
  draw.rect(P(100, 145), P(319, 737), fill: none, stroke: 1.8pt + c-ink)

  // 阳极侧橙色锯齿催化剂（8 齿，紧贴隔膜左侧）
  for y in (159, 234, 308, 385, 459, 534, 609, 683) {
    let poly = ((179, y + 3), (199, y), (199, y + 43), (179, y + 40))
    draw.line(..poly.map(((a, b)) => P(a, b)), close: true, fill: c-or, stroke: none)
  }
  // 阴极侧蓝色锯齿催化剂（8 齿，紧贴隔膜右侧）
  for y in (157, 232, 306, 383, 457, 532, 607, 681) {
    let poly = ((220, y), (240, y + 4), (240, y + 42), (220, y + 46))
    draw.line(..poly.map(((a, b)) => P(a, b)), close: true, fill: c-bl, stroke: none)
  }

  // 阳极侧（左室）橙色气泡
  for (cx, cy) in ((125, 197), (163, 217), (121, 240), (153, 272), (124, 297),
    (159, 336), (121, 353), (141, 389), (122, 432), (150, 474), (121, 523),
    (155, 555), (121, 597), (140, 633), (122, 700)) {
    bubble(cx, cy, c-orl)
  }
  // 阴极侧（右室）蓝色气泡
  for (cx, cy) in ((291, 184), (257, 204), (271, 241), (256, 276), (295, 277),
    (283, 316), (262, 349), (296, 356), (255, 392), (289, 410), (248, 444),
    (293, 449), (266, 479), (295, 506), (264, 533), (255, 569), (291, 585),
    (256, 608), (290, 625), (256, 666), (291, 701)) {
    bubble(cx, cy, c-bll)
  }

  // 顶部两支向上箭头（气体排出）
  _arrow(P(145, 142), P(145, 82), thickness: 2.6pt, scale: 1.7)
  _arrow(P(270, 142), P(270, 82), thickness: 2.6pt, scale: 1.7)
  // 底部两支向上箭头（电解液进入）
  _arrow(P(145, 798), P(145, 648), thickness: 2.6pt, scale: 1.7)
  _arrow(P(270, 798), P(270, 648), thickness: 2.6pt, scale: 1.7)

  // ======================= 右：带间隙电解池 =======================
  // 池体灰色背景
  draw.rect(P(648, 145), P(966, 737), fill: c-bg, stroke: none)
  // 阳极板（橙色）
  draw.rect(P(648, 145), P(678, 737), fill: c-or, stroke: none)
  // 阴极板（蓝色）
  draw.rect(P(934, 145), P(966, 737), fill: c-bl, stroke: none)
  // 隔膜（中间两条竖线）
  draw.line(P(800, 145), P(800, 737), stroke: 1.2pt + c-ink)
  draw.line(P(814, 145), P(814, 737), stroke: 1.2pt + c-ink)
  // 外框及电极边界线
  draw.rect(P(648, 145), P(966, 737), fill: none, stroke: 1.8pt + c-ink)
  draw.line(P(678, 145), P(678, 737), stroke: 1.8pt + c-ink)
  draw.line(P(934, 145), P(934, 737), stroke: 1.8pt + c-ink)

  // 阳极室橙色气泡
  for (cx, cy) in ((707, 202), (762, 222), (703, 244), (747, 272), (706, 302),
    (751, 346), (703, 358), (723, 394), (703, 437), (731, 478), (702, 527),
    (736, 559), (703, 602), (712, 645), (702, 684)) {
    bubble(cx, cy, c-orl)
  }
  // 阴极室蓝色气泡
  for (cx, cy) in ((915, 216), (859, 221), (890, 252), (839, 278), (875, 288),
    (914, 289), (888, 329), (880, 360), (915, 367), (899, 401), (855, 411),
    (903, 444), (848, 479), (885, 490), (914, 518), (883, 544), (854, 578),
    (910, 596), (869, 621), (914, 656), (879, 656), (915, 700)) {
    bubble(cx, cy, c-bll)
  }

  // 底部两个间隙标注双向箭头
  _darrow(P(684, 752), P(798, 752), thickness: 2.4pt, scale: 1.4)
  _darrow(P(818, 752), P(932, 752), thickness: 2.4pt, scale: 1.4)

  // ======================= 文字标注 =======================
  draw.content(P(197, 55), text(size: 20pt)[零间隙电解槽], anchor: "center")
  draw.content(P(808, 58), text(size: 20pt)[间隙电解槽], anchor: "center")
  draw.content(P(265, 828), text(size: 20pt)[电解液入口], anchor: "center")
  draw.content(P(830, 828), text(size: 20pt)[间隙 $l$], anchor: "center")
  // 竖向电极名（逆时针旋转 90°，自下向上阅读）
  draw.content(P(618, 500), text(size: 17pt, rotate(-90deg, reflow: true)[阳极]), anchor: "center")
  draw.content(P(988, 500), text(size: 17pt, rotate(-90deg, reflow: true)[阴极]), anchor: "center")
})
