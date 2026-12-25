// =====================================================================
// 图 11.6 —— 管流算例：大容器与末端自由出流的管道
// 原图：figures/fig11.6.png（1046×851，上部英文例题正文已由正文中文替代，
//       仅保留 y≥560 的示意图部分）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1046
#let Y0 = 560
#let H = 291
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, txt, u) = (k.P, k.rect, k.ln, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")

// 坐标已减去 Y0（原图 y = 本图 y + 560）
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 容器轮廓与自由出流管道
  draw.line(P(250, 30), P(480, 30), stroke: st(ink, 1.6pt))       // 水面以上水位线不画，仅保留自由面
  draw.line(P(480, 5), P(480, 185), stroke: st(ink, 1.6pt))       // 容器右壁
  draw.line(P(250, 230), P(480, 230), stroke: st(ink, 1.6pt))     // 容器底
  draw.line(P(480, 185), P(1015, 185), stroke: st(ink, 1.6pt))    // 管道上壁
  draw.line(P(460, 230), P(1012, 230), stroke: st(ink, 1.6pt))    // 管道下壁
  draw.line(P(480, 185), P(480, 230), stroke: st(ink, 1.6pt))

  // 自由液面（蓝色）与水位符号
  draw.line(P(250, 40), P(480, 40), stroke: st(wblue, 1.5pt))
  draw.line(P(285, 24), P(298, 40), stroke: st(wblue, 1.4pt))
  draw.line(P(285, 56), P(298, 40), stroke: st(wblue, 1.4pt))
  draw.line(P(311, 24), P(298, 40), stroke: st(wblue, 1.4pt))
  draw.line(P(311, 56), P(298, 40), stroke: st(wblue, 1.4pt))
  draw.line(P(283, 56), P(313, 56), stroke: st(wblue, 1.4pt))
  draw.line(P(288, 62), P(308, 62), stroke: st(wblue, 1.4pt))

  // 水深 h 的标注
  draw.line(P(430, 40), P(430, 185), stroke: st(ink, 1.1pt))
  draw.line(P(430, 40), P(420, 52), stroke: st(ink, 1.1pt))
  draw.line(P(430, 40), P(440, 52), stroke: st(ink, 1.1pt))
  draw.line(P(430, 185), P(420, 173), stroke: st(ink, 1.1pt))
  draw.line(P(430, 185), P(440, 173), stroke: st(ink, 1.1pt))
  txt(412, 112, [$h$], size: 13pt)

  // 管长 L 的标注
  draw.line(P(486, 250), P(1010, 250), stroke: st(ink, 1.1pt))
  draw.line(P(486, 250), P(498, 242), stroke: st(ink, 1.1pt))
  draw.line(P(486, 250), P(498, 258), stroke: st(ink, 1.1pt))
  draw.line(P(1010, 250), P(998, 242), stroke: st(ink, 1.1pt))
  draw.line(P(1010, 250), P(998, 258), stroke: st(ink, 1.1pt))
  txt(748, 228, [$L$], size: 13pt)
})
