// =====================================================================
// 图 15.1 —— 极小极大下界的思想（手绘示意）
// 原图：figures/fig-15-1.png（1006×536）
// 左侧的对手（小恶魔）在两个环境之间挑选；右下方坐标图给出各动作的
// 平均奖励与误差条；右上方的思考气泡中是两个环境下的奖励分布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1006
#let H = 536
#let WCM = 14.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let gfill = luma(205)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 小恶魔（左侧）----
  // 身体
  draw.line(P(150, 330), P(250, 330), P(276, 470), P(120, 470), fill: gfill, stroke: st(ink, 2.6pt), close: true)
  // 头
  draw.circle(P(200, 268), radius: 48 * u, fill: gfill, stroke: st(ink, 2.6pt))
  // 角
  draw.line(P(164, 236), P(140, 186), P(180, 222), fill: gfill, stroke: st(ink, 2.6pt), close: true)
  draw.line(P(236, 236), P(260, 186), P(220, 222), fill: gfill, stroke: st(ink, 2.6pt), close: true)
  // 眼睛与嘴
  draw.circle(P(182, 258), radius: 7 * u, fill: white, stroke: st(ink, 2.2pt))
  draw.circle(P(218, 258), radius: 7 * u, fill: white, stroke: st(ink, 2.2pt))
  draw.circle(P(184, 260), radius: 3 * u, fill: ink, stroke: none)
  draw.circle(P(216, 260), radius: 3 * u, fill: ink, stroke: none)
  draw.catmull(P(176, 292), P(200, 302), P(224, 292), stroke: st(ink, 2.4pt))
  // 叉子（三叉戟）
  draw.line(P(300, 60), P(300, 450), stroke: st(ink, 3.2pt))
  draw.line(P(276, 80), P(276, 52), P(300, 76), P(324, 52), P(324, 80), stroke: st(ink, 3pt))
  draw.line(P(286, 96), P(314, 96), stroke: st(ink, 3pt))
  // 手臂
  draw.line(P(250, 380), P(292, 330), stroke: st(ink, 2.8pt))
  draw.line(P(150, 380), P(108, 350), stroke: st(ink, 2.8pt))

  // ---- 坐标图（右下）----
  draw.line(P(420, 130), P(420, 450), stroke: st(ink, 2.2pt))
  draw.line(P(420, 450), P(660, 450), stroke: st(ink, 2.2pt))
  txt(396, 300, [平均奖励], size: 11pt, angle: -90deg)
  txt(535, 490, [动作索引], size: 11.5pt)
  // 五个动作的点与误差条
  for i in range(5) {
    let x = 450 + i * 44
    let y = 260 - i * 28
    draw.line(P(x, y - 26), P(x, y + 26), stroke: st(ink, 2pt))
    draw.line(P(x - 10, y - 26), P(x + 10, y - 26), stroke: st(ink, 2pt))
    draw.line(P(x - 10, y + 26), P(x + 10, y + 26), stroke: st(ink, 2pt))
    draw.circle(P(x, y), radius: 5 * u, fill: ink, stroke: none)
    txt(x, 466, str(i + 1), size: 10.5pt)
  }
  // 虚线参考与 Δ、2Δ
  draw.line(P(420, 385), P(640, 385), stroke: st(ink, 1.4pt, dash: (5pt, 4pt)))
  draw.line(P(420, 330), P(640, 330), stroke: st(ink, 1.4pt, dash: (5pt, 4pt)))
  txt(590, 396, [$Delta$], size: 13pt)
  txt(590, 342, [$2 Delta$], size: 13pt)

  // ---- 思考气泡（右上）----
  draw.circle(P(690, 100), radius: 16 * u, fill: white, stroke: st(ink, 2.4pt))
  draw.circle(P(730, 72), radius: 22 * u, fill: white, stroke: st(ink, 2.4pt))
  draw.circle(P(820, 100), radius: 95 * u, fill: white, stroke: st(ink, 2.4pt))
  // 气泡内：左右两个小分布图
  draw.line(P(740, 170), P(740, 88), stroke: st(ink, 1.8pt))
  draw.line(P(740, 170), P(818, 170), stroke: st(ink, 1.8pt))
  for (bx, bh) in ((752, 28), (770, 46), (788, 34), (804, 22)) {
    rect(bx - 6, 170 - bh, bx + 6, 170, fill: luma(180), stroke: st(ink, 1.4pt))
  }
  draw.line(P(838, 170), P(838, 88), stroke: st(ink, 1.8pt))
  draw.line(P(838, 170), P(906, 170), stroke: st(ink, 1.8pt))
  for i in range(6) {
    let x = 852 + i * 9
    let y = 132 + (if calc.rem(i, 2) == 0 { -18 } else { 18 })
    draw.circle(P(x, y), radius: 3.2 * u, fill: luma(120), stroke: st(ink, 1.2pt))
  }
  txt(780, 60, [$E_1$], size: 12pt)
  txt(870, 60, [$E_2$], size: 12pt)
})
