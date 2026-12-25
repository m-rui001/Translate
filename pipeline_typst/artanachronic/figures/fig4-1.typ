// =====================================================================
// 图 4-1 —— 瓦利德·拉德《失踪的黎巴嫩战争》笔记本第 72 卷，第 132 页
// 原图：figures/fig4-1.png（439×591 px）
// 画面：白色扫描页中央贴一张泛黄横线便笺；便笺上有手写英文、阿拉伯文
// 记录、赛马照片与圈注；四周为印刷体说明（获胜历史学家描述、下注表、
// 赛程与成绩等）。照片与手写阿拉伯文为示意近似，印刷文字逐条还原。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 439
#let H = 591
#let u = 12.0 / W
#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let INK = rgb("#2b2b2b")
#let PAPER = rgb("#f5f0c8")
#let BLUE = rgb("#2a4f8a")
#let RED = rgb("#a63a2e")

#let pt(x, y, body, size: 6pt, fill: INK, anchor: "west", style: "normal", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(size: size, fill: fill, style: style, weight: weight, body))
}
#let hw(x, y, body, size: 7.2pt, fill: INK, anchor: "west", ang: 0deg) = {
  let c = text(font: "Segoe Print", size: size, fill: fill, body)
  if ang != 0deg { c = rotate(ang, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}
#let ar(x, y, body, size: 6.2pt, fill: INK) = {
  draw.content(P(x, y), anchor: "east", text(font: "Arial", size: size, fill: fill, body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 泛黄横线便笺（x 116–328，y 116–436） ----------
  draw.rect(P(116, 116), P(329, 436), fill: PAPER, stroke: 0.4pt + rgb("#d2c894"), radius: 1pt)
  // 横线
  for i in range(0, 35) {
    draw.line(P(120, 134 + i * 8.7), P(325, 134 + i * 8.7), stroke: 0.22pt + rgb("#bdb581"))
  }
  // 顶部装订孔
  for xx in (138, 177, 216, 255, 294) {
    draw.circle(P(xx, 123), radius: 2.4 * u, fill: rgb("#e7dfb6"), stroke: 0.3pt + rgb("#bdb37e"))
  }
  // 底部撕边
  let tear = ()
  for i in range(0, 22) {
    tear.push((116 + i * 9.9, 436 + (if calc.even(i) { 2.2 } else { -1.4 })))
  }
  draw.line(..tear.map(((x, y)) => P(x, y)), stroke: 0.5pt + rgb("#cbc08c"))

  // ---------- 便笺手写英文 ----------
  hw(121, 142, "he is not merely miserable, but so brilliant at it.", size: 6.8pt)
  hw(121, 152, "There seems no event, no matter how trivial,", size: 6.8pt)
  hw(121, 162, "that does not arouse him to a frenzy of", size: 6.8pt)
  hw(121, 172, "self-mortification —", size: 6.8pt)

  // ---------- 便笺阿拉伯文记录（示意） ----------
  let ar-lines = (
    "السباق الثاني — التاريخ",
    "أسماء المؤرخين والرهانات",
    "الأول: ك س ٧١٦",
    "الثاني: م م ٨٣٠",
    "الثالث: ف ف ٧٢٩",
    "الرابع: ب هـ ٢٢٢",
    "الخامس: هـ ج ٣١١",
    "السادس: ر و ٠٠١",
    "السابع: أ ب ٩٢١",
    "الثامن: س ك ١١٢",
  )
  for (i, line) in ar-lines.enumerate() {
    ar(322, 192 + i * 8.2, line, size: 5.8pt)
  }

  // ---------- 贴上的赛马照片（灰阶示意，下方带胶带） ----------
  draw.rect(P(178, 330), P(300, 394), fill: rgb("#d9d4bf"), stroke: 0.4pt + rgb("#a9a289"))
  draw.rect(P(180, 332), P(298, 360), fill: rgb("#c8c4b2"), stroke: none)
  draw.rect(P(180, 360), P(298, 392), fill: rgb("#87826f"), stroke: none)
  // 远处栏杆
  for i in range(0, 6) {
    draw.line(P(184 + i * 22, 334), P(184 + i * 22, 391), stroke: 0.3pt + rgb("#6c6758"))
  }
  draw.line(P(181, 356), P(297, 356), stroke: 0.5pt + rgb("#6c6758"))
  // 马与骑手剪影
  draw.line(P(198, 382), P(254, 367), P(280, 374), P(286, 390), P(274, 391), P(266, 380), P(230, 385), P(220, 392), P(206, 392), close: true, fill: rgb("#46402f"), stroke: none)
  draw.line(P(202, 380), P(191, 370), P(185, 375), P(196, 386), close: true, fill: rgb("#46402f"), stroke: none)
  draw.circle(P(234, 354), radius: 6.5 * u, fill: rgb("#544d3a"), stroke: none)
  draw.line(P(234, 360), P(228, 374), P(248, 374), stroke: 0.8pt + rgb("#544d3a"))
  // 上下胶带
  draw.rect(P(172, 324), P(220, 334), fill: rgb("#e9e2b4").transparentize(18%), stroke: 0.3pt + rgb("#c7bc88"))
  draw.rect(P(258, 324), P(306, 334), fill: rgb("#e9e2b4").transparentize(18%), stroke: 0.3pt + rgb("#c7bc88"))
  draw.rect(P(160, 394), P(226, 406), fill: rgb("#e9e2b4").transparentize(18%), stroke: 0.3pt + rgb("#c7bc88"))

  // ---------- 便笺圈注与算式 ----------
  draw.circle(P(238, 258), radius: (33 * u, 11 * u), stroke: 1.1pt + RED)
  hw(238, 258, "PH - 222", size: 7.4pt, fill: RED, anchor: "center")
  hw(122, 214, "50.5 km/hr", size: 6.2pt, fill: BLUE)
  hw(130, 224, "= 50500 m", size: 6.2pt, fill: BLUE)
  hw(122, 240, "h = 1:10", size: 6.2pt, fill: BLUE)
  hw(130, 252, "(0.0128)", size: 6.2pt, fill: BLUE)
  draw.circle(P(166, 276), radius: (14 * u, 10 * u), stroke: 0.9pt + BLUE)
  hw(166, 276, "PH", size: 6.8pt, fill: BLUE, anchor: "center")
  hw(122, 300, "= 1.40 min", size: 6.2pt, fill: BLUE)
  hw(122, 312, "(84 s)", size: 6.2pt, fill: BLUE)
  // 便笺底部批注
  hw(122, 408, "la distance:", size: 5.6pt, fill: INK)
  hw(178, 408, "- 18", size: 6.4pt, fill: RED)
  hw(122, 424, "distance entre le cheval", size: 5.4pt, fill: INK)
  hw(170, 424, "et la ligne d'arrivée", size: 5.4pt, fill: INK)

  // ---------- 顶部印刷说明（居中于便笺上方） ----------
  pt(160, 54, [获胜历史学家的描述：], size: 5.4pt)
  for (i, l) in (
    "他不只是痛苦，而且擅长此道。",
    "似乎无事，无论多么琐碎，",
    "不会激起他自我折磨的狂热。",
  ).enumerate() {
    pt(150, 65 + i * 8.6, l, size: 4.9pt)
  }
  draw.line(P(214, 92), P(214, 120), stroke: 0.6pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))

  // ---------- 左侧下注表 ----------
  pt(10, 146, [历史学家缩写与下注：], size: 5.2pt)
  let bets = ("KS", "-717", "MM", "+830", "FF", "+729", "PH", "-222", "HG", "+311", "RO", "+001", "AB", "-921", "SK", "-112")
  for i in range(0, 8) {
    let yy = 158 + i * 8.7
    pt(13, yy, str(i + 1) + ".", size: 5.1pt)
    pt(28, yy, bets.at(i * 2), size: 5.1pt)
    pt(50, yy, bets.at(i * 2 + 1), size: 5.1pt)
  }
  draw.line(P(84, 162), P(116, 178), stroke: 0.5pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))

  // ---------- 左下印刷块 ----------
  pt(10, 300, [比赛距离：], size: 5.2pt)
  pt(10, 310, [1000 m.], size: 5.2pt)
  pt(10, 326, [获胜时间：], size: 5.2pt)
  pt(10, 336, [1:10], size: 5.2pt)
  pt(10, 352, [平均速度：], size: 5.2pt)
  pt(10, 362, [50.5 km/hr.], size: 5.2pt)
  draw.line(P(72, 316), P(116, 318), stroke: 0.5pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))

  // ---------- 右侧印刷结论 ----------
  pt(350, 238, [获胜历史学家/时间：], size: 5.2pt)
  pt(360, 252, [PH - 222], size: 5.4pt)
  draw.line(P(334, 256), P(350, 252), stroke: 0.5pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))
  pt(346, 362, [马与终点线], size: 5.2pt)
  pt(346, 374, [之间的距离：], size: 5.2pt)
  pt(360, 388, [- 18], size: 5.4pt)
  draw.line(P(336, 390), P(350, 384), stroke: 0.5pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))

  // ---------- 右下页码 ----------
  pt(360, 560, [132], size: 5.4pt, fill: rgb("#777777"))
})
