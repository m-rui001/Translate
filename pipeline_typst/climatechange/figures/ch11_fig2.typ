// =====================================================================
// 图 11-2 —— 全球碳循环通量与拟议的二氧化碳移除（CDR）途径
// 原图：figures/ch11_fig2.png（1122×619）
// 黑色箭头：碳通量；黄色箭头：拟议 CDR 途径。
// 分区：人类活动、陆地生物圈、土壤、岩石圈、大气、海洋、
//       深海洋、水生生物圈。图标为矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1122
#let H = 619
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, ellipse, circle, arr, dot) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.ellipse, kit.circle, kit.arr, kit.dot)
#let u = kit.u

#set page(width: 16.17cm, height: 8.35cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let c-soil = rgb("#2f6b2c")
#let c-rock = rgb("#808080")
#let c-ocean = rgb("#3f8fc0")
#let c-deep = rgb("#2f5a9a")
#let c-yellow = rgb("#f0b020")
#let c-factory = rgb("#4a4a4a")
#let c-tree = rgb("#8a5a2a")
#let c-leaf = rgb("#2fa05a")
#let c-cow = rgb("#8a4a2a")

// 粗箭头辅助
#let thick-down(x, y0, y1, col, t: 3.4pt) = arr((x, y0), (x, y1), col: col, t: t, scale: 0.65)
#let thick-up(x, y0, y1, col, t: 3.4pt) = arr((x, y0), (x, y1), col: col, t: t, scale: 0.65)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 地下与水体分区
  rect(0, 310, 560, 465, fill: c-soil, stroke: none)
  rect(0, 465, 560, 619, fill: c-rock, stroke: none)
  rect(560, 310, 1122, 465, fill: c-ocean, stroke: none)
  rect(560, 465, 1122, 560, fill: c-deep, stroke: none)
  rect(560, 560, 1122, 619, fill: c-rock, stroke: none)

  // 工厂
  pl(((28, 305), (28, 205), (58, 205), (58, 240), (85, 240), (85, 195), (110, 195), (110, 215), (135, 215), (135, 185), (160, 185), (160, 305)), fill: c-factory, stroke: none, close: true)

  // 树
  rect(266, 188, 278, 310, fill: c-tree, stroke: none)
  for i in range(5) {
    let y = 205 + i * 22
    ellipse(255, y, 14, 9, fill: c-leaf, stroke: none)
    ellipse(289, y + 6, 14, 9, fill: c-leaf, stroke: none)
  }
  ellipse(272, 195, 16, 10, fill: c-leaf, stroke: none)

  // 牛（简化侧面轮廓）
  ellipse(385, 292, 24, 14, fill: c-cow, stroke: none)
  circle(409, 280, 10, fill: c-cow, stroke: none)
  rect(372, 300, 378, 315, fill: c-cow, stroke: none)
  rect(390, 300, 396, 315, fill: c-cow, stroke: none)
  ln((411, 273), (418, 265), stroke: st(c-cow, 2.2pt))
  ln((400, 287), (392, 300), stroke: st(c-cow, 2.0pt))

  // 水生植物
  for i in range(4) {
    for j in range(3) {
      ellipse(887 + i * 22 + calc.rem(j, 2) * 8, 365 + j * 22, 12, 7, fill: rgb("#4f8a3f"), stroke: none)
    }
  }

  // 人类活动
  thick-up(75, 540, 125, ink, t: 4.0pt)
  thick-down(145, 170, 295, c-yellow, t: 3.8pt)

  // 陆地生物圈通量
  thick-down(220, 295, 345, ink, t: 3.4pt)
  thick-up(242, 305, 220, ink, t: 3.4pt)
  thick-down(248, 300, 345, c-yellow, t: 3.4pt)
  arr((330, 270), (372, 270), col: ink, t: 3.2pt, scale: 0.6)
  arr((372, 290), (330, 290), col: ink, t: 3.2pt, scale: 0.6)
  thick-up(410, 292, 220, ink, t: 3.4pt)
  thick-down(435, 285, 345, ink, t: 3.4pt)

  // 土壤 -> 岩石圈
  thick-down(272, 448, 492, ink, t: 3.6pt)
  // 岩石圈 CDR
  thick-down(498, 210, 540, c-yellow, t: 4.2pt)

  // 海洋通量
  thick-down(595, 228, 525, c-yellow, t: 4.0pt)
  thick-up(645, 310, 252, ink, t: 3.4pt)
  thick-down(658, 325, 370, ink, t: 3.4pt)

  // 海洋 <-> 水生生物圈
  arr((755, 356), (820, 356), col: ink, t: 3.2pt, scale: 0.6)
  arr((820, 378), (755, 378), col: ink, t: 3.2pt, scale: 0.6)
  thick-down(920, 270, 360, c-yellow, t: 3.8pt)

  // 海洋 -> 深海
  thick-down(795, 430, 478, ink, t: 3.2pt)
  thick-up(815, 470, 420, ink, t: 3.2pt)
  // 深海 -> 岩石圈
  thick-down(808, 552, 592, ink, t: 3.2pt)

  // 文字标注
  txt(152, 110, [人类], size: 14pt)
  txt(152, 138, [活动], size: 14pt)
  txt(390, 168, [陆地], size: 14pt)
  txt(390, 196, [生物圈], size: 14pt)
  txt(645, 132, [大气], size: 14pt)
  txt(300, 385, [土壤], size: 11pt)
  txt(355, 578, [岩石圈], size: 14pt)
  txt(680, 395, [海洋], size: 13.5pt)
  txt(945, 505, [深海], size: 13.5pt)
  txt(1038, 362, [水生], size: 13.5pt)
  txt(1038, 390, [生物圈], size: 13.5pt)

  // 图例
  rect(765, 0, 1115, 78, fill: white, stroke: st(ink, 1.2pt))
  arr((778, 24), (802, 24), col: ink, t: 3.2pt, scale: 0.6)
  txt(812, 24, [碳通量], size: 14pt, anchor: "west")
  arr((778, 56), (802, 56), col: c-yellow, t: 3.2pt, scale: 0.6)
  txt(812, 56, [提议的 CDR 方法], size: 13pt, fill: c-yellow, anchor: "west")
})
