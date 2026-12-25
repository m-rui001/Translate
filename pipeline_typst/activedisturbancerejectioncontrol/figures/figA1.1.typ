// =====================================================================
// 图 A1.1 —— 线性 ADRC 结构框图（连续/离散统一形式）
// 原图：figures/figA1.1.png（1117×605）
// 左（浅米色）：ADRC 控制律 + 限幅；右（深米色）：ESO 扩张状态观测器。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1117
#let kit = kit(1117, 605, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 605 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cpanelL = rgb("#eae2c8")
#let cpanelR = rgb("#d8d0b4")
#let cbox = rgb("#ffffff")

// 白色方块（带边框与居中数学标签）
#let blk(x0, y0, x1, y1, body, size: 13pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: cbox, stroke: st(ink, 1.1pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, fill: ink, body))
}
// 加法器圆圈（中心、半径）
#let sumc(x, y, r: 11) = draw.circle(P(x, y), radius: r * u, fill: white, stroke: st(ink, 1.1pt))
#let ndot(x, y) = draw.circle(P(x, y), radius: 3.4 * u, fill: ink, stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(W, 605), fill: white, stroke: none)
  // 两个底色面板
  draw.rect(P(8, 8), P(448, 596), fill: cpanelL, stroke: none, radius: 16 * u)
  draw.rect(P(446, 185), P(1100, 590), fill: cpanelR, stroke: none, radius: 16 * u)

  // ---------- 控制回路 ----------
  blk(58, 35, 158, 110, [$k_1$])
  sumc(228, 72)
  blk(300, 35, 395, 110, [$1 \/ b_0$])
  arr((158, 72), (217, 72))
  arr((239, 72), (300, 72))
  arr((395, 72), (503, 72))
  txt(450, 52, [$u$], size: 13pt)
  blk(503, 35, 655, 110, [限幅器], size: 12pt)
  arr((655, 72), (703, 72))
  ndot(703, 72)
  txt(703, 40, [$u_("lim")$], size: 12pt)
  arr((703, 72), (758, 72))
  blk(758, 35, 912, 110, [对象], size: 12pt)
  arr((912, 72), (1025, 72))
  ndot(1025, 72)
  txt(1040, 45, [$y$], size: 13pt)
  arr((1025, 72), (1108, 72))
  txt(262, 98, [$-$], size: 12pt)

  // ---------- ESO 回路 ----------
  arr((1025, 72), (1025, 234))
  sumc(1025, 245)
  txt(1045, 272, [$-$], size: 12pt)
  arr((1014, 245), (808, 245))
  blk(705, 205, 808, 285, [$ℓ$], size: 14pt)
  // l 输出 → 下方加法器
  pl(((705, 245), (610, 245), (610, 355)))
  arr((610, 355), (610, 364))
  // b 支路：u_lim 向下 → 左 → 入 b
  pl(((703, 72), (703, 300), (517, 300), (517, 385)))
  arr((517, 380), (517, 385))
  blk(458, 385, 578, 465, [$b$], size: 14pt)
  sumc(610, 425)
  txt(592, 452, [$+$], size: 12pt)
  arr((578, 425), (599, 425))
  blk(680, 385, 770, 465, [$integral$], size: 15pt)
  arr((621, 425), (680, 425))
  arr((770, 425), (805, 425))
  ndot(805, 425)
  txt(800, 390, [$hat(x)$], size: 13pt)
  blk(845, 385, 950, 465, [$c^T$], size: 14pt)
  arr((805, 425), (845, 425))
  // c^T → 右 → 上入加法器
  pl(((950, 425), (1025, 425), (1025, 256)))
  arr((1025, 400), (1025, 256))
  txt(1035, 268, [$-$], size: 12pt)
  txt(1042, 300, [$+$], size: 12pt)
  // A 反馈支路
  pl(((805, 425), (805, 505), (770, 505)))
  arr((795, 505), (770, 505))
  blk(680, 465, 770, 545, [$A$], size: 14pt)
  arr((805, 425), (805, 505)) // 上行至 A 右缘（经节点）
  pl(((680, 505), (640, 505), (640, 425), (621, 425)))
  arr((640, 425), (621, 425))
  // x̂ → k^T 支路
  pl(((805, 425), (805, 566), (445, 566)))
  arr((445, 566), (440, 566))
  blk(300, 532, 440, 600, [$k^T 1$], size: 13pt)
  pl(((300, 566), (228, 566), (228, 125)))
  arr((228, 566), (228, 115))
  arr((228, 83), (228, 96))

  // 面板文字
  draw.content(P(88, 552), text(size: 17pt, weight: "bold", fill: ink)[ADR])
  draw.content(P(1012, 556), text(size: 17pt, weight: "bold", fill: ink)[ESO])
})
