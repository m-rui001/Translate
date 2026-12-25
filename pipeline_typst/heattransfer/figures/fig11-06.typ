// =====================================================================
// 图 11.6 —— 反向扩散：浓度梯度 ∇m_A 与扩散通量 J_A 方向相反
// 原图：figures/fig11-06.png（819×654）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 819
#let H = 654
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let red = rgb("#8c1c1c")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三条竖直虚线（薄层截面位置）
  for x in (290, 405, 520) {
    draw.line(P(x, 100), P(x, 640), stroke: st(ink, 2.2pt, dash: (9pt, 6pt)))
  }

  // 斜线（浓度线性下降 m_A）
  draw.line(P(20, 70), P(785, 570), stroke: st(red, 3.0pt))

  // 顶部 J_A 向右箭头
  arr((280, 50), (545, 50), t: 3.4pt, scale: 0.9)
  txt(400, 22, [$J_A$], size: 12pt)

  // 左侧 ∇m_A 向左箭头
  arr((225, 215), (55, 215), t: 3.4pt, scale: 0.9)
  txt(130, 270, [$nabla m_A$], size: 12pt)

  // 分子（暗红球）与运动路径
  let ball(x, y) = {
    draw.circle(P(x, y), radius: 17 * u, fill: red, stroke: st(ink, 1.0pt))
    draw.circle(P(x - 5, y - 5), radius: 4 * u, fill: rgb("#c25a5a"), stroke: none)
  }
  ball(295, 365)
  arr((315, 370), (455, 405), t: 1.8pt, scale: 0.65)
  ball(525, 525)
  arr((505, 520), (360, 495), t: 1.8pt, scale: 0.65)
  ball(295, 635)
  arr((315, 625), (455, 595), t: 1.8pt, scale: 0.65)
})
