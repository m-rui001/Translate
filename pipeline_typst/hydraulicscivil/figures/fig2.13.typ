// =====================================================================
// 图 2.13 —— 流体微元的刚体旋转 + 平移
// 原图：figures/fig2.13.png（507×348）
// 实线为初始单元 ABCD，虚线为旋转平移后的单元 A'B'C'D'（逆时针约 23°）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 507
#let H = 348
#let k = kit(W, H, wcm: 12.0)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 15pt, lang: "zh", region: "cn")

#let dashd = (6pt, 4pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  arr((72, 310), (72, 76), t: 1.9pt, scale: 1.05)
  arr((72, 310), (430, 310), t: 1.9pt, scale: 1.05)
  txt(42, 90, [y,v], size: 16pt)
  txt(452, 306, [x,u], size: 16pt)

  // 初始正方形 ABCD（实线）
  draw.rect(P(117, 82), P(300, 264), stroke: st(ink, 1.6pt))

  // 旋转后的正方形 A'B'C'D'（虚线）
  draw.line(P(160, 300), P(337, 227), P(260, 47), P(84, 130), close: true,
    stroke: st(ink, 1.3pt, dash: dashd))

  // 各顶点位移箭头（→ 与 ↑/↓ 组合）
  // A：向下
  arr((117, 268), (117, 296), t: 1.5pt, scale: 0.95)
  // B：向右、向上
  arr((303, 264), (332, 264), t: 1.5pt, scale: 0.95)
  arr((336, 258), (336, 228), t: 1.5pt, scale: 0.95)
  // C：向左、向上
  arr((296, 68), (255, 68), t: 1.5pt, scale: 0.95)
  arr((300, 74), (300, 50), t: 1.5pt, scale: 0.95)
  // D：向左、向下
  arr((113, 82), (88, 82), t: 1.5pt, scale: 0.95)
  arr((90, 88), (90, 120), t: 1.5pt, scale: 0.95)

  // 顶点标注
  txt(104, 272, [A], size: 16pt)
  txt(302, 282, [B], size: 16pt)
  txt(326, 90, [C], size: 16pt)
  txt(110, 68, [D], size: 16pt)
  // 旋转后顶点标注
  txt(160, 314, [A], size: 16pt)
  txt(346, 230, [B], size: 16pt)
  txt(262, 36, [C], size: 16pt)
  txt(72, 130, [D], size: 16pt)
})
