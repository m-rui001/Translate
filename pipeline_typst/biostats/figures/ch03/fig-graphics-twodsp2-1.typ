// 图 3.27 —— 两个样本探针表达量的散点图（小半透明点版本，原图 600×600，ggplot 风格）
// 数据同图 3.26，但点更小、灰度更浅；高密度区域叠加成深色。
#import "/figures/_vec_common.typ": *
#let W = 600
#let H = 600
#let u = 8.5 / W
#let rnd(i, k) = {
  let s = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  s - calc.floor(s)
}
#let nrm(i, k) = {
  let u1 = calc.max(1e-6, rnd(i, k))
  let u2 = rnd(i, k + 0.5)
  calc.sqrt(-2 * calc.ln(u1)) * calc.cos(2 * calc.pi * u2)
}

#fig(W, H, u, P => {
  let px0 = 55
  let px1 = 540
  let py0 = 25
  let py1 = 520
  let x(v) = px0 + (v - 0.5) / 15.0 * (px1 - px0)
  let y(v) = py1 - (v - 0.5) / 15.0 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(5), x(10)), yg: (y(5), y(10), y(15)))
  for i in range(4200) {
    let xv = 0
    let yv = 0
    if calc.rem(i, 10) < 7 {
      xv = 6.0 + 2.4 * nrm(i, 1)
      yv = 6.6 + 2.7 * nrm(i, 2)
    } else {
      xv = 12.2 + 1.0 * nrm(i, 1)
      yv = 12.0 + 1.05 * nrm(i, 2)
    }
    yv += 0.28 * (xv - 6.0)
    if xv > 1.0 and xv < 14.6 and yv > 1.0 and yv < 14.6 {
      draw.circle(P(x(xv), y(yv)), radius: 1.9 * u, fill: rgb("#5A5A5A"), stroke: none)
    }
  }
  for v in (5, 10) { t(P, x(v), py1 + 16, str(v), size: 10pt, anchor: "center") }
  for v in (5, 10, 15) { t(P, px0 - 8, y(v), str(v), size: 10pt, anchor: "end") }
  t(P, 295, 560, "59 E4.5 (PE)", size: 12pt, anchor: "center")
  t(P, 20, 280, "92 E4.5 (FGF4-KO)", size: 12pt, anchor: "center", rot: 90deg)
}, size: 8pt)
