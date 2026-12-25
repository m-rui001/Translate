// 图 3.44 —— ν 维单位球体积 Ω(1, ν) 随维数 ν 的变化（原图 640×400，ggplot 风格）
// 黑色曲线在 ν≈5 处达到峰值约 5.3，之后逐渐下降；面板中叠加公式标注。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 400
#let u = 8.5 / W

// Γ 函数近似（Lanczos）用于计算 Ω(ρ=1, ν) = π^(ν/2) / Γ(ν/2+1)
#let gammaf(z) = {
  let g = 7.0
  let p = (
    0.99999999999980993, 676.5203681218851, -1259.1392167224028, 771.32342877765313,
    -176.61502916214059, 12.507343278686905, -0.13857109526572012, 9.9843695780195716e-6,
    1.5056327351493116e-7,
  )
  if z < 0.5 { calc.pi / (calc.sin(calc.pi * z) * gammaf(1 - z)) }
  else {
    let zz = z - 1
    let xx = p.at(0)
    for i in range(1, 9) { xx += p.at(i) / (zz + i) }
    let tt = zz + g + 0.5
    calc.sqrt(2 * calc.pi) * calc.pow(tt, zz + 0.5) * calc.exp(-tt) * xx
  }
}
#let omega(nu) = calc.pow(calc.pi, nu / 2) / gammaf(nu / 2 + 1)

#fig(W, H, u, P => {
  let px0 = 55
  let px1 = 625
  let py0 = 16
  let py1 = 345
  let x(v) = 72 + (v - 1) / 14.5 * 530
  let y(v) = 330 - (v - 0.3) / 5.4 * 300
  gpanel(P, px0, py0, px1, py1, xg: (x(4), x(8), x(12)), yg: (y(1), y(2), y(3), y(4), y(5)))
  // 曲线 ν 从 0.6 到 15
  let pts = ()
  for k in range(120) {
    let nu = 0.6 + k * (15 - 0.6) / 119
    pts.push((x(nu), y(omega(nu))))
  }
  ln(P, pts, paint: black, sw: 1.8pt)
  for (v, lab) in ((4, "4"), (8, "8"), (12, "12")) {
    t(P, x(v), py1 + 18, lab, size: 9pt, anchor: "center")
  }
  for (v, lab) in ((1, "1"), (2, "2"), (3, "3"), (4, "4"), (5, "5")) {
    t(P, px0 - 8, y(v), lab, size: 9pt, anchor: "end")
  }
  t(P, 360, 388, "ν", size: 12pt, anchor: "center", style: "italic")
  t(P, 24, 170, "Ω", size: 12pt, anchor: "center", rot: 90deg)
  // 公式标注
  draw.content(P(430, 195), anchor: "center", text(size: 15pt, font: ("Times New Roman", "Noto Serif SC"))[$Omega(rho, nu) = frac(pi^(nu \/ 2) rho^nu, Gamma(nu \/ 2 + 1))$])
}, size: 8pt)
