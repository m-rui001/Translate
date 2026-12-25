// ============================================================
// 图 9.3（a）漏斗图（No Asymmetry）
// 原图：ch09_ch09-0086_0_eggers-1_sep.png（1152×960）
// 对称分布的研究点云 + 漏斗虚线 + 中心效应虚线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1152
#let H = 960
#let k = kit(W, H, wcm: 11.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453))
#let gauss4(i, s) = rnd(i, s) + rnd(i + 17, s + 3) + rnd(i + 41, s + 7) + rnd(i + 73, s + 11) - 2

#let px(x) = 240 + (x - 0.2) / 0.2 * 242
#let py(se) = 175 + se * 2860

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(560, 80, [Funnel Plot (No Asymmetry)], size: 17pt, weight: "bold")

  // ---- 漏斗虚线 ----
  draw.line(P(604, 180), P(182, 742), stroke: st(ink, 1.0pt), dash: (4pt, 4pt))
  draw.line(P(604, 180), P(892, 742), stroke: st(ink, 1.0pt), dash: (4pt, 4pt))
  draw.line(P(604, 180), P(604, 742), stroke: st(ink, 1.0pt), dash: (2pt, 4pt))
  // 顶部小箭头
  ln((604, 200), (604, 170), stroke: st(ink, 1.0pt), mark: (end: "stealth", scale: 0.5, fill: ink))

  // ---- 对称点云 ----
  for i in range(0, 95) {
    let se = 0.011 + 0.15 * calc.pow(rnd(i + 1, 1), 0.85)
    let x = 0.50 + (0.02 + 1.75 * se) * gauss4(i + 1, 2) * 0.62
    if x > 0.26 and x < 0.78 {
      dot(px(x), py(se), 5.6, fill: rgb("#b0b0b0"), stroke: st(rgb("#222222"), 0.9pt))
    }
  }

  // ---- 边框与刻度 ----
  draw.rect(P(150, 150), P(1070, 768), fill: none, stroke: st(ink, 1.0pt))
  for (x, lab) in ((240, "0.2"), (482, "0.4"), (722, "0.6"), (962, "0.8")) {
    ln((x, 768), (x, 786), stroke: st(ink, 1.0pt))
    txt(x, 828, lab, size: 13pt)
  }
  for (y, lab) in ((175, "0.00"), (320, "0.05"), (460, "0.10"), (600, "0.15")) {
    ln((132, y), (150, y), stroke: st(ink, 1.0pt))
    txt(106, y, lab, size: 12pt, angle: -90deg)
  }
  txt(30, 500, [Standard Error], size: 14pt, angle: -90deg)
  txt(600, 905, [Effect Size], size: 14pt)
})
