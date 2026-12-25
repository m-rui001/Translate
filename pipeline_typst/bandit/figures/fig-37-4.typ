// =====================================================================
// 图 37.4 —— 硬部分监控问题的下界构造
// 原图：figures/fig-37-4.png（487×486）
// 单纯形 P_{d−1} 上两个帕累托最优动作的单元格 C_a、C_b 与单元格 C_c；
// 两条替代动作 u_a ∈ C_a、u_b ∈ C_b 及其中点 u 在 a、b 下诱导相同结果分布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 487
#let H = 486
#let WCM = 10.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 单纯形边界
  draw.line(P(15, 15), P(15, 470), P(471, 470), stroke: st(ink, 3.0pt))
  draw.line(P(15, 15), P(471, 470), stroke: st(ink, 3.0pt))

  // 内部两条分割线
  draw.line(P(61, 470), P(214, 214), stroke: st(ink, 2.4pt))
  draw.line(P(356, 470), P(356, 356), stroke: st(ink, 2.4pt))

  // 替代动作及其连线
  draw.line(P(107, 333), P(130, 355), P(152, 380), stroke: st(ink, 1.4pt))
  draw.circle(P(107, 333), radius: 5.5 * u, fill: ink, stroke: none)
  draw.circle(P(130, 355), radius: 5.5 * u, fill: ink, stroke: none)
  draw.circle(P(152, 380), radius: 5.5 * u, fill: ink, stroke: none)

  // 标签
  txt(120, 242, [$C_a$], size: 17pt)
  txt(240, 350, [$C_b$], size: 17pt)
  txt(112, 400, [$C_c$], size: 17pt)
  txt(85, 310, [$u_a$], size: 16pt)
  txt(150, 350, [$u$], size: 16pt)
  txt(172, 402, [$u_b$], size: 16pt)
})
