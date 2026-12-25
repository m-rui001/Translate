// =====================================================================
// 图 2.10 —— 流体微元在速度相同（无加速度）情形下的随动变形
// 原图：figures/fig2.10.png（507×319）
// 实线为初始单元 ABCD，虚线为平移后的单元，标注 A→A 等标识质点移动。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 507
#let H = 319
#let k = kit(W, H, wcm: 10.5)
#let (P, rect, ln, arr, txt, u) = (k.P, k.rect, k.ln, k.arr, k.txt, k.u)

#set page(width: 10.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 15pt, lang: "zh", region: "cn")

#let dash-pat = (3pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴 y,v（向上）与 x,u（向右）
  draw.line(P(57, 283), P(57, 48), stroke: st(ink, 1.3pt),
    mark: (end: "stealth", scale: 1.15, fill: ink))
  draw.line(P(57, 283), P(450, 283), stroke: st(ink, 1.3pt),
    mark: (end: "stealth", scale: 1.15, fill: ink))
  txt(27, 52, [y,v], size: 15pt)
  txt(472, 280, [x,u], size: 15pt)

  // 初始单元 ABCD（实线）
  draw.rect(P(102, 45), P(302, 238), stroke: st(ink, 1.0pt))
  // 平移后的单元（虚线，整体右移 50px）
  draw.line(P(152, 45), P(152, 238), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(P(352, 45), P(352, 238), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(P(302, 45), P(352, 45), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(P(302, 238), P(352, 238), stroke: st(ink, 1.0pt, dash: dash-pat))

  // 顶点标注：上边 D、C，下边 A、B
  txt(150, 30, [D → D], size: 15pt)
  txt(308, 30, [C → C], size: 15pt)
  txt(140, 258, [A → A], size: 15pt)
  txt(336, 258, [B → B], size: 15pt)
})
