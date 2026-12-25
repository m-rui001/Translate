// =====================================================================
// 图 9.37 —— 南亚/伊朗东南部遗址陶器与石器组合对照表
// 原图：figures/fig_9.37.jpg（787×655）
// 8 行遗址（Spidej grave 125、Bampur 14、Damin、Kurab、Katukan、
// Tepe Yahya、Shahr-i Sokhta、Baluchistan / Makran）与 7 列器物：
// 各单元格按原图重绘代表性陶器/石器线图（黑色为彩绘纹饰）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 787
#let H = 655
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 1.1pt)

// 通用小罐/碗
#let pot(x, y, w, h, kind: "罐", deco: "none") = {
  // y 为中心
  let hw = w / 2; let hh = h / 2
  if kind == "罐" {
    draw.line(P(x - hw * 0.4, y - hh), P(x - hw * 0.55, y - hh * 0.5), P(x - hw, y), P(x - hw * 0.8, y + hh * 0.7), P(x - hw * 0.4, y + hh), P(x + hw * 0.4, y + hh), P(x + hw * 0.8, y + hh * 0.7), P(x + hw, y), P(x + hw * 0.55, y - hh * 0.5), P(x + hw * 0.4, y - hh), close: true, stroke: lw, fill: white)
    draw.line(P(x - hw * 0.4, y - hh), P(x + hw * 0.4, y - hh), stroke: lw)
  } else if kind == "碗" {
    draw.line(P(x - hw, y - hh * 0.4), P(x - hw * 0.8, y + hh * 0.3), P(x - hw * 0.35, y + hh), P(x + hw * 0.35, y + hh), P(x + hw * 0.8, y + hh * 0.3), P(x + hw, y - hh * 0.4), close: true, stroke: lw, fill: white)
    draw.line(P(x - hw, y - hh * 0.4), P(x + hw, y - hh * 0.4), stroke: lw)
  } else if kind == "杯" {
    draw.line(P(x - hw * 0.7, y - hh), P(x - hw, y + hh * 0.2), P(x - hw * 0.6, y + hh), P(x + hw * 0.6, y + hh), P(x + hw, y + hh * 0.2), P(x + hw * 0.7, y - hh), close: true, stroke: lw, fill: white)
  } else if kind == "长" {
    // 石斧/石锛
    draw.line(P(x - hw, y - hh * 0.4), P(x + hw * 0.2, y - hh * 0.7), P(x + hw, y - hh * 0.2), P(x + hw * 0.8, y + hh * 0.2), P(x - hw * 0.8, y + hh * 0.5), close: true, stroke: lw, fill: rgb("#d8d8d8"))
  } else {
    // 石杵
    draw.line(P(x - hw * 0.7, y), P(x - hw * 0.3, y - hh * 0.5), P(x + hw * 0.3, y - hh * 0.5), P(x + hw * 0.8, y), P(x + hw * 0.3, y + hh * 0.5), P(x - hw * 0.3, y + hh * 0.5), close: true, stroke: lw, fill: rgb("#d8d8d8"))
  }
  if deco == "black" {
    draw.line(P(x - hw * 0.9, y - hh * 0.2), P(x + hw * 0.9, y - hh * 0.2), P(x + hw * 0.7, y + hh * 0.3), P(x - hw * 0.7, y + hh * 0.3), close: true, fill: ink, stroke: none)
  } else if deco == "带" {
    draw.line(P(x - hw * 0.8, y - hh * 0.3), P(x + hw * 0.8, y - hh * 0.3), stroke: (paint: ink, thickness: 2.0pt))
    for i in range(4) { draw.line(P(x - hw * 0.6 + i * hw * 0.3, y - hh * 0.1), P(x - hw * 0.5 + i * hw * 0.3, y + hh * 0.2), stroke: thin) }
  } else if deco == "锯齿" {
    for i in range(4) { draw.line(P(x - hw * 0.7 + i * hw * 0.35, y - hh * 0.1), P(x - hw * 0.55 + i * hw * 0.35, y + hh * 0.2), P(x - hw * 0.4 + i * hw * 0.35, y - hh * 0.1), stroke: thin) }
  } else if deco == "check" {
    for i in range(3) { for j in range(2) { draw.rect(P(x - hw * 0.6 + i * hw * 0.4, y - hh * 0.2 + j * hh * 0.35), P(x - hw * 0.4 + i * hw * 0.4, y + j * hh * 0.35), fill: ink, stroke: none) } }
  }
}
#let site(x, y, s1, s2: "") = {
  draw.content(P(x, y), text(size: 7.0pt)[#s1], anchor: "west")
  if s2 != "" { draw.content(P(x, y + 12), text(size: 7.0pt)[#s2], anchor: "west") }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 表格网格
  let colx = (86, 188, 315, 464, 596, 690, 787)
  for x in colx { draw.line(P(x, 4), P(x, 650), stroke: (paint: ink, thickness: 0.8pt)) }
  let rowy = (4, 86, 190, 286, 340, 378, 440, 560, 650)
  for y in rowy { draw.line(P(4, y), P(784, y), stroke: (paint: ink, thickness: 0.8pt)) }
  draw.line(P(4, 4), P(4, 650), stroke: (paint: ink, thickness: 0.8pt))

  // 行标签
  site(8, 38, "Spidej", s2: "墓 125")
  site(8, 134, "班普尔 14")
  site(8, 236, "Damin")
  site(8, 310, "Kurab")
  site(8, 356, "Katukan")
  site(8, 402, "泰佩·叶海亚")
  site(8, 496, "沙赫里·索赫塔")
  site(8, 594, "Baluchistan", s2: "/ Makran")

  // ================= 第 1 行 Spidej grave 125 =================
  pot(130, 44, 56, 54, kind: "杯"); pot(160, 50, 38, 40, kind: "罐", deco: "check")
  pot(236, 46, 56, 42, kind: "碗", deco: "black")
  pot(380, 46, 58, 42, kind: "碗", deco: "check")
  pot(530, 46, 58, 44, kind: "碗", deco: "black")
  pot(630, 48, 44, 48, kind: "罐", deco: "check")
  pot(740, 42, 50, 40, kind: "罐", deco: "black")
  pot(736, 70, 52, 20, kind: "长", deco: "none")

  // ================= 第 2 行 Bampur 14 =================
  pot(116, 140, 44, 36, kind: "碗", deco: "black"); pot(160, 138, 50, 38, kind: "碗", deco: "black")
  pot(236, 130, 44, 34, kind: "碗", deco: "check"); pot(280, 132, 44, 34, kind: "碗", deco: "check")
  pot(366, 130, 44, 34, kind: "碗", deco: "check"); pot(406, 132, 44, 34, kind: "碗", deco: "check")
  pot(510, 130, 44, 34, kind: "碗", deco: "check"); pot(550, 132, 44, 34, kind: "碗", deco: "check")
  pot(620, 134, 44, 38, kind: "罐", deco: "check"); pot(668, 140, 38, 38, kind: "罐", deco: "check")
  pot(730, 128, 46, 36, kind: "罐", deco: "black"); pot(760, 156, 40, 34, kind: "罐", deco: "black")
  // 下排小碗
  pot(120, 170, 44, 28, kind: "碗", deco: "black"); pot(164, 170, 44, 28, kind: "碗", deco: "black")
  pot(236, 168, 44, 28, kind: "碗", deco: "check"); pot(280, 168, 44, 28, kind: "碗", deco: "check")
  pot(366, 168, 44, 28, kind: "碗", deco: "check"); pot(406, 168, 44, 28, kind: "碗", deco: "check")
  pot(500, 166, 44, 28, kind: "碗", deco: "black"); pot(540, 172, 40, 26, kind: "碗", deco: "black")
  // 右列石杵/长条
  for i in range(4) { draw.line(P(715, 120 + i * 18), P(780, 124 + i * 18), stroke: lw); draw.line(P(760, 116 + i * 18), P(784, 120 + i * 18), P(760, 128 + i * 18), stroke: lw) }

  // ================= 第 3 行 Damin =================
  pot(236, 240, 58, 66, kind: "罐", deco: "black")
  pot(624, 238, 36, 44, kind: "罐"); pot(664, 238, 36, 44, kind: "罐")
  pot(624, 286, 36, 30, kind: "碗"); pot(664, 286, 36, 30, kind: "碗")
  // 右列石器
  for i in range(3) { draw.line(P(716 + i * 8, 240), P(780, 236 + i * 6), stroke: lw); draw.line(P(760, 232 + i * 6), P(782, 238 + i * 6), stroke: lw) }

  // ================= 第 4 行 Kurab =================
  pot(130, 312, 44, 40, kind: "罐", deco: "check"); pot(168, 312, 44, 40, kind: "罐", deco: "check")
  pot(360, 312, 60, 38, kind: "碗", deco: "check")

  // ================= 第 5 行 Katukan =================
  pot(530, 358, 56, 36, kind: "碗", deco: "black")

  // ================= 第 6 行 Tepe Yahya =================
  pot(120, 406, 50, 46, kind: "罐", deco: "check"); pot(166, 406, 46, 42, kind: "罐", deco: "check")
  pot(370, 400, 44, 30, kind: "碗", deco: "check"); pot(410, 402, 40, 30, kind: "碗", deco: "black")

  // ================= 第 7 行 Shahr-i Sokhta =================
  // 大碗
  draw.line(P(360, 482), P(380, 458), P(412, 448), P(446, 450), P(456, 470), P(450, 530), P(366, 530), close: true, stroke: lw, fill: white)
  draw.line(P(370, 470), P(452, 470), stroke: lw); draw.line(P(366, 490), P(306, 490), stroke: lw); draw.line(P(306, 490), P(310, 488), stroke: thin)
  // 右列一列小罐
  for (i, y) in range(0, 5).enumerate() {
    pot(620, 470 + i * 20, 34, 18, kind: "杯", deco: if calc.even(i) { "black" } else { "none" })
    pot(664, 470 + i * 20, 34, 18, kind: "杯", deco: if calc.even(i) { "none" } else { "black" })
  }

  // ================= 第 8 行 Baluchistan / Makran =================
  pot(128, 590, 62, 54, kind: "罐", deco: "check"); pot(128, 628, 62, 40, kind: "罐", deco: "check")
})