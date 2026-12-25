// =====================================================================
// 图 2.2 —— 概率论中的关键思想：将随机性的来源与游戏机制分离
// 原图：figures/fig-2-2.png（668×476）
// 左：随机化装置（结果空间 (Ω, F)，承载全部随机性）；
// 右：机制（由随机结果产生可观测的 X、Y、Z、W，其中 Y 为中间量）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 668
#let H = 476
#let WCM = 12.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe UI", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let grayfill = rgb("#d6d6d6")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左侧随机化装置 ----
  rect(24, 126, 254, 354, fill: grayfill, stroke: st(ink, 1.8pt))
  txt(139, 205, [Outcomes], size: 14.5pt, weight: "bold")
  txt(139, 262, $ (Omega, cal(F)) $, size: 15pt)
  txt(145, 392, [Randomising device], size: 14pt, weight: "bold")
  txt(145, 424, [≡ all randomness], size: 14pt, weight: "bold")

  // ---- 分隔竖线 ----
  draw.line(P(333, 0), P(333, 455), stroke: st(ink, 1.8pt))

  // ---- 机制方框 X, Y, Z, W ----
  rect(397, 130, 467, 205, fill: white, stroke: st(ink, 1.8pt))
  txt(432, 168, $X$, size: 22pt)
  rect(552, 172, 627, 236, fill: grayfill, stroke: st(ink, 1.8pt))
  txt(589, 204, $Y$, size: 22pt)
  rect(397, 270, 467, 334, fill: white, stroke: st(ink, 1.8pt))
  txt(432, 302, $Z$, size: 22pt)
  rect(552, 280, 627, 335, fill: white, stroke: st(ink, 1.8pt))
  txt(589, 307, $W$, size: 22pt)

  // ---- 箭头与连线 ----
  // Outcomes → X（弯曲）
  draw.bezier(P(254, 200), P(300, 160), P(355, 160), P(392, 160), stroke: st(ink, 1.8pt))
  draw.line(P(392, 160), P(378, 153), P(378, 167), fill: ink, stroke: none, close: true)
  // Outcomes → Z（水平）
  draw.line(P(254, 300), P(388, 300), stroke: st(ink, 1.8pt))
  draw.line(P(395, 300), P(381, 293), P(381, 307), fill: ink, stroke: none, close: true)
  // X → Y（弯曲）
  draw.bezier(P(467, 168), P(500, 168), P(525, 195), P(548, 200), stroke: st(ink, 1.8pt))
  draw.line(P(548, 200), P(533, 193), P(534, 207), fill: ink, stroke: none, close: true)
  // Z → W（弯曲）
  draw.bezier(P(467, 312), P(500, 335), P(525, 305), P(548, 303), stroke: st(ink, 1.8pt))
  draw.line(P(548, 303), P(533, 297), P(533, 311), fill: ink, stroke: none, close: true)
  // Y → W（竖直）
  draw.line(P(589, 236), P(589, 269), stroke: st(ink, 1.8pt))
  draw.line(P(589, 277), P(582, 262), P(596, 262), fill: ink, stroke: none, close: true)

  // ---- 右上角“观察之眼” ----
  draw.bezier(P(482, 72), P(505, 40), P(575, 40), P(598, 72), stroke: st(ink, 1.6pt))
  draw.bezier(P(598, 72), P(575, 104), P(505, 104), P(482, 72), stroke: st(ink, 1.6pt))
  draw.circle(P(540, 72), radius: 14 * u, fill: rgb("#8a8a8a"), stroke: st(ink, 1.4pt))
  draw.circle(P(540, 72), radius: 6 * u, fill: ink, stroke: none)
  // 睫毛 / 光线
  for (dx, dy, ex, ey) in ((490, 44, 470, 12), (512, 34, 500, 2), (540, 30, 540, -2), (568, 34, 580, 2), (590, 44, 610, 12)) {
    draw.line(P(dx, dy), P(ex, ey), stroke: st(ink, 1.6pt))
  }
  // 右下方放射短线（目光）
  for k in range(4) {
    draw.line(P(520 + k * 14, 100), P(548 + k * 14, 152), stroke: st(ink, 1.5pt))
  }
  txt(480, 400, [Mechanisms], size: 14pt, weight: "bold")
})
