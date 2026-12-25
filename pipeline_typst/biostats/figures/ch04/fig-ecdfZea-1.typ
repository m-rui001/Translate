// 图 4.x —— 玉米样本表达值的直方图（原图 640×320，ggplot 风格）
// 紫红色柱；x=数值（-1..4），y=count（0..80）；左偏单峰，峰值在 1.3 附近。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 320
#let u = 8.5 / W
#let rnd(i) = {
  let s = calc.sin(i * 12.9898) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 82
  let px1 = 618
  let py0 = 20
  let py1 = 268
  let x(v) = px0 + (v + 1.5) / 5.8 * (px1 - px0)
  let y(v) = py1 - v / 88 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(-1), x(0), x(1), x(2), x(3), x(4)), yg: (y(0), y(20), y(40), y(60), y(80)))
  for k in range(90) {
    let v = -1.4 + k * 0.06
    let h = 80 * calc.exp(-0.5 * calc.pow((v - 1.35) / 0.82, 2)) * (0.88 + 0.24 * rnd(k))
    if h > 2 {
      box(P, x(v), y(h), x(v + 0.06) - 0.35, y(0), fill: rgb("#A020F0"), paint: none)
    }
  }
  for v in (-1, 0, 1, 2, 3, 4) { t(P, x(v), py1 + 16, str(v), size: 9pt, anchor: "center") }
  for v in (0, 20, 40, 60, 80) { t(P, px0 - 8, y(v), str(v), size: 8.5pt, anchor: "end") }
  t(P, 350, 302, "数值", size: 11pt, anchor: "center")
  t(P, 20, 145, "计数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
