// 图 4.x —— 四核苷酸频率的直方图（原图 560×480，ggplot 风格）
// 紫红色柱；x=quadwts（300–360），y=count（0–200）；在 308 与 346 处双峰，中间还有两个小峰。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 480
#let u = 8 / W
#let rnd(i) = {
  let s = calc.sin(i * 12.9898) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 70
  let px1 = 530
  let py0 = 25
  let py1 = 410
  let x(v) = px0 + (v - 294) / 70 * (px1 - px0)
  let y(v) = py1 - v / 225 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(300), x(320), x(340), x(360)), yg: (y(0), y(50), y(100), y(150), y(200)))
  for k in range(140) {
    let v = 295 + k * 0.5
    let h = 212 * calc.exp(-0.5 * calc.pow((v - 307.5) / 3.2, 2)) + 205 * calc.exp(-0.5 * calc.pow((v - 346.0) / 3.2, 2)) + 88 * calc.exp(-0.5 * calc.pow((v - 323.0) / 2.2, 2)) + 88 * calc.exp(-0.5 * calc.pow((v - 331.0) / 2.2, 2)) + 40 * calc.exp(-0.5 * calc.pow((v - 327.0) / 1.8, 2)) + 18 * calc.exp(-0.5 * calc.pow((v - 299.0) / 1.5, 2)) + 14 * calc.exp(-0.5 * calc.pow((v - 356.0) / 1.5, 2))
    h *= 0.86 + 0.28 * rnd(k)
    if h > 3 {
      box(P, x(v), y(h), x(v + 0.5) - 0.45, y(0), fill: rgb("#A020F0"), paint: none)
    }
  }
  for v in (300, 320, 340, 360) { t(P, x(v), py1 + 16, str(v), size: 9.5pt, anchor: "center") }
  for v in (0, 50, 100, 150, 200) { t(P, px0 - 8, y(v), str(v), size: 8.5pt, anchor: "end") }
  t(P, 300, 455, "quadwts", size: 11pt, anchor: "center")
  t(P, 20, 215, "计数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
