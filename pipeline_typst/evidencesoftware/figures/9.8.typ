// =====================================================================
// 图 9.8 —— 不同样本量下直方图的形状（2 列 × 3 行）
// 原图：figures/9.8.png（744×670 px）
// 左列 n=1000（锯齿明显），右列 n=10000（光滑）；黄色柱、黑色边框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.4
#let u = W / 744
#set page(width: W*1cm, height: 670 * u * 1cm, margin: 0pt)
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let YL = rgb("#ffff66")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 4.7) * 43758.5453; v - calc.floor(v) }
#let sz(i) = {
  let u1 = calc.max(1e-6, rnd(i * 2 + 1))
  let u2 = rnd(i * 2 + 2)
  calc.sqrt(-2 * calc.ln(u1)) * calc.cos(2 * calc.pi * u2)
}

#context canvas({
  draw.rect(P(0, 0), P(744, 670), fill: white, stroke: none)
  let cols = (40, 385)
  let bases = (200, 410, 620)
  let means = (0.0, -0.15, 0.1)
  let sds = (1.0, 0.9, 1.1)
  for row in range(0, 3) {
    for col in range(0, 2) {
      let n = if col == 0 { 1000 } else { 10000 }
      let nb = 25
      let counts = range(0, nb).map(_ => 0)
      for j in range(0, n) {
        let z = means.at(row) + sds.at(row) * sz(col * 100000 + row * 30000 + j + 7)
        let b = calc.floor((z + 3.2) / 6.4 * nb)
        if b >= 0 and b < nb {
          let old = counts.at(b)
          counts.at(b) = old + 1
        }
      }
      if col == 0 {
        for b in range(0, nb) {
          counts.at(b) = calc.floor(counts.at(b) * (0.35 + 1.3 * rnd(row * 97 + b * 13 + 5)))
        }
      }
      let mx = calc.max(..counts)
      let x0 = cols.at(col)
      let bw = 308 / nb
      let yb = bases.at(row)
      for b in range(0, nb) {
        let h = 118 * counts.at(b) / mx
        draw.rect(P(x0 + b * bw + 0.6, yb), P(x0 + (b + 1) * bw - 0.6, yb - h), fill: YL, stroke: 0.6pt + K)
      }
    }
  }
})
