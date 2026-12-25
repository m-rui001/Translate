// =====================================================================
// 图 ch12_swine_concerns —— 猪的良好营养要点：需要（左）与关注点（右）
// 原图：ch12_swine_concerns.png（916 × 723 px）
// 中央浅灰猪剪影，左右两列条目配绿色对勾 / 红色警示三角
// =====================================================================
#set page(width: 11cm, height: 723 / 916 * 11cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 916
#let P(x, y) = (x * u, -y * u)

// 配色
#let maroon = rgb("#8a1228")
#let maroon-txt = rgb("#8a1228")
#let pig-bg = rgb("#efefef")
#let green = rgb("#6ab04c")
#let red-tri = rgb("#c8203a")
#let white = rgb("#ffffff")

// 绿色对勾：cx,cy 中心
#let check(cx, cy) = {
  draw.line(P(cx - 14, cy), P(cx - 3, cy + 11), P(cx + 16, cy - 12), stroke: (paint: green, thickness: 3.0pt))
}
// 红色警示三角（白感叹号）
#let warn(cx, cy) = {
  draw.line(P(cx - 18, cy + 15), P(cx + 18, cy + 15), P(cx, cy - 16), close: true, fill: red-tri, stroke: none)
  draw.content(P(cx, cy + 4), anchor: "center", text(size: 10.5pt, weight: "bold", fill: white)[!])
}

// 多行文字：lines 元组，x/y 为首行位置
#let lines-at(x, y0, lines, lh: 33, size: 9.6pt) = {
  for (i, s) in lines.enumerate() {
    draw.content(P(x, y0 + i * lh), anchor: "west", text(size: size, weight: "bold", fill: maroon-txt)[#s])
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(916, 723), fill: white, stroke: none)

  // ============ 背景：浅灰猪剪影（面朝左，简化） ============
  // 身体主体
  draw.catmull(
    P(330, 330), P(380, 285), P(480, 265), P(600, 262), P(700, 280), P(790, 315),
    P(832, 380), P(826, 470), P(790, 540), P(720, 572), P(640, 566), P(560, 578),
    P(470, 570), P(390, 580), P(330, 560), P(310, 480), P(312, 390),
    close: true, fill: pig-bg, stroke: none,
  )
  // 头（左侧，长吻）
  draw.catmull(P(318, 350), P(270, 350), P(220, 368), P(175, 388), P(120, 400), P(108, 420), P(126, 446), P(190, 456), P(260, 470), P(320, 478), close: true, fill: pig-bg, stroke: none)
  // 耳朵
  draw.catmull(P(280, 344), P(258, 310), P(300, 326), P(322, 352), close: true, fill: pig-bg, stroke: none)
  // 四肢（四根粗柱）
  draw.catmull(P(382, 560), P(380, 640), P(390, 660), P(440, 660), P(448, 640), P(446, 566), close: true, fill: pig-bg, stroke: none)
  draw.catmull(P(480, 566), P(478, 630), P(490, 650), P(534, 650), P(540, 620), P(536, 566), close: true, fill: pig-bg, stroke: none)
  draw.catmull(P(672, 560), P(674, 634), P(686, 652), P(730, 652), P(738, 630), P(736, 562), close: true, fill: pig-bg, stroke: none)
  draw.catmull(P(770, 546), P(776, 620), P(790, 640), P(832, 636), P(836, 612), P(824, 544), close: true, fill: pig-bg, stroke: none)
  // 尾巴（右侧小卷）
  draw.catmull(P(820, 330), P(850, 320), P(858, 340), P(842, 352), stroke: (paint: pig-bg, thickness: 6.0pt))

  // ============ 标题条 ============
  draw.rect(P(55, 56), P(858, 172), fill: maroon, stroke: none)
  draw.content(P(456, 116), anchor: "center", text(size: 17pt, weight: "bold", fill: white)[猪的良好营养要点])

  // ============ 列标题 + 分隔线 ============
  draw.content(P(255, 208), anchor: "center", text(size: 11pt, weight: "bold", fill: maroon-txt)[需要:])
  draw.content(P(676, 208), anchor: "center", text(size: 11pt, weight: "bold", fill: maroon-txt)[关注点:])
  draw.line(P(96, 238), P(398, 238), stroke: (paint: maroon, thickness: 1.6pt))
  draw.line(P(514, 240), P(824, 240), stroke: (paint: maroon, thickness: 1.6pt))

  // ============ 左列：需要（绿色对勾 + 条目） ============
  check(86, 288)
  lines-at(138, 275, ("维生素 E/硒", "用于抗氧化"))

  check(86, 398)
  lines-at(138, 386, ("铁(Fe)预防", "细菌感染"))

  check(86, 508)
  lines-at(138, 496, ("B 族维生素和", "维生素 A 用于", "抗体合成"))

  check(86, 620)
  lines-at(138, 610, ("锌(Zn)支持", "淋巴细胞"))

  // ============ 右列：关注点（红色警示三角 + 条目） ============
  warn(508, 312)
  lines-at(560, 285, ("营养缺乏",))

  warn(508, 430)
  lines-at(560, 402, ("水质差",))

  warn(508, 536)
  lines-at(560, 512, ("霉菌毒素", "(来自饲料中的霉菌)"))

  warn(508, 648)
  lines-at(560, 622, ("抗菌药物",))
})
