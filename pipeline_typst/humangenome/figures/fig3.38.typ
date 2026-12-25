// 图 3.38 —— 人类群体分化树：A. 直接由 F_ST 估计的漂移长度 B. 平均系统发育关系
// 原图 1568×1148
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 1148
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.1pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let c = (
    rgb("#8a2a8a"), rgb("#c07820"), rgb("#e0503a"), rgb("#8a8a2a"), rgb("#2a9a3a"), rgb("#2a4ac0"), rgb("#c03020"),
  )
  txt(8, 20, "A", size: 12.7pt, weight: "bold", anchor: "west")
  txt(1000, 20, "B", size: 12.7pt, weight: "bold", anchor: "west")
  // A 树：自底向上列表（label, 颜色, x起点, 深度步进）
  // 用层级：每个 cluster 为 (背骨 x, 叶子列表 (name, col, xleaf))
  let A = (
    (240, "Surui", 0, 800), (240, "Karitiana", 0, 800),
    (230, "Yakut", 1, 480), (230, "Daur", 1, 465), (230, "Oroqen", 1, 455), (230, "Hezhen", 1, 440),
    (230, "Japanese", 2, 440), (230, "Naxi", 2, 440), (230, "Yi", 2, 445), (230, "Lahu", 2, 445), (230, "Han", 2, 455), (230, "Dai", 2, 455),
    (220, "Melanesian", 3, 600), (220, "Papuan", 3, 600),
    (190, "Uygur", 5, 400), (190, "Hazara", 5, 400),
    (180, "Adygei", 4, 300), (180, "Russian", 4, 295), (180, "Orcadian", 4, 290), (180, "French", 4, 285), (180, "Basque", 4, 280),
    (180, "Italian", 4, 275), (180, "Sardinian", 4, 270), (180, "Tuscan", 4, 265),
    (170, "Druze", 6, 260), (170, "Palestinian", 6, 255), (170, "Bedouin", 6, 250), (170, "Mozabite", 6, 245),
    (150, "Mandenka", 6, 160), (150, "Yoruba", 6, 170),
  )
  let y0 = 95
  let dy = 27
  // 每叶画横线与标签
  for (i, (sx, lab, ci, lx)) in A.enumerate() {
    let y = y0 + i * dy
    ln((lx, y), (lx + 30, y), stroke: st(c.at(ci), 1.4pt))
    txt(lx + 34, y, lab, size: 8.7pt, fill: c.at(ci))
  }
  // 垂直主干与分叉（阶梯式）
  ln((800, 95), (800, 122), stroke: st(o, 1.4pt))
  ln((830, 95), (830, 122), stroke: st(o, 1.4pt))
  ln((560, 122), (830, 122), stroke: st(o, 1.4pt)); ln((560, 122), (560, 257), stroke: st(o, 1.4pt))
  ln((480, 149), (560, 149), stroke: st(o, 1.4pt))
  // Asian cluster 干
  ln((480, 149), (480, 311), stroke: st(o, 1.4pt))
  for i in range(1, 12) {
    if i > 1 { ln((455 + 0, y0 + i * dy), (480, y0 + i * dy), stroke: st(o, 1.4pt)) }
  }
  ln((600, 284), (600, 311), stroke: st(o, 1.4pt)); ln((560, 284), (600, 284), stroke: st(o, 1.4pt))
  // Uygur/Hazara
  ln((400, 338), (400, 365), stroke: st(o, 1.4pt)); ln((400, 338), (480, 338), stroke: st(o, 1.4pt))
  // European cluster
  ln((300, 392), (300, 527), stroke: st(o, 1.4pt)); ln((300, 392), (400, 392), stroke: st(o, 1.4pt))
  for i in range(16, 24) { ln((265, y0 + i * dy), (300, y0 + i * dy), stroke: st(o, 1.4pt)) }
  // Middle Eastern
  ln((260, 554), (260, 635), stroke: st(o, 1.4pt)); ln((260, 554), (300, 554), stroke: st(o, 1.4pt))
  // Mandenka/Yoruba
  ln((160, 662), (160, 716), stroke: st(o, 1.4pt)); ln((160, 662), (200, 662), stroke: st(o, 1.4pt)); ln((160, 716), (160, 743), stroke: st(o, 1.4pt))
  ln((200, 662), (250, 662), stroke: st(o, 1.4pt)); ln((250, 635), (250, 662), stroke: st(o, 1.4pt))
  // A 底部刻度尺
  ln((20, 800), (720, 800), stroke: st(o, 1.2pt))
  for i in range(8) { ln((40 + i * 95, 800), (40 + i * 95, 808), stroke: st(o, 1pt)) }
  ln((430, 760), (540, 760), stroke: st(o, 2pt)); ln((430, 755), (430, 765), stroke: st(o, 1.4pt)); ln((540, 755), (540, 765), stroke: st(o, 1.4pt))
  txt(485, 750, "0.1", size: 9.5pt)
  txt(400, 840, "Drift length (~2F_ST)", size: 11.1pt)
  // ---------- B ----------
  // 右侧带标签和虚线混合箭头的树
  let bx = 1020
  // 叶标签
  let leavesB = (
    (20, 60, "Surui", 0), (20, 85, "Karitiana", 0),
    (170, 150, "Yakut", 1), (170, 175, "Oroqen", 1), (170, 200, "Daur", 1), (170, 225, "Hezhen", 1),
    (155, 260, "Naxi", 2), (155, 285, "Yi", 2), (155, 310, "Japanese", 2), (155, 335, "Han", 2), (155, 360, "Lahu", 2), (155, 385, "Dai", 2),
    (125, 430, "Uygur", 5), (125, 455, "Hazara", 5),
    (150, 520, "Adygei", 4), (150, 545, "Russian", 4), (150, 570, "Orcadian", 4), (150, 595, "French", 4), (150, 620, "Basque", 4), (150, 645, "Italian", 4), (150, 670, "Sardinian", 4), (150, 695, "Tuscan", 4),
    (90, 740, "Melanesian", 3), (90, 765, "Papuan", 3),
    (10, 850, "Druze", 6), (10, 875, "Palestinian", 6), (10, 900, "Bedouin", 6), (10, 925, "Mozabite", 6),
    (220, 1000, "Mandenka", 6), (220, 1025, "Yoruba", 6),
  )
  for (dx, yy, lab, ci) in leavesB {
    ln((bx + dx - 80, yy), (bx + dx, yy), stroke: st(c.at(ci), 1.4pt))
    txt(bx + dx + 4, yy, lab, size: 8.7pt, fill: c.at(ci))
  }
  // 右侧大括号组
  txt(bx + 190, 165, "North\nAsian", size: 7.9pt, fill: c.at(1), weight: "bold")
  txt(bx + 230, 440, "Central Asian", size: 7.9pt, fill: c.at(5), weight: "bold")
  txt(bx + 295, 520, "European", size: 7.9pt, fill: c.at(4), weight: "bold")
  txt(bx + 290, 850, "Middle\nEastern", size: 7.9pt, fill: c.at(6), weight: "bold")
  // 主干（阶梯）
  ln((bx + 140, 60), (bx + 140, 122), stroke: st(o, 1.4pt)); ln((bx + 140, 60), (bx + 170, 60), stroke: st(o, 1.4pt))
  ln((bx + 100, 122), (bx + 140, 122), stroke: st(o, 1.4pt)); ln((bx + 100, 122), (bx + 100, 160), stroke: st(o, 1.4pt))
  ln((bx + 100, 160), (bx + 170, 160), stroke: st(o, 1.4pt)); ln((bx + 170, 160), (bx + 170, 230), stroke: st(o, 1.4pt))
  for yy in (175, 200, 225) { ln((bx + 170, yy), (bx + 190, yy), stroke: st(o, 1.4pt)) }
  ln((bx + 100, 160), (bx + 100, 280), stroke: st(o, 1.4pt))
  for yy in (280, 310, 335, 360, 385) { ln((bx + 100, yy), (bx + 155, yy), stroke: st(o, 1.4pt)) }
  ln((bx + 100, 280), (bx + 100, 430), stroke: st(o, 1.4pt))
  ln((bx + 100, 430), (bx + 125, 430), stroke: st(o, 1.4pt)); ln((bx + 100, 430), (bx + 100, 520), stroke: st(o, 1.4pt))
  ln((bx + 100, 520), (bx + 150, 520), stroke: st(o, 1.4pt)); ln((bx + 100, 520), (bx + 100, 740), stroke: st(o, 1.4pt))
  ln((bx + 100, 740), (bx + 90, 740), stroke: st(o, 1.4pt)); ln((bx + 100, 740), (bx + 100, 765), stroke: st(o, 1.4pt)); ln((bx + 100, 765), (bx + 90, 765), stroke: st(o, 1.4pt))
  // 虚线混合箭头
  let dash(col, pts) = pl(pts, stroke: st(col, 1.4pt, dash: "dashed"))
  dash(c.at(4), ((bx + 100, 745), (bx + 130, 600), (bx + 170, 540)))
  dash(c.at(5), ((bx + 100, 740), (bx + 90, 540), (bx + 62, 470)))
  dash(c.at(1), ((bx + 100, 745), (bx + 110, 260), (bx + 170, 200)))
  dash(c.at(6), ((bx + 100, 1000), (bx + 20, 900), (bx - 10, 880)))
  dash(c.at(3), ((bx + 100, 750), (bx + 130, 760), (bx + 140, 770)))
  // 底部刻度
  ln((bx - 60, 800), (bx + 600, 800), stroke: st(o, 1.2pt))
  for i in range(8) { ln((bx - 40 + i * 95, 800), (bx - 40 + i * 95, 808), stroke: st(o, 1pt)) }
  ln((bx + 470, 760), (bx + 580, 760), stroke: st(o, 2pt)); ln((bx + 470, 755), (bx + 470, 765), stroke: st(o, 1.4pt)); ln((bx + 580, 755), (bx + 580, 765), stroke: st(o, 1.4pt))
  txt(bx + 525, 750, "0.1", size: 9.5pt)
  txt(bx + 400, 840, "Drift length (~2F_ST)", size: 11.1pt)
})
