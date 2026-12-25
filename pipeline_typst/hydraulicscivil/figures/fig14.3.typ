// =====================================================================
// 图 14.3 —— 绕圆柱势流：流线（蓝）、等势线（黑）与质点轨迹（红）
// 原图：figures/fig14.3.png（631×347）
// 采用圆柱绕流解析解 ψ = U y (1 − a²/r²)、φ = U x (1 + a²/r²) 绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 631
#let H = 347
#let k = kit(W, H, wcm: 11.5)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 11.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#e00000")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 背景坐标轴示意（右上角）
  draw.line(P(580, 30), P(620, 30), stroke: st(ink, 1.2pt), mark: (end: "stealth", scale: 0.55, fill: ink))
  draw.line(P(580, 30), P(580, 70), stroke: st(ink, 1.2pt), mark: (end: "stealth", scale: 0.55, fill: ink))
  txt(625, 32, [$x$], size: 13pt)
  txt(580, 84, [$y$], size: 13pt)
  txt(28, 82, [$U_∞$], size: 14pt, fill: wblue)

  // 圆柱
  let cx = 390
  let cy = 165
  let a = 34
  draw.circle(P(cx, cy), radius: a * u, fill: white, stroke: st(ink, 1.8pt))

  // 均匀来流流线（蓝色）：ψ = U y (1 − a²/(x²+y²)) = const
  // 对给定 ψ0 解 y(x) 得到左右两支
  let xs = (-300, 230)
  for psi0 in (-150, -110, -70, -35, 0, 35, 70, 110, 150) {
    if psi0 == 0 {
      draw.line(P(20, cy), P(cx - a, cy), stroke: st(wblue, 1.5pt))
      draw.line(P(cx + a, cy), P(615, cy), stroke: st(wblue, 1.5pt))
    } else {
      let pts = ()
      for i in range(0, 41) {
        let xx = -300 + i * 530 / 40
        let r2 = xx * xx + 0
        // 迭代求 y： y(1 − a²/(xx²+y²)) = psi0/U，取 U=1
        let yy = psi0
        for it in range(0, 12) {
          let rr = xx * xx + yy * yy
          if rr < 1e-3 { rr = 1e-3 }
          let den = 1 - a * a / rr
          if calc.abs(den) < 0.03 { den = if den < 0 { -0.03 } else { 0.03 } }
          yy = psi0 / den
        }
        // 只取 |y| 不太大的支
        if calc.abs(yy) <= 190 {
          pts.push(P(cx + xx, cy + yy))
        }
      }
      if pts.len() > 1 {
        draw.line(..pts, stroke: st(wblue, 1.4pt))
      }
    }
  }

  // 等势线（黑色虚线）：φ = x (1 + a²/r²) = const
  for phi0 in (-160, -120, -80, -45, 45, 80, 120, 160) {
    let pts = ()
    for i in range(0, 61) {
      let tt = -1.45 + (i + 0.5) * 2.9 / 61
      let yy = 190 * tt
      let xx = phi0
      for it in range(0, 15) {
        let rr = xx * xx + yy * yy
        if rr < 1e-3 { rr = 1e-3 }
        xx = phi0 / (1 + a * a / rr)
      }
      pts.push(P(cx + xx, cy + yy))
    }
    if phi0 > 0 {
      draw.line(..pts, stroke: st(ink, 1.1pt, dash: (4pt, 3pt)))
    }
  }

  // 红色质点轨迹（绕过圆柱上方的一条流线）
  draw.catmull(
    P(25, 265), P(240, 260), P(300, 230), P(325, 180), P(340, 135),
    P(370, 105), P(400, 98), P(430, 105), P(455, 135), P(472, 180),
    P(492, 235), P(540, 265), P(610, 268),
    stroke: st(red, 2.0pt),
  )

  // 来流方向标注（左下蓝色箭头）
  arr((20, 300), (120, 300), col: wblue, t: 1.4pt, scale: 0.6)
})
