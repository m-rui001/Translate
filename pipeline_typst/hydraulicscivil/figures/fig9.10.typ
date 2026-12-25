// =====================================================================
// 图 9.10 —— 非定常修正提示框与 A(ζ)/A(z) 示意
// 原图：figures/fig9.10.png（1239×750）为原书页面截屏（英文、右侧被裁切）；
// 重绘时译为中文并重新排版，文字按 14cm 宽画布可容纳的字号设置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1239
#let H = 750
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let yellow = rgb("#ffc000")

#let wtri(x, y) = {
  draw.line(P(x - 12, y - 3), P(x + 12, y - 3), P(x, y + 13), close: true,
    stroke: st(blue, 2.0pt))
  draw.line(P(x - 9, y + 19), P(x + 9, y + 19), stroke: st(blue, 1.8pt))
  draw.line(P(x - 9, y + 18), P(x - 18, y + 18), stroke: st(blue, 1.8pt))
  draw.line(P(x + 9, y + 18), P(x + 18, y + 18), stroke: st(blue, 1.8pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 黄色警示框 ============
  draw.rect(P(28, 15), P(1220, 225), fill: yellow, stroke: none)
  txt(40, 56, [注意！本段仅面向数学基础较好的读者！], size: 10pt, weight: "bold", anchor: "west")
  txt(40, 98, [实际情况还要更复杂。还记得第 5 章伯努利方程的推导吗？欧拉方程（5.24）中的局部], size: 9pt, anchor: "west")
  txt(40, 132, [导数 $partial u \/ partial t$ 在第一步就被设为零了。此后我们一直忽略非恒定现象。若想严格], size: 9pt, anchor: "west")
  txt(40, 166, [推导，就必须考虑水位的加速度。可按如下方式进行：], size: 9pt, anchor: "west")

  // ============ 正文 ============
  txt(30, 285, [我们沿流线 $arrow(s)$ 对水位当地加速度 $a_ell (z)$ 以及欧拉方程（5.24）的其余项进行积分，], size: 9pt, anchor: "west")
  txt(30, 320, [以推导恒定伯努利方程（见式 9.28）。我们作一近似，把流线替换为竖直坐标 $z$。], size: 9pt, anchor: "west")

  // ============ 左下：俯视图（整体右移 130 以居中） ============
  let dx = 130
  draw.rect(P(242 + dx, 460), P(422 + dx, 640), stroke: st(ink, 2.6pt))
  draw.rect(P(258 + dx, 476), P(408 + dx, 624), stroke: st(blue, 2.8pt))
  // 内部小方（斜线填充区域）
  draw.rect(P(295 + dx, 515), P(380 + dx, 600), fill: rgb("#e8e8e8"), stroke: st(ink, 2.0pt))
  for i in range(9) {
    draw.line(P(300 + dx + i * 10, 520), P(310 + dx + i * 10, 595), stroke: st(ink, 1.0pt))
  }
  // 对角线与中心小孔
  draw.line(P(242 + dx, 460), P(336 + dx, 550), stroke: st(ink, 2.0pt))
  draw.line(P(422 + dx, 460), P(354 + dx, 550), stroke: st(ink, 2.0pt))
  draw.line(P(242 + dx, 640), P(336 + dx, 560), stroke: st(ink, 2.0pt))
  draw.line(P(422 + dx, 640), P(354 + dx, 560), stroke: st(ink, 2.0pt))
  draw.rect(P(336 + dx, 547), P(356 + dx, 567), fill: white, stroke: st(ink, 2.4pt))

  // 图例
  draw.rect(P(432 + dx, 570), P(458 + dx, 596), fill: rgb("#e8e8e8"), stroke: st(blue, 2.0pt))
  for i in range(4) {
    draw.line(P(436 + dx + i * 5, 576), P(444 + dx + i * 5, 590), stroke: st(ink, 1.0pt))
  }
  txt(495 + dx, 584, [$A(zeta)$], size: 11pt)
  draw.rect(P(432 + dx, 615), P(458 + dx, 641), stroke: st(blue, 2.0pt))
  txt(495 + dx, 629, [$A(z)$], size: 11pt)

  // ============ 右下：倒锥剖面（再右移 50，避开图例文字） ============
  let d2 = 180
  draw.line(P(490 + d2, 490), P(595 + d2, 680), stroke: st(ink, 2.4pt))
  draw.line(P(720 + d2, 490), P(595 + d2, 680), stroke: st(ink, 2.4pt))
  // 两条液面
  draw.line(P(510 + d2, 520), P(702 + d2, 520), stroke: st(blue, 2.4pt))
  wtri(552 + d2, 516)
  draw.line(P(530 + d2, 562), P(678 + d2, 562), stroke: st(blue, 2.4pt))
  wtri(604 + d2, 558)
  txt(640 + d2, 508, [$A(z)$], size: 8.5pt)
  txt(620 + d2, 588, [$A(zeta)$], size: 8pt)
  // 向下箭头 w_W、w_ζ；z 向上
  draw.line(P(550 + d2, 524), P(550 + d2, 552), stroke: st(ink, 1.6pt),
    mark: (end: "triangle", scale: 0.7, fill: ink))
  txt(562 + d2, 538, [$w_W$], size: 8pt, anchor: "west")
  draw.line(P(578 + d2, 566), P(578 + d2, 594), stroke: st(ink, 1.6pt),
    mark: (end: "triangle", scale: 0.7, fill: ink))
  txt(562 + d2, 588, [$w_zeta$], size: 8pt, anchor: "west")
  draw.line(P(608 + d2, 682), P(608 + d2, 630), stroke: st(ink, 2.0pt),
    mark: (end: "triangle", scale: 0.8, fill: ink))
  txt(617 + d2, 632, [$z$], size: 11pt)
  // 尺寸标注
  draw.line(P(598 + d2, 682), P(680 + d2, 682), stroke: st(ink, 1.8pt, dash: (3pt, 2pt)))
  draw.line(P(668 + d2, 565), P(668 + d2, 682), stroke: st(ink, 1.8pt))
  draw.line(P(642 + d2, 565), P(668 + d2, 565), stroke: st(ink, 1.8pt, dash: (3pt, 2pt)))
  draw.line(P(650 + d2, 682), P(682 + d2, 682), stroke: st(ink, 1.8pt))
  txt(684 + d2, 575, [$Z$], size: 10pt)
  txt(684 + d2, 624, [$chi$], size: 10pt)
})
