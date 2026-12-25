// =====================================================================
// 图 A4.1 —— 基于误差的线性 ADRC（eADR）结构框图
// 原图：figures/figA4.1.png（947×701）
// 左（浅米色）：Error-based ADRC 控制律 + 限幅；
// 右（深米色）：ESO 扩张状态观测器；与 A1.1 区别在于误差驱动形式。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 947
#let kit = kit(947, 701, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 701 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cpanelL = rgb("#eae2c8")
#let cpanelR = rgb("#d8d0b4")
#let cbox = rgb("#ffffff")

#let blk(x0, y0, x1, y1, body, size: 13pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: cbox, stroke: st(ink, 1.1pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, fill: ink, body))
}
#let ndot(x, y) = draw.circle(P(x, y), radius: 3.4 * u, fill: ink, stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(W, 701), fill: white, stroke: none)
  draw.rect(P(8, 8), P(440, 694), fill: cpanelL, stroke: none, radius: 16 * u)
  draw.rect(P(438, 265), P(940, 688), fill: cpanelR, stroke: none, radius: 16 * u)

  // ---------- 控制回路 ----------
  blk(52, 48, 148, 128, [$k_1$])
  draw.circle(P(214, 88), radius: 11 * u, fill: white, stroke: st(ink, 1.1pt))
  blk(285, 48, 380, 128, [$1 \/ b_0$])
  arr((148, 88), (203, 88))
  arr((225, 88), (285, 88))
  arr((380, 88), (485, 88))
  txt(430, 68, [$u$], size: 13pt)
  blk(485, 48, 640, 128, [限幅器], size: 12pt)
  arr((640, 88), (688, 88))
  ndot(688, 88)
  txt(688, 56, [$u_("lim")$], size: 12pt)
  arr((688, 88), (742, 88))
  blk(742, 48, 892, 128, [对象], size: 12pt)
  arr((892, 88), (1008, 88))
  ndot(1008, 88)
  txt(1022, 58, [$y$], size: 13pt)
  arr((1008, 88), (1046, 88))
  txt(244, 114, [$-$], size: 12pt)

  // ---------- ESO 回路 ----------
  arr((1008, 88), (1008, 305))
  draw.circle(P(1008, 318), radius: 11 * u, fill: white, stroke: st(ink, 1.1pt))
  txt(1028, 345, [$-$], size: 12pt)
  arr((997, 318), (792, 318))
  blk(690, 278, 792, 358, [$ℓ$], size: 14pt)
  pl(((690, 318), (595, 318), (595, 445)))
  arr((595, 450), (595, 453))
  // b 支路
  pl(((688, 88), (688, 390), (505, 390), (505, 475)))
  arr((505, 470), (505, 475))
  blk(450, 475, 565, 555, [$b$], size: 14pt)
  draw.circle(P(595, 515), radius: 11 * u, fill: white, stroke: st(ink, 1.1pt))
  txt(577, 542, [$+$], size: 12pt)
  arr((565, 515), (584, 515))
  blk(665, 475, 755, 555, [$integral$], size: 15pt)
  arr((606, 515), (665, 515))
  arr((755, 515), (790, 515))
  ndot(790, 515)
  txt(785, 480, [$hat(x)$], size: 13pt)
  blk(830, 475, 932, 555, [$c^T$], size: 14pt)
  arr((790, 515), (830, 515))
  pl(((932, 515), (1008, 515), (1008, 329)))
  arr((1008, 480), (1008, 329))
  txt(1018, 344, [$-$], size: 12pt)
  // A 反馈支路
  pl(((790, 515), (790, 600), (755, 600)))
  arr((780, 600), (755, 600))
  blk(665, 555, 755, 635, [$A$], size: 14pt)
  pl(((665, 600), (625, 600), (625, 515), (606, 515)))
  arr((625, 515), (606, 515))
  // x̂ → k^T 支路
  pl(((790, 515), (790, 662), (435, 662)))
  arr((435, 662), (430, 662))
  blk(290, 625, 430, 696, [$k^T 1$], size: 13pt)
  pl(((290, 660), (214, 660), (214, 141)))
  arr((214, 660), (214, 99))

  // 面板文字
  draw.content(P(200, 672), text(size: 16pt, weight: "bold", fill: ink)[基于误差的 ADRC])
  draw.content(P(870, 660), text(size: 17pt, weight: "bold", fill: ink)[ESO])
})
