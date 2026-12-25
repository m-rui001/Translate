#import "../_vec_common.typ": *
// 核 MDS 三维散点（Axis k1 / k2 / k3）
#fig(640, 720, 10 / 640, P => {
  let st = (paint: rgb("#404040"), thickness: 0.8pt)
  // 立方体线框
  draw.line(P(120, 160), P(420, 80), P(600, 250), P(340, 360), closed: true, stroke: st)
  draw.line(P(120, 160), P(140, 530), P(350, 640), P(420, 80), stroke: st)
  draw.line(P(350, 640), P(590, 510), P(600, 250), stroke: st)
  draw.line(P(340, 360), P(330, 600), P(350, 640), stroke: st)
  // 底部网格
  for k in range(6) {
    let q = k / 5
    draw.line(P(140 + 210 * q, 530 + 110 * q), P(420 + 170 * q, 360 + 150 * q), stroke: (paint: rgb("#d0d0d0"), thickness: 0.5pt))
    draw.line(P(140 + 40 * q, 530 - 40 * q), P(350 + 240 * q, 640 - 130 * q), stroke: (paint: rgb("#d0d0d0"), thickness: 0.5pt))
  }
  let cs = (rgb("#e41a1c"), rgb("#377eb8"), rgb("#4daf4a"), rgb("#ff7f00"), rgb("#984ea3"), rgb("#f2d21a"))
  // 中心点云
  for k in range(420) {
    let x = 320 + 110 * calc.sin(k * 0.71) * calc.sin(k * 0.13) + 30 * calc.cos(k * 0.9)
    let y = 330 + 120 * calc.cos(k * 0.53) * calc.sin(k * 0.17) - 25 * calc.sin(k * 0.37)
    let c = cs.at(calc.rem(k + calc.floor(k / 7), 6))
    draw.circle(P(x, y), radius: 2.0pt, fill: c, stroke: none)
  }
  // 轴名与刻度
  t(P, 250, 690, [Axis k1], size: 8pt, anchor: "center")
  t(P, 590, 415, [Axis k2], size: 8pt, anchor: "center", rot: 62deg)
  t(P, 85, 300, [Axis k3], size: 8pt, anchor: "center", rot: -90deg)
  for (i, s) in ([-5e-04], [-4e-04], [-2e-04], [0e+00], [2e-04], [4e-04]).enumerate() {
    t(P, 70, 470 - i * 22, s, size: 5pt, anchor: "end")
  }
  for (i, s) in ([0.0004], [0.0002], [0.0000], [-0.0002], [-0.0004]).enumerate() {
    t(P, 300 + i * 55, 665 - i * 16, s, size: 5pt, anchor: "center", rot: 60deg)
  }
  for (i, s) in ([4e-04], [2e-04], [0e+00], [-2e-04], [-4e-04]).enumerate() {
    t(P, 610 + i * 2, 295 - i * 30, s, size: 5pt, anchor: "start")
  }
})
