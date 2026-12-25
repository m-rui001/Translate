#import "../_vec_common.typ": *
// 核 MDS 三维散点（含中心十字线）
#fig(640, 720, 10 / 640, P => {
  let st = (paint: rgb("#404040"), thickness: 0.8pt)
  draw.line(P(120, 130), P(420, 60), P(600, 230), P(340, 340), closed: true, stroke: st)
  draw.line(P(120, 130), P(140, 520), P(350, 640), P(420, 60), stroke: st)
  draw.line(P(350, 640), P(590, 510), P(600, 230), stroke: st)
  draw.line(P(340, 340), P(330, 600), P(350, 640), stroke: st)
  // 中心参考线
  draw.line(P(180, 470), P(520, 290), stroke: (paint: rgb("#606060"), thickness: 0.6pt))
  draw.line(P(300, 145), P(360, 560), stroke: (paint: rgb("#606060"), thickness: 0.6pt))
  let cs = (rgb("#e41a1c"), rgb("#377eb8"), rgb("#4daf4a"), rgb("#ff7f00"), rgb("#984ea3"), rgb("#f2d21a"))
  for k in range(480) {
    let x = 395 + 105 * calc.sin(k * 0.67) * calc.sin(k * 0.11) + 28 * calc.cos(k * 0.83)
    let y = 315 + 110 * calc.cos(k * 0.51) * calc.sin(k * 0.19) - 22 * calc.sin(k * 0.31)
    let c = cs.at(calc.rem(k + calc.floor(k / 6), 6))
    draw.circle(P(x, y), radius: 2.0pt, fill: c, stroke: none)
  }
  t(P, 560, 400, [Axis k3], size: 8pt, anchor: "center", rot: 62deg)
  t(P, 95, 230, [Axis k1], size: 8pt, anchor: "center", rot: -88deg)
  t(P, 320, 690, [Axis k2], size: 8pt, anchor: "center")
  for (i, s) in ([2e-04], [1e-04], [0e+00], [-1e-04], [-2e-04]).enumerate() {
    t(P, 105, 520 - i * 24, s, size: 5pt, anchor: "end")
  }
  for (i, s) in ([0.000], [0.002], [0.004], [0.006], [0.008], [0.010]).enumerate() {
    t(P, 190 + i * 45, 660 - i * 18, s, size: 4.6pt, anchor: "center", rot: 60deg)
  }
  for (i, s) in ([5e-04], [0e+00], [-5e-04], [-1e-04]).enumerate() {
    t(P, 600 + i * 6, 360 - i * 44, s, size: 4.8pt, anchor: "start", rot: -60deg)
  }
})
