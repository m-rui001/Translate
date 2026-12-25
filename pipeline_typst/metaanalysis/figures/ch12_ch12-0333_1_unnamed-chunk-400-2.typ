// ============================================================
// 图 12.17（b）MCMC 后验密度图：d.ind.wlc (mcmc2) 的核密度曲线
// 原图：ch12_ch12-0333_1_unnamed-chunk-400-2.png（1152×960）
// 下方为 10000 个后验样本的 rug 分布。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1152
#let H = 960
#let k = kit(W, H, wcm: 12.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453))

// 映射：x 0.6→174, 0.8→400, 1.0→625, 1.2→852；y 0→738, 4→190
#let px(x) = 625 + (x - 1.0) * 1128
#let py(d) = 738 - d * 137

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(612, 82, [Density of d.ind.wlc (mcmc2)], size: 15pt, weight: "bold")
  draw.rect(P(157, 157), P(1072, 760), fill: none, stroke: st(ink, 1.1pt))

  // ---- 正态核密度曲线（均值 0.987，标准差 0.095） ----
  let curve = range(0, 200).map(i => {
    let x = 0.59 + i * 0.77 / 199
    let d = 4.2 * calc.exp(-((x - 0.972) * (x - 0.972)) / (2 * 0.098 * 0.098))
    (px(x), py(d))
  })
  draw.line(..curve.map(q => P(q.at(0), q.at(1))), stroke: st(ink, 1.6pt))

  // ---- rug 刻度（100 个样本） ----
  for i in range(0, 100) {
    // Box-Muller 近似正态样本
    let u = 0.001 + 0.998 * rnd(i + 1, 1)
    let x = 0.975 + 0.10 * calc.sqrt(-2 * calc.ln(u)) * (if calc.rem(i, 2) == 0 { 1 } else { -1 }) * rnd(i + 51, 3) * 1.8
    if x > 0.72 and x < 1.30 {
      ln((px(x), 742), (px(x), 757), stroke: st(ink, 0.8pt))
    }
  }

  // ---- 坐标刻度 ----
  for (x, lab) in ((0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0"), (1.2, "1.2"), (1.4, "1.4")) {
    ln((px(x), 760), (px(x), 776), stroke: st(ink, 1.1pt))
    txt(px(x), 800, lab, size: 15pt)
  }
  for (d, lab) in ((0, "0"), (1, "1"), (2, "2"), (3, "3"), (4, "4")) {
    ln((140, py(d)), (157, py(d)), stroke: st(ink, 1.1pt))
    txt(124, py(d), lab, size: 14pt, angle: -90deg)
  }
  txt(620, 915, [N = 10000    Bandwidth = 0.01182], size: 15pt)
})
