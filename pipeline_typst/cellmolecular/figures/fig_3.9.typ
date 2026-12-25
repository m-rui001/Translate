// =====================================================================
// 图 3.9 —— 阿尔茨海默病 β-淀粉样蛋白斑块的细胞外形成示意
// 原图：figures/fig_3.9.jpeg（1036×767）
// 三联递进示意：APP 跨膜 → 酶切释放 β-淀粉样蛋白 → 胞外聚集形成斑块。
// 原图为渲染插画，本重绘为矢量示意近似（保留全部标注、配色与布局）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1036
#let H = 767
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ellipse, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.99pt, lang: "zh", region: "cn")

#let bgc = rgb("#dedacd")
#let memc = rgb("#8a6a8e")
#let memd = rgb("#7a5a7e")
#let cellc = rgb("#c98a78")
#let bluec = rgb("#4b7fa8")
#let yellowc = rgb("#c8cc1e")
#let yellowd = rgb("#9aa010")

// 黄色棒（β-淀粉样蛋白纤维）
#let rod(x0, y0, x1, y1, w: 13) = {
  // 用粗线 + 深色描边模拟圆柱体
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: yellowd, thickness: (w + 3) * u * 1cm, cap: "round"))
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: yellowc, thickness: w * u * 1cm, cap: "round"))
  draw.line(P(x0 + 1, y0 - 2), P(x1 + 1, y1 - 2), stroke: (paint: rgb("#e4e65a"), thickness: (w * 0.35) * u * 1cm, cap: "round"))
}
// 剪刀示意
#let scissors(x, y, s: 1.0) = {
  // 两片刀刃
  ln((x - 22 * s, y - 18 * s), (x + 18 * s, y + 16 * s), stroke: st(ink, 1.1pt))
  ln((x - 16 * s, y + 18 * s), (x + 22 * s, y - 16 * s), stroke: st(ink, 1.1pt))
  circle(x - 25 * s, y - 20 * s, 5 * s, stroke: st(ink, 1.1pt))
  circle(x - 19 * s, y + 21 * s, 5 * s, stroke: st(ink, 1.1pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(516, 48, [β-淀粉样蛋白的胞外形成], size: 14.85pt, weight: "bold")
  txt(516, 103, [阿尔茨海默病斑块], size: 14.85pt, weight: "bold")

  // ================= 面板 1 =================
  rect(28, 172, 405, 430, fill: bgc, stroke: st(rgb("#a0a0a0"), 0.5pt))
  // 细胞内区域（棕红色圆角大块）与膜（紫色带）
  poly(((28, 430), (28, 330), (85, 270), (160, 200), (175, 172), (28, 172)), fill: rgb("#b8826e"), stroke: none, close: true)
  // 膜带：沿对角线粗带
  poly(((28, 435), (28, 400), (175, 175), (215, 190), (70, 435)), fill: memc, stroke: st(memd, 0.8pt), close: true)
  // 蓝色 APP 分子（蜿蜒曲线）
  curve(((100, 390), (140, 340), (160, 300), (140, 270), (105, 230), (125, 200),
         (150, 215), (140, 250), (180, 280), (230, 295), (280, 280), (300, 250),
         (350, 235), (380, 255), (355, 280), (310, 275), (290, 305), (330, 330),
         (360, 310), (385, 330), (350, 355), (315, 340), (280, 355), (250, 320),
         (230, 285), (190, 280), (180, 320), (200, 360), (230, 385), (250, 370),
         (245, 345), (300, 370), (340, 390), (380, 375), (370, 395), (330, 410)),
         stroke: st(bluec, 4.5pt))
  // 黄色棒（APP 的 Aβ 段）
  rod(112, 295, 145, 250, w: 12)
  rod(155, 355, 305, 385, w: 12)
  rod(300, 385, 392, 398, w: 11)
  // 标注
  txt(102, 203, [细胞\膜], size: 8.3pt, fill: white, weight: "bold")
  ln((98, 222), (130, 280), stroke: st(white, 1.2pt))
  txt(212, 225, [APP \分子], size: 8.73pt, fill: ink, weight: "bold")
  ln((205, 245), (200, 285), stroke: st(ink, 1pt))
  ln((205, 245), (200, 330), stroke: st(ink, 1pt))
  txt(36, 405, [细胞\内部], size: 8.3pt, fill: white, weight: "bold", anchor: "west")

  // ================= 面板 2 =================
  rect(318, 346, 705, 600, fill: bgc, stroke: st(rgb("#a0a0a0"), 0.5pt))
  // 细胞内部（左下角弧形）
  poly(((318, 600), (318, 480), (340, 515), (380, 560), (430, 588), (470, 600)), fill: cellc, stroke: none, close: true)
  // 膜带
  poly(((318, 600), (318, 540), (410, 455), (465, 515), (420, 580), (380, 600)), fill: memc, stroke: st(memd, 0.8pt), close: true)
  // 膜上残留的 APP 片段
  curve(((325, 500), (350, 530), (380, 560), (405, 585)), stroke: st(bluec, 4.5pt))
  curve(((465, 500), (500, 470), (520, 440), (505, 405), (530, 380), (565, 410),
         (600, 395), (640, 380), (680, 410), (665, 440), (640, 430), (620, 455),
         (650, 475), (670, 455), (665, 490), (625, 500), (595, 480), (560, 495),
         (545, 520)), stroke: st(bluec, 4.5pt))
  // 黄色释放出的 Aβ 片段
  rod(408, 368, 438, 420, w: 11)
  rod(500, 405, 530, 422, w: 9)
  rod(440, 520, 520, 490, w: 10)
  // 剪刀
  scissors(470, 485, s: 0.9)
  scissors(525, 545, s: 0.9)
  // 标注
  txt(520, 390, [β-淀粉样蛋白], size: 8.73pt, fill: ink, weight: "bold")
  ln((492, 398), (455, 405), stroke: st(ink, 1pt))
  ln((495, 405), (445, 425), stroke: st(ink, 1pt))
  txt(560, 535, [酶], size: 8.3pt, fill: ink, weight: "bold")
  ln((535, 520), (500, 485), stroke: st(ink, 1pt))
  ln((530, 530), (523, 540), stroke: st(ink, 1pt))

  // ================= 面板 3 =================
  rect(603, 507, 1000, 745, fill: bgc, stroke: st(rgb("#a0a0a0"), 0.5pt))
  // 细胞内部（左下大圆弧）
  // 细胞内区域（限制在面板内）
  poly(((603, 745), (603, 668), (622, 650), (650, 662), (676, 700), (688, 745)), fill: cellc, stroke: none, close: true)
  // 紫色膜带
  curve(((603, 600), (640, 580), (672, 600), (686, 640), (683, 690), (660, 730), (620, 745)),
         stroke: st(memc, 12pt))
  // 斑块：密集黄色棒
  let rods = (
    (780, 560, 860, 545), (795, 580, 875, 570), (810, 600, 885, 600),
    (825, 625, 900, 630), (830, 650, 900, 660), (818, 675, 892, 685),
    (800, 700, 865, 705), (852, 555, 900, 620), (875, 575, 915, 655),
    (870, 690, 905, 720), (790, 640, 855, 660), (845, 635, 900, 610),
    (760, 590, 800, 610), (755, 680, 795, 700), (900, 640, 830, 665),
  )
  for (x0, y0, x1, y1) in rods { rod(x0, y0, x1, y1, w: 10) }
  // 远处散落的小斑块
  for (x0, y0, x1, y1) in ((720, 545, 745, 565), (735, 620, 760, 640),
                            (930, 565, 950, 585), (925, 620, 948, 640),
                            (915, 700, 940, 720), (720, 690, 745, 710)) {
    rod(x0, y0, x1, y1, w: 5)
  }
  // 标注
  txt(988, 532, [β-淀粉样蛋白\斑块], size: 8.3pt, fill: ink, weight: "bold", anchor: "north-east")
  ln((928, 560), (880, 585), stroke: st(ink, 1pt))
  ln((900, 560), (860, 560), stroke: st(ink, 1pt))
})
