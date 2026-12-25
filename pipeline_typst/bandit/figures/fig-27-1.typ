// =====================================================================
// 图 27.1 —— 分离预言机
// 原图：figures/fig-27-1.png（272×272）
// 分离预言机返回一个将 x 与凸集 A 分离的超平面（法向量 g）；
// 当 x ∉ A 时给出该超平面，当 x ∈ A 时返回 true。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 272
#let H = 272
#let WCM = 8.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 凸集 A（椭圆）
  let ellpts = ()
  for i in range(48) {
    let t = i / 48 * 2 * calc.pi
    ellpts.push((112 + 62 * calc.cos(t), 176 + 48 * calc.sin(t)))
  }
  draw.line(..ellpts.map(p => P(p.at(0), p.at(1))), fill: luma(235), stroke: st(ink, 2.4pt), close: true)
  txt(92, 178, [$A$], size: 17pt)

  // 分离超平面
  draw.line(P(38, 52), P(232, 196), stroke: st(ink, 2.4pt))
  // 法向量箭头
  draw.line(P(146, 136), P(206, 104), stroke: st(ink, 2.4pt))
  draw.line(P(206, 104), P(190, 106), P(198, 120), fill: ink, stroke: none, close: true)
  txt(160, 96, [$g$], size: 15pt)

  // 点 x
  draw.circle(P(214, 78), radius: 5.5 * u, fill: ink, stroke: none)
  txt(226, 76, [$x$], size: 15pt)

  // 边界上的分离点
  draw.circle(P(142, 130), radius: 4 * u, fill: ink, stroke: none)
})
