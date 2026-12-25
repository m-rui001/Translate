// =====================================================================
// 图 10.4 —— 软管与喷嘴控制体的受力图（control volume 虚线与软管实体）
// 原图：figures/fig10.4.png（875×423）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 875
#let H = 423
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let dash-pat = (4pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 软管实体轮廓（上、下两条粗实线）
  draw.catmull(
    P(57, 238), P(60, 185), P(75, 130), P(110, 85), P(160, 66), P(230, 62), P(380, 62),
    stroke: st(ink, 1.5pt),
  )
  draw.catmull(
    P(200, 62), P(320, 76), P(420, 92), P(468, 100),
    stroke: st(ink, 1.5pt),
  )
  draw.catmull(
    P(148, 242), P(150, 205), P(160, 175), P(190, 158), P(250, 150), P(410, 150),
    stroke: st(ink, 1.5pt),
  )
  draw.line(P(420, 150), P(470, 150), stroke: st(ink, 1.5pt))
  // 喷嘴出口竖直边
  draw.line(P(470, 100), P(470, 150), stroke: st(ink, 1.5pt))

  // 控制体虚线（沿软管内壁与外壁各一条）
  draw.catmull(
    P(45, 232), P(52, 180), P(68, 128), P(104, 88), P(158, 70), P(230, 66), P(378, 66),
    stroke: st(ink, 1.0pt, dash: dash-pat),
  )
  draw.catmull(
    P(200, 66), P(320, 80), P(420, 96), P(465, 104),
    stroke: st(ink, 1.0pt, dash: dash-pat),
  )
  draw.catmull(
    P(140, 238), P(145, 205), P(155, 177), P(187, 162), P(250, 154), P(410, 154),
    stroke: st(ink, 1.0pt, dash: dash-pat),
  )
  draw.line(P(420, 154), P(465, 154), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(P(465, 104), P(465, 154), stroke: st(ink, 1.0pt, dash: dash-pat))
  // 入口水平虚线
  draw.line(P(45, 240), P(150, 240), stroke: st(ink, 1.2pt, dash: (8pt, 3pt)))

  // 入口处的支撑/支架符号（小三角加圆点）
  for xx in (45, 120, 148) {
    draw.line(P(xx, 240), P(xx, 252), stroke: st(ink, 1.0pt))
    draw.line(P(xx, 252), P(xx - 6, 264), stroke: st(ink, 1.0pt))
    draw.line(P(xx, 252), P(xx + 6, 264), stroke: st(ink, 1.0pt))
    draw.circle(P(xx, 268), radius: 3 * u, fill: white, stroke: st(ink, 1.0pt))
  }
  // 喷嘴顶部的支架符号
  draw.line(P(487, 88), P(487, 76), stroke: st(ink, 1.0pt))
  draw.line(P(487, 76), P(481, 64), stroke: st(ink, 1.0pt))
  draw.line(P(487, 76), P(493, 64), stroke: st(ink, 1.0pt))
  draw.circle(P(487, 60), radius: 3 * u, fill: white, stroke: st(ink, 1.0pt))

  // 左侧喷雾小符号
  draw.line(P(28, 240), P(36, 234), P(42, 236), stroke: st(ink, 0.9pt))
  draw.line(P(28, 240), P(36, 246), P(42, 244), stroke: st(ink, 0.9pt))

  // 出口水平虚线束（"..."状的虚线段）
  draw.line(P(700, 94), P(752, 94), stroke: st(ink, 1.2pt, dash: (8pt, 4pt)))
  draw.line(P(700, 110), P(752, 110), stroke: st(ink, 1.2pt, dash: (8pt, 4pt)))
  draw.line(P(700, 126), P(752, 126), stroke: st(ink, 1.2pt, dash: (8pt, 4pt)))

  // 标注 p0（蓝色）
  txt(42, 100, [$p_0$], size: 15pt, fill: wblue)
  txt(532, 54, [$p_0$], size: 15pt, fill: wblue)
  txt(628, 54, [$p_0$], size: 15pt, fill: wblue)
  txt(790, 54, [$p_0$], size: 15pt, fill: wblue)

  // 顶部与底部的 F/2（红色，向右箭头）
  arr((362, 42), (412, 42), col: red, t: 1.4pt, scale: 0.65)
  txt(390, 28, [$F\/2$], size: 14pt, fill: red)
  arr((382, 204), (430, 200), col: red, t: 1.4pt, scale: 0.65)
  txt(388, 186, [$F\/2$], size: 14pt, fill: red)

  // 喷嘴直径 d_N
  draw.line(P(462, 98), P(462, 152), stroke: st(ink, 1.0pt))
  draw.line(P(467, 98), P(467, 152), stroke: st(ink, 1.0pt))
  txt(450, 128, [$d_N$], size: 14pt)

  // 三组动量通量标注与箭头
  txt(568, 86, [$rho Q v_N$], size: 14pt)
  arr((550, 106), (500, 106), t: 1.3pt, scale: 0.65)
  txt(650, 86, [$rho Q v_N$], size: 14pt)
  arr((600, 106), (648, 106), t: 1.3pt, scale: 0.65)
  txt(800, 86, [$rho Q v_N$], size: 14pt)
  arr((780, 106), (726, 106), t: 1.3pt, scale: 0.65)

  // 入口处的压力与动量箭头
  arr((115, 338), (115, 278), col: wblue, t: 1.5pt, scale: 0.7)
  txt(140, 300, [$p A_"hose"$], size: 15pt, fill: wblue, anchor: "west")
  arr((105, 395), (105, 342), t: 1.4pt, scale: 0.7)
  txt(115, 375, [$rho Q v_"hose"$], size: 14pt, anchor: "west")
})
