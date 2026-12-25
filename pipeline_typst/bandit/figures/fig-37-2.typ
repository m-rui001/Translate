// =====================================================================
// 图 37.2 —— 部分监控几何示意（d = 2）
// 原图：figures/fig-37-2.png（446×274）
// 横轴 u ∈ [0,1]，纵轴损失 Loss；三条线性支付 ⟨ℓ_i,(u,1−u)⟩：
// ℓ1 沿左斜边上升、ℓ2 沿右斜边下降、ℓ3 为水平线；
// 底部黑点标示 C3 = {1/2} = C1 ∩ C2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 446
#let H = 274
#let WCM = 9.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三条支付线：三角形与顶部水平线
  draw.line(P(21, 252), P(201, 71), P(380, 252), stroke: st(ink, 1.4pt))
  draw.line(P(21, 71), P(380, 71), stroke: st(ink, 1.4pt))

  // 坐标轴（带箭头）
  draw.line(P(21, 252), P(21, 30), stroke: st(ink, 1.5pt))
  draw.line(P(21, 252), P(430, 252), stroke: st(ink, 1.5pt))
  draw.line(P(13, 46), P(21, 22), P(29, 46), fill: ink, stroke: none, close: true)
  draw.line(P(408, 244), P(435, 252), P(408, 260), fill: ink, stroke: none, close: true)

  // 交点 C3 = {1/2}
  draw.circle(P(201, 252), radius: 4.5 * u, fill: ink, stroke: none)

  // 标签
  txt(312, 45, [$⟨ ell_3, (u, 1 - u) ⟩$], size: 13pt)
  txt(104, 176, [$⟨ ell_1, (u, 1 - u) ⟩$], size: 13pt, angle: -45deg)
  txt(296, 162, [$⟨ ell_2, (u, 1 - u) ⟩$], size: 13pt, angle: 45deg)
  txt(18, 268, [0], size: 12pt)
  txt(380, 268, [1], size: 12pt)
  txt(2, 140, [损失], size: 12pt, angle: -90deg)
})
