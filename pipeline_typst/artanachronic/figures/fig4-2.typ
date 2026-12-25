// =====================================================================
// 图 4-2 —— 瓦利德·拉德《失踪的黎巴嫩战争》笔记本第 72 卷，第 145 页
// 原图：figures/fig4-2.png（442×591 px）
// 画面：白色扫描页中央贴一张偏黄绿色横线便笺；便笺顶部方框写有“MAIN”，
// 中间贴一张赛马报纸剪报，周围是阿拉伯文记录、圈注与算式；四周为
// 印刷体：日期、下注表、赛程成绩、获胜历史学家描述等。
// 照片与阿拉伯文手写为示意近似，印刷文字逐条还原。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 442
#let H = 591
#let u = 12.0 / W
#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let INK = rgb("#2b2b2b")
#let PAPER = rgb("#f2f0c4")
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
#let ar(x, y, body, size: 6pt, fill: INK) = {
  draw.content(P(x, y), anchor: "east", text(font: "Arial", size: size, fill: fill, body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 偏黄绿色横线便笺（x 115–328，y 108–432） ----------
  draw.rect(P(115, 108), P(329, 432), fill: PAPER, stroke: 0.4pt + rgb("#c9c68c"), radius: 1pt)
  for i in range(0, 36) {
    draw.line(P(119, 126 + i * 8.7), P(325, 126 + i * 8.7), stroke: 0.22pt + rgb("#b6b37c"))
  }
  for xx in (137, 176, 215, 254, 293) {
    draw.circle(P(xx, 115), radius: 2.4 * u, fill: rgb("#e7e4b4"), stroke: 0.3pt + rgb("#b6b37c"))
  }
  let tear = ()
  for i in range(0, 22) {
    tear.push((115 + i * 9.9, 432 + (if calc.even(i) { 2.2 } else { -1.4 })))
  }
  draw.line(..tear.map(((x, y)) => P(x, y)), stroke: 0.5pt + rgb("#c3bf86"))

  // ---------- 便笺顶部方框 MAIN ----------
  draw.rect(P(240, 126), P(302, 142), stroke: 0.8pt + INK)
  hw(271, 134, "MAIN", size: 8pt, anchor: "center", fill: INK)

  // ---------- 便笺阿拉伯文记录（示意，左列偏上） ----------
  let ar-lines = (
    "التاريخ: ٣ أغسطس ١٩٨٠",
    "أسماء المؤرخين والرهانات",
    "الأول: ك س ٥٠٠",
    "الثاني: م م ١١٢",
    "الثالث: ف ف ٢٠٠",
    "الرابع: ب هـ ٠١٨",
    "الخامس: هـ ج ٢٤١",
    "السادس: ر و ٢٢١",
    "السابع: أ ب ٠٢٠",
    "الثامن: س ك ١٠٠",
  )
  for (i, line) in ar-lines.enumerate() {
    ar(250, 210 + i * 9.4, line, size: 5.5pt)
  }

  // ---------- 报纸剪报（赛马照片，灰阶示意） ----------
  draw.rect(P(158, 174), P(300, 246), fill: rgb("#dedbd0"), stroke: 0.4pt + rgb("#a8a292"))
  // 报头小字
  for i in range(0, 4) {
    draw.line(P(162, 179 + i * 3), P(236, 179 + i * 3), stroke: 0.35pt + rgb("#8a8578"))
  }
  // 照片区域
  draw.rect(P(162, 190), P(296, 231), fill: rgb("#57534a"), stroke: none)
  draw.rect(P(162, 190), P(296, 206), fill: rgb("#8d8a80"), stroke: none)
  // 马与骑手
  draw.line(P(174, 224), P(228, 212), P(258, 218), P(266, 230), P(254, 231), P(248, 220), P(202, 224), P(190, 230), P(178, 229), close: true, fill: rgb("#2f2b24"), stroke: none)
  draw.line(P(176, 224), P(166, 216), P(160, 221), P(172, 230), close: true, fill: rgb("#2f2b24"), stroke: none)
  draw.circle(P(212, 202), radius: 5.5 * u, fill: rgb("#3a352c"), stroke: none)
  draw.line(P(212, 207), P(207, 218), P(224, 218), stroke: 0.7pt + rgb("#3a352c"))
  // 照片下方小字
  for i in range(0, 3) {
    draw.line(P(166, 236 + i * 3.4), P(292 - i * 22, 236 + i * 3.4), stroke: 0.4pt + rgb("#777266"))
  }
  // 中间撕下的白色竖条便条
  draw.rect(P(210, 168), P(238, 246), fill: rgb("#f1efe4"), stroke: 0.3pt + rgb("#c8c2b0"))

  // ---------- 便笺圈注与算式 ----------
  draw.circle(P(228, 292), radius: (27 * u, 9 * u), stroke: 1.1pt + RED)
  hw(228, 292, "HG - 241", size: 7pt, fill: RED, anchor: "center")
  hw(140, 330, "55.5 km/hr", size: 6.2pt, fill: BLUE)
  hw(148, 341, "= 55500 m", size: 6.2pt, fill: BLUE)
  hw(140, 356, "h = 1:15", size: 6.2pt, fill: BLUE)
  hw(148, 368, "(0.0133)", size: 6.2pt, fill: BLUE)
  draw.circle(P(182, 386), radius: (14 * u, 10 * u), stroke: 0.9pt + BLUE)
  hw(182, 386, "HG", size: 6.8pt, fill: BLUE, anchor: "center")
  hw(140, 404, "- 1.66", size: 6.8pt, fill: RED)
  hw(140, 416, "= - 38 m", size: 6.2pt, fill: BLUE)
  draw.line(P(240, 410), P(262, 396), stroke: 0.6pt + BLUE, mark: (end: "stealth", scale: 0.45, fill: BLUE))
  // 便笺底部手写英文
  hw(222, 406, "Avuncular rather than", size: 5pt)
  hw(222, 416, "domineering, he was adept", size: 5pt)
  hw(222, 426, "at the well-timed humorous", size: 5pt)

  // ---------- 顶部日期（居中于便笺上方） ----------
  pt(190, 58, [日期], size: 5.4pt)
  pt(166, 68, [1980 年 8 月 3 日], size: 5.4pt)
  draw.line(P(200, 76), P(200, 106), stroke: 0.6pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))

  // ---------- 左侧下注表 ----------
  pt(10, 222, [历史学家缩写与下注：], size: 5.2pt)
  let bets = ("KS", "+500", "MM", "+112", "FF", "+200", "PH", "-018", "HG", "-241", "RO", "-221", "AB", "+020", "SK", "+100")
  for i in range(0, 8) {
    let yy = 234 + i * 8.7
    pt(13, yy, str(i + 1) + ".", size: 5.1pt)
    pt(28, yy, bets.at(i * 2), size: 5.1pt)
    pt(50, yy, bets.at(i * 2 + 1), size: 5.1pt)
  }
  draw.line(P(84, 270), P(115, 282), stroke: 0.5pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))

  // ---------- 右侧印刷块（赛程与成绩） ----------
  pt(350, 225, [比赛距离：], size: 5.2pt)
  pt(350, 235, [1000 m.], size: 5.2pt)
  pt(350, 250, [获胜时间：], size: 5.2pt)
  pt(350, 260, [1:15], size: 5.2pt)
  pt(350, 275, [平均速度：], size: 5.2pt)
  pt(350, 285, [55.5 km/hr.], size: 5.2pt)
  draw.line(P(346, 250), P(330, 262), stroke: 0.5pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))

  // ---------- 右侧中部距离说明 ----------
  pt(356, 372, [马与终点线], size: 5.2pt)
  pt(356, 384, [之间的距离：], size: 5.2pt)
  pt(380, 398, [- 38], size: 5.4pt)
  draw.line(P(336, 400), P(358, 390), stroke: 0.5pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))

  // ---------- 左下结论 ----------
  pt(24, 430, [获胜历史学家/时间：], size: 5.2pt)
  pt(34, 444, [HG - 241], size: 5.4pt)
  draw.line(P(70, 424), P(122, 404), stroke: 0.5pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))

  // ---------- 中下描述 ----------
  pt(162, 462, [获胜历史学家的描述：], size: 5.2pt)
  pt(150, 474, [他慈祥而不专横，善于], size: 4.9pt)
  pt(150, 484, [适时以幽默插话化解紧张。], size: 4.9pt)
  draw.line(P(230, 456), P(230, 436), stroke: 0.5pt + INK, mark: (end: "stealth", scale: 0.45, fill: INK))
})
