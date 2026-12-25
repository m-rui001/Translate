// 图 4.x —— 自助法样本中位数的分布（原图 640×400，ggplot 风格）
// 紫红色柱；x 轴为自助样本中位数（约 2–15），y=count；近似对称钟形，中心约 7.5。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 400
#let u = 8.5 / W
#let rnd(i) = {
  let s = calc.sin(i * 12.9898) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 68
  let px1 = 610
  let py0 = 22
  let py1 = 340
  let x(v) = px0 + (v - 1.5) / 14.5 * (px1 - px0)
  let y(v) = py1 - v / 330 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(5), x(10), x(15)), yg: (y(0), y(100), y(200), y(300)))
  for k in range(90) {
    let v = 1.8 + k * 0.15
    let h = 315 * calc.exp(-0.5 * calc.pow((v - 7.6) / 1.85, 2)) * (0.9 + 0.2 * rnd(k))
    if h > 2 {
      box(P, x(v), y(h), x(v + 0.15) - 0.4, y(0), fill: rgb("#A020F0"), paint: none)
    }
  }
  for v in (5, 10, 15) { t(P, x(v), py1 + 16, str(v), size: 9.5pt, anchor: "center") }
  for v in (0, 100, 200, 300) { t(P, px0 - 8, y(v), str(v), size: 8.5pt, anchor: "end") }
  t(P, 350, 378, "median", size: 10pt, anchor: "center")
  t(P, 18, 180, "计数", size: 10pt, anchor: "center", rot: 90deg)
}, size: 8pt)
