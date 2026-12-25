// =====================================================================
// 图 7.16 —— 连通器/不同形状容器的静水压强（同一水深 h）
// 原图：figures/fig7.16.png（953×235）
// 六种容器（细柱、梯形、倒梯形、瓶子、阶梯容器）水面等高，右侧标 h。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 953
#let H = 235
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")

#let wtri(x, y) = {
  draw.line(P(x - 9, y - 8), P(x + 9, y - 8), P(x, y + 2), close: true,
    fill: none, stroke: st(blue, 1.8pt))
  draw.line(P(x - 6, y + 5), P(x + 6, y + 5), stroke: st(blue, 1.5pt))
  draw.line(P(x - 4, y + 9), P(x + 4, y + 9), stroke: st(blue, 1.5pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 1) 细柱容器 ============
  draw.line(P(15, 20), P(15, 195), P(50, 195), P(50, 20), stroke: st(ink, 2.2pt))
  draw.line(P(15, 62), P(50, 62), stroke: st(blue, 2.0pt))
  wtri(32, 62)

  // ============ 2) 正梯形（上宽下窄） ============
  draw.line(P(78, 28), P(112, 195), P(158, 195), P(218, 28), stroke: st(ink, 2.2pt))
  draw.line(P(90, 62), P(192, 62), stroke: st(blue, 2.0pt))
  wtri(150, 62)

  // ============ 3) 倒梯形（上窄下宽） ============
  draw.line(P(242, 45), P(276, 195), P(330, 195), P(374, 45), stroke: st(ink, 2.2pt))
  draw.line(P(250, 55), P(368, 55), stroke: st(blue, 2.0pt))
  wtri(310, 55)

  // ============ 4) 瓶子 ============
  draw.line(P(406, 18), P(406, 50), P(395, 78), P(388, 112), P(392, 145), P(402, 170),
    P(402, 195), P(438, 195), P(438, 170), P(448, 145), P(452, 112), P(445, 78),
    P(434, 50), P(434, 18), stroke: st(ink, 2.2pt))
  draw.line(P(406, 40), P(434, 40), stroke: st(blue, 2.0pt))
  wtri(420, 40)

  // ============ 5) 普通圆柱容器 ============
  draw.line(P(505, 30), P(505, 195), P(590, 195), P(590, 30), stroke: st(ink, 2.2pt))
  draw.line(P(505, 72), P(590, 72), stroke: st(blue, 2.0pt))
  wtri(545, 72)

  // ============ 6) 阶梯容器 ============
  // 外轮廓：左低柱 + 阶梯上升 + 右高柱
  draw.line(P(620, 65), P(620, 195), P(860, 195), P(860, 30), stroke: st(ink, 2.2pt))
  draw.line(P(620, 65), P(662, 65), P(662, 32), stroke: st(ink, 2.2pt))
  draw.line(P(662, 32), P(770, 32), P(770, 110), P(812, 110), P(812, 30), P(860, 30),
    stroke: st(ink, 2.2pt))
  draw.line(P(620, 70), P(860, 70), stroke: st(blue, 2.0pt))
  wtri(760, 70)

  // ============ 右侧 h 尺寸 ============
  draw.line(P(892, 55), P(892, 200), stroke: st(ink, 2.2pt))
  draw.line(P(880, 64), P(904, 46), stroke: st(ink, 2.6pt))
  draw.line(P(880, 208), P(904, 190), stroke: st(ink, 2.6pt))
  txt(915, 130, [$h$], size: 18pt)
})
