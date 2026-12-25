// ============================================================
// 图 13.2 贝叶斯模型的后验预测检验图（observed y vs replicated y_rep）
// 原图：ch13_ch13-0068_0_ppcheck_sep.png（3000×2000）
// 粗黑线为观测分布，灰色细线为后验预测重复数据集。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1568
#let H = 1045
#let k = kit(W, H, wcm: 14.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 45858.5453))
// 映射：x 0→190，0.5→460（540px/单位）；y 0→955，单位高度约 720px
#let px(x) = 190 + x * 540
#let py(v) = 955 - v * 720

#let thick(x) = (
  1.04 * calc.exp(-((x - 0.53) * (x - 0.53)) / (2 * 0.19 * 0.19)) +
  0.16 * calc.exp(-((x - 1.34) * (x - 1.34)) / (2 * 0.15 * 0.15)) +
  0.10 * calc.exp(-((x - 1.68) * (x - 1.68)) / (2 * 0.09 * 0.09)) +
  0.06 * calc.exp(-((x - 1.86) * (x - 1.86)) / (2 * 0.18 * 0.18))
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 后验预测重复曲线（灰） ----
  for ci in range(18) {
    let mu = 0.34 + 0.20 * rnd(ci + 1, 1)
    let amp = 0.72 + 0.55 * rnd(ci + 1, 2)
    let sd = 0.16 + 0.08 * rnd(ci + 1, 3)
    let mu2 = 0.95 + 0.55 * rnd(ci + 1, 4)
    let amp2 = 0.10 + 0.12 * rnd(ci + 1, 5)
    let pts = range(0, 120).map(i => {
      let x = -0.30 + i * 2.16 / 119
      let v = (
        amp * calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd)) +
        amp2 * calc.exp(-((x - mu2) * (x - mu2)) / (2 * 0.18 * 0.18)) +
        0.04 * calc.exp(-((x + 0.25) * (x + 0.25)) / (2 * 0.12 * 0.12))
      )
      (px(x), py(v))
    })
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st(rgb("#a8a8a8"), 0.8pt))
  }

  // ---- 观测曲线（粗黑） ----
  let obs = range(0, 160).map(i => {
    let x = -0.30 + i * 2.16 / 159
    (px(x), py(thick(x)))
  })
  draw.line(..obs.map(q => P(q.at(0), q.at(1))), stroke: st(ink, 3.0pt))

  // ---- 坐标轴 ----
  ln((45, 32), (45, 958), stroke: st(ink, 1.8pt))
  ln((45, 955), (1220, 955), stroke: st(ink, 1.8pt))
  for (x, lab) in ((0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5")) {
    ln((px(x), 955), (px(x), 972), stroke: st(ink, 1.5pt))
    txt(px(x), 1008, lab, size: 15pt)
  }

  // ---- 图例 ----
  ln((1315, 468), (1385, 468), stroke: st(ink, 3.0pt))
  txt(1410, 468, [$y$], size: 17pt, anchor: "west")
  ln((1315, 562), (1385, 562), stroke: st(rgb("#8a8a8a"), 2.4pt))
  txt(1410, 562, [$y_("rep")$], size: 17pt, anchor: "west")
})
