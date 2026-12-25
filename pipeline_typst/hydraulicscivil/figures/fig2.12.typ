// =====================================================================
// 图 2.12 —— 流体微元的剪切变形（Emergency Lane 示意）
// 原图：figures/fig2.12.png（507×347）
// 实线为初始单元 ABCD，虚线为剪切后的平行四边形，中间水平虚线为基准线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 507
#let H = 347
#let k = kit(W, H, wcm: 12.0)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#let dashd = (5pt, 4pt)
#let dots = (1.2pt, 3.2pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  arr((72, 280), (72, 48), t: 1.8pt, scale: 1.05)
  arr((72, 280), (430, 280), t: 1.8pt, scale: 1.05)
  txt(38, 42, [y,v], size: 15pt)
  txt(462, 278, [x,u], size: 15pt)

  // 水平基准虚线（y = 143）
  draw.line(P(72, 143), P(425, 143), stroke: st(ink, 1.5pt, dash: dashd))

  // 初始单元 ABCD（实线矩形）
  draw.rect(P(117, 52), P(300, 234), stroke: st(ink, 1.5pt))

  // 剪切后的平行四边形（虚线）
  draw.line(P(186, 234), P(254, 52), P(438, 52), P(368, 234), close: true,
    stroke: st(ink, 1.2pt, dash: dashd))

  // 顶部标注 D → D、C → C
  txt(128, 34, [D], size: 15pt)
  arr((152, 34), (228, 34), t: 1.4pt, scale: 0.85)
  txt(264, 34, [D], size: 15pt)
  txt(302, 34, [C], size: 15pt)
  arr((330, 34), (416, 34), t: 1.4pt, scale: 0.85)
  txt(426, 34, [C], size: 15pt)

  // 底部标注 A → A、B → B
  txt(125, 256, [A], size: 15pt)
  arr((147, 256), (178, 256), t: 1.4pt, scale: 0.85)
  txt(190, 256, [A], size: 15pt)
  txt(305, 256, [B], size: 15pt)
  arr((327, 256), (358, 256), t: 1.4pt, scale: 0.85)
  txt(370, 256, [B], size: 15pt)

  // 图名
  txt(262, 302, [应急车道], size: 17pt)
})
