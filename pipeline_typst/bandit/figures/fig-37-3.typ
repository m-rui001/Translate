// =====================================================================
// 图 37.3 —— 部分监控博弈示意（k = 6，d = 3，m = 3）
// 原图：figures/fig-37-3.png（367×307）
// 单纯形上的三个区域 C1、C2、C3 与退化动作 C4；虚线为最优动作的
// 帕累托边界（水平与竖直分割线交于黑点），左侧 ℓ6、ℓ5 为可观测支付。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 367
#let H = 307
#let WCM = 8.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#let gdk = rgb("#d8d8d8")
#let glt = rgb("#f2f2f2")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 单纯形阴影（C2、C1 区域用深灰；C3 区域用浅灰）
  draw.line(P(82, 42), P(328, 285), P(82, 285), fill: gdk, stroke: none, close: true)
  rect(82, 169, 203, 285, fill: glt, stroke: none)

  // 坐标轴（带箭头）
  draw.line(P(82, 285), P(82, 28), stroke: st(ink, 1.6pt))
  draw.line(P(82, 285), P(354, 285), stroke: st(ink, 1.6pt))
  draw.line(P(74, 42), P(82, 20), P(90, 42), fill: ink, stroke: none, close: true)
  draw.line(P(334, 277), P(359, 285), P(334, 293), fill: ink, stroke: none, close: true)

  // 帕累托边界（粗水平/竖直虚线）
  draw.line(P(82, 169), P(209, 169), stroke: st(ink, 2.6pt))
  draw.line(P(82, 169), P(82, 285), stroke: st(ink, 2.6pt))
  draw.circle(P(82, 169), radius: 5.5 * u, fill: ink, stroke: none)
  // C1 与 C3 的分界（细点线）
  draw.line(P(203, 169), P(203, 285), stroke: st(ink, 1.4pt, dash: (1.5pt, 3.5pt)))

  // 区域标签
  txt(106, 124, [$C_2$], size: 14pt)
  txt(255, 244, [$C_1$], size: 14pt)
  txt(155, 230, [$C_3$], size: 14pt)
  txt(214, 96, [$C_4$], size: 14pt)
  // C4 指向水平虚线的箭头
  draw.line(P(198, 109), P(149, 156), stroke: st(ink, 1.4pt))
  draw.line(P(147, 156), P(159, 151), P(157, 164), fill: ink, stroke: none, close: true)

  // 左侧支付标注与箭头（原图左缘略有裁切）
  txt(4, 148, [$ell_6$], size: 13pt)
  draw.line(P(4, 148), P(60, 148), stroke: st(ink, 1.5pt))
  draw.line(P(60, 144), P(72, 148), P(60, 152), fill: ink, stroke: none, close: true)
  txt(4, 236, [$ell_5$], size: 13pt)
  draw.line(P(4, 236), P(60, 236), stroke: st(ink, 1.5pt))
  draw.line(P(60, 232), P(72, 236), P(60, 240), fill: ink, stroke: none, close: true)
})
