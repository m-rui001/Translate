// =====================================================================
// 图 38.4 —— 两状态 MDP 示意
// 原图：figures/fig-38-4.png（340×204）
// 状态 1 与 2；蓝色自环（概率 1/2、奖励 1），黑色点线交替转移（概率 0、奖励 0）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 340
#let H = 204
#let WCM = 9.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let cblue = rgb("#1f35d8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 两个状态
  draw.circle(P(88, 113), radius: 42 * u, fill: white, stroke: st(ink, 4pt))
  draw.circle(P(258, 113), radius: 42 * u, fill: white, stroke: st(ink, 4pt))
  txt(88, 114, [1], size: 15pt)
  txt(258, 114, [2], size: 15pt)

  // 蓝色自环
  draw.catmull(P(58, 84), P(50, 52), P(72, 40), P(86, 66), P(88, 76), stroke: st(cblue, 2.4pt))
  draw.line(P(88, 82), P(78, 68), P(94, 66), fill: none, stroke: st(cblue, 2.4pt), close: true)
  txt(60, 22, [$1\/2$], size: 14pt, fill: cblue)
  draw.catmull(P(228, 84), P(222, 52), P(244, 40), P(258, 66), P(258, 76), stroke: st(cblue, 2.4pt))
  draw.line(P(258, 82), P(248, 68), P(264, 66), fill: none, stroke: st(cblue, 2.4pt), close: true)
  txt(255, 22, [$1\/2$], size: 14pt, fill: cblue)

  // 点线转移弧
  draw.line(P(132, 107), P(212, 107), stroke: st(ink, 2.6pt, dash: (1.5pt, 4pt)))
  draw.line(P(214, 107), P(199, 100), P(199, 114), fill: ink, stroke: none, close: true)
  txt(168, 90, [0], size: 14pt)
  draw.line(P(215, 120), P(135, 120), stroke: st(ink, 2.6pt, dash: (1.5pt, 4pt)))
  draw.line(P(133, 120), P(148, 113), P(148, 127), fill: ink, stroke: none, close: true)
  txt(168, 186, [0], size: 14pt)
})
