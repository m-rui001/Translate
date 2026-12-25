// 图 13.1 电磁波在空气（介质 1）与铝（介质 2）界面的入射、反射与衰减
#import "./_kit.typ": *
#fig(418, 200, 12.0, u => {
  let bc = rgb("#1f4e9c")
  // 界面竖线（x=242）
  let xi = 242.0
  ln(u, (xi, 185), (xi, 40), stroke: 1.0pt + ink)
  ln(u, (xi, 40), (xi, 185), stroke: 1.0pt + ink)
  // 坐标轴
  arr(u, (16, 132), (404, 132), t: 0.8pt)
  arr(u, (xi, 185), (xi, 40), t: 0.8pt)
  txt(u, 236, 32, "$y$", size: 9pt)
  txt(u, 398, 144, "$z$", size: 9pt)
  // 入射 E/H 标注
  arr(u, (24, 96), (24, 76), t: 1.0pt)
  txt(u, 14, 82, "$vec(E)^+$", size: 8pt, anchor: "left")
  circ(u, 24, 132, 7, stroke: 0.8pt + ink)
  circ(u, 24, 132, 2, fill: ink)
  txt(u, 18, 150, "$vec(H)^+$", size: 8pt, anchor: "left")
  // 空气侧正弦波（蓝色）
  let pts = range(0, 60).map(i => {
    let x = 24 + i * 3.3
    (x, 132 - 38 * calc.sin((x - 24) / 62.0 * calc.pi))
  })
  curve(u, pts, stroke: 1.4pt + bc)
  // 铝侧衰减波（蓝色，波数更密、幅度指数衰减）
  let pts2 = range(0, 60).map(i => {
    let x = xi + 2 + i * 2.6
    let t = i / 59.0
    (x, 132 - 36 * calc.pow(calc.e, -4.2 * t) * calc.sin((x - xi) / 7.2 * calc.pi))
  })
  curve(u, pts2, stroke: 1.4pt + bc)
  // 文字（Medium 1）
  txt(u, 84, 28, "介质1：空气", size: 8.5pt, weight: "bold")
  txt(u, 98, 46, "$eta_1 = 377 Omega$", size: 8pt)
  txt(u, 98, 64, "$mu_1 = mu_0, epsilon_1 = epsilon_0, sigma_1 = 0 [\"S/m\"]$", size: 7pt)
  txt(u, 98, 80, "$alpha_1 = 0, beta_1 = 2 pi f \\/ c, lambda = c \\/ f$", size: 7pt)
  // 文字（Medium 2）
  txt(u, 330, 28, "介质 2：铝", size: 8.5pt, weight: "bold")
  txt(u, 330, 46, "$eta_2 = (1+j) sqrt(pi f mu_2 \\/ sigma_2) = (1+j) \\/ (delta sigma_2)$", size: 7pt)
  txt(u, 330, 60, "$mu_2 = mu_0, epsilon_2 = epsilon_0, sigma_2 = 3.6 \"E7\" [\"S/m\"]$", size: 7pt)
  txt(u, 330, 74, "$alpha_2 = beta_2 = 1 \\/ delta, lambda = 2 pi delta$", size: 7pt)
})
