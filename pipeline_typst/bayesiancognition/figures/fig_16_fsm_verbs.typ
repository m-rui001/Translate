// ============================================================
// 图 16.x 动词时态有限状态机（Judy / may / have / been / being / given / bread）
// 原图：fig_16_fsm_verbs.png（1172×617 px）
// 状态 0–8（8 为双圈接受状态）；边标签均为斜体动词。
// 根据原图像素量取各状态圆心与连线走向：
//   链式边 0→1→2→5→6→7→4→8；上方弧 1→3（does）、1→5（has）、1→4（gives）、
//   3→6（is）、3→7（get）、3→4（give）；下方弧 2→6（be）、2→4（give）、
//   5→4（given）、6→4（giving）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1172
#let H = 617
#let K = kit(W, H, wcm: 16.0)
#let P = K.P
#let txt = K.txt

#let r = 35
// 各状态圆心：0–7 位于 y=331，3 位于上方 (376,187)，8 为接受状态
#let c0 = (86.6, 331.6)
#let c1 = (231.3, 331.6)
#let c2 = (375.9, 331.7)
#let c3 = (375.9, 187.0)
#let c4 = (954.6, 331.6)
#let c5 = (520.6, 331.6)
#let c6 = (665.4, 331.6)
#let c7 = (810.0, 331.8)
#let c8 = (1099.4, 331.6)

// 直线箭头
#let linarr(a, b, w: 1.7pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
    stroke: st(ink, w), mark: (end: "stealth", scale: 0.55, fill: ink))
}
// 曲线箭头（三次贝塞尔）
#let curarr(a, b, c1, c2, w: 1.7pt) = {
  draw.bezier(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)),
    stroke: st(ink, w), mark: (end: "stealth", scale: 0.55, fill: ink))
}
// 斜体单词标签
#let wd(x, y, s, size: 12.5pt) = txt(x, y, text(style: "italic", s), size: size)

#set page(width: 16.0cm, height: 16.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 状态圆与编号 ----
  let names = ((0, c0), (1, c1), (2, c2), (3, c3), (4, c4), (5, c5), (6, c6), (7, c7))
  for (n, c) in names {
    draw.circle(P(c.at(0), c.at(1)), radius: r * K.u, fill: rgb("#f8f8f8"), stroke: st(ink, 1.8pt))
    txt(c.at(0), c.at(1), [#n], size: 13pt)
  }
  // 接受状态 8：双圈
  draw.circle(P(c8.at(0), c8.at(1)), radius: 36 * K.u, fill: rgb("#f8f8f8"), stroke: st(ink, 1.5pt))
  draw.circle(P(c8.at(0), c8.at(1)), radius: 31 * K.u, fill: none, stroke: st(ink, 1.5pt))
  txt(c8.at(0), c8.at(1), [8], size: 13pt)

  // ---- 起始箭头 ----
  linarr((14, 332), (50, 332))

  // ---- 链式直线边 ----
  linarr((122, 332), (195, 332))   // 0→1 Judy
  linarr((267, 332), (340, 332))   // 1→2 may
  linarr((411, 332), (485, 332))   // 2→5 have
  linarr((556, 332), (630, 332))   // 5→6 been
  linarr((701, 332), (774, 332))   // 6→7 being
  linarr((846, 332), (919, 332))   // 7→4 given
  linarr((990, 332), (1062, 330))  // 4→8 bread

  // ---- 上方弧线边 ----
  // does: 1→3
  curarr((256, 309), (347, 200), (280, 268), (312, 228))
  // has: 1→5
  curarr((258, 316), (492, 305), (315, 240), (430, 240))
  // gives: 1→4（大弧越过上方）
  curarr((246, 304), (975, 292), (400, 42), (985, 62))
  // is: 3→6
  curarr((409, 207), (633, 300), (485, 240), (575, 285))
  // get: 3→7
  curarr((408, 195), (778, 303), (505, 152), (715, 195))
  // give: 3→4
  curarr((405, 178), (918, 297), (555, 108), (830, 148))

  // ---- 下方弧线边 ----
  // be: 2→6（浅弧）
  curarr((402, 357), (633, 351), (465, 405), (565, 405))
  // give: 2→4（长弧）
  curarr((390, 357), (910, 353), (515, 520), (785, 520))
  // given: 5→4
  curarr((515, 357), (922, 360), (625, 425), (818, 425))
  // giving: 6→4
  curarr((655, 357), (936, 364), (740, 452), (860, 452))

  // ---- 边标签（斜体） ----
  wd(155, 300, [Judy])
  wd(303, 300, [may])
  wd(449, 300, [有])
  wd(588, 300, [been])
  wd(720, 300, [being])
  wd(876, 300, [given])
  wd(1028, 305, [bread], size: 12pt)
  wd(286, 222, [does])
  wd(376, 260, [有])
  wd(588, 76, [gives])
  wd(448, 204, [是], size: 11pt)
  wd(608, 170, [get])
  wd(683, 136, [give])
  wd(512, 400, [be])
  wd(660, 500, [give])
  wd(742, 442, [given])
  wd(812, 460, [giving])
})
