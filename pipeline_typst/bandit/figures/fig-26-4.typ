// =====================================================================
// 图 26.4 —— 一阶最优性条件示意
// 原图：figures/fig-26-4.png（395×350）
// 凸集（圆）内部右侧的红点是极小点；左上方的点不是极小点，
// 因为法向为梯度的超平面不支撑该凸集。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 395
#let H = 350
#let WCM = 9.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let cred = rgb("#e11b1b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 凸集：圆 ----
  draw.circle(P(212, 202), radius: 108 * u, fill: luma(235), stroke: st(ink, 2.6pt))

  // ---- 左侧/上方的支撑超平面与点 x ----
  // 斜支撑线（经过圆左侧切点）
  draw.line(P(84, 300), P(160, 96), stroke: st(ink, 2pt))
  // 水平支撑线（经过圆顶部）
  draw.line(P(104, 94), P(360, 94), stroke: st(ink, 2pt))
  // 点 x（在圆外左上方）
  draw.circle(P(150, 66), radius: 5.5 * u, fill: ink, stroke: none)
  txt(158, 66, [$x$], size: 14pt, anchor: "west")
  // 过 x 的虚线法线
  draw.line(P(96, 200), P(250, 40), stroke: st(ink, 1.6pt, dash: (5pt, 4pt)))

  // ---- 极小点（红点，位于圆内右侧）----
  draw.circle(P(300, 202), radius: 6.5 * u, fill: cred, stroke: st(ink, 1.4pt))
  // 极小点向上的法向箭头
  draw.line(P(300, 202), P(300, 118), stroke: st(ink, 2pt))
  draw.line(P(300, 118), P(293, 133), P(307, 133), fill: ink, stroke: none, close: true)

  // 标签（原图边缘略有裁切）
  txt(190, 12, [更优点], size: 14pt)
  txt(60, 34, [$⟨g (x), dot⟩$], size: 12pt)
  txt(372, 210, [$x$], size: 13pt)
})
