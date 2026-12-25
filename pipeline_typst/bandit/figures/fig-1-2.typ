// =====================================================================
// 图 1.2 —— 双臂赌博机
// 原图：figures/fig-1-2.png（341×351）
// 一名蒙面赌徒举着写有“WINNINGS $10”的牌子（双臂赌博机的拟人化）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 341
#let H = 351
#let WCM = 8.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 帽子
  draw.line(P(120, 78), P(140, 40), P(170, 30), P(200, 40), P(220, 78), fill: luma(40), stroke: st(ink, 3pt), close: true)
  draw.line(P(112, 82), P(228, 82), stroke: st(ink, 4pt))
  // 头部
  draw.circle(P(170, 112), radius: 38 * u, fill: white, stroke: st(ink, 4pt))
  // 眼罩
  draw.line(P(142, 100), P(198, 100), P(202, 112), P(190, 124), P(170, 116), P(150, 124), P(138, 112), fill: ink, stroke: st(ink, 2pt), close: true)
  draw.circle(P(156, 110), radius: 5 * u, fill: white, stroke: none)
  draw.circle(P(184, 110), radius: 5 * u, fill: white, stroke: none)
  // 鼻子与嘴
  draw.line(P(170, 122), P(166, 134), P(176, 134), stroke: st(ink, 2.5pt))
  draw.catmull(P(154, 144), P(170, 150), P(188, 144), stroke: st(ink, 2.5pt))

  // 身体
  draw.line(P(126, 152), P(214, 152), P(238, 250), P(102, 250), fill: luma(160), stroke: st(ink, 3.4pt), close: true)
  // 手臂与手
  draw.line(P(126, 162), P(86, 186), P(80, 172), stroke: st(ink, 3.4pt))
  draw.circle(P(80, 168), radius: 13 * u, fill: white, stroke: st(ink, 3pt))
  draw.line(P(214, 162), P(254, 186), P(260, 172), stroke: st(ink, 3.4pt))
  draw.circle(P(260, 168), radius: 13 * u, fill: white, stroke: st(ink, 3pt))

  // 牌子
  rect(68, 180, 272, 226, fill: white, stroke: st(ink, 4pt))
  txt(170, 203, [WINNINGS \$10], size: 15pt, weight: "bold")

  // 腿
  draw.line(P(120, 250), P(112, 312), stroke: st(ink, 4pt))
  draw.line(P(220, 250), P(228, 312), stroke: st(ink, 4pt))
  draw.line(P(92, 318), P(134, 318), stroke: st(ink, 4pt))
  draw.line(P(206, 318), P(248, 318), stroke: st(ink, 4pt))
})
