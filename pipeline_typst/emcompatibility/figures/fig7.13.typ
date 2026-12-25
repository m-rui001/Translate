// 图 7.13 有耗传输线上的衰减振荡波形与指数包络
#import "./_kit.typ": *
#fig(432, 252, 10.5, u => {
  let ox = 62.0
  let oy = 130.0
  // 纵轴与横轴
  ln(u, (ox, 30), (ox, 218), stroke: 0.7pt + ink)
  ln(u, (ox, oy), (390, oy), stroke: 0.7pt + ink)
  // 纵轴刻度 -1 ~ 1.2
  let yp(v) = oy - v * 70.0
  for v in (-1.0, -0.8, -0.6, -0.4, -0.2, 0.0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2) {
    ln(u, (ox - 3, yp(v)), (ox, yp(v)), stroke: 0.5pt + ink)
    let lab = if v == 0.0 { "0" } else { str(v) }
    txt(u, ox - 8, yp(v), lab, size: 5.8pt, anchor: "right")
    if v != 0.0 { ln(u, (ox, yp(v)), (390, yp(v)), stroke: 0.3pt + rgb("#e4e4e4")) }
  }
  txt(u, 14, 120, "振幅A [V]", size: 7.5pt, angle: 90deg)
  txt(u, 228, 232, "职位 $z$ [m]", size: 7.5pt)
  // 衰减正弦曲线
  let pts = range(0, 200).map(i => {
    let x = ox + 2 + i * 1.9
    let t = (x - ox) / 62.0
    let env = calc.pow(calc.e, -0.17 * t)
    (x, yp(env * calc.sin(2 * calc.pi * t)))
  })
  curve(u, pts, stroke: 1.0pt + blue)
  // 指数包络（上下虚线）
  let up = range(0, 100).map(i => {
    let x = ox + 2 + i * 3.8
    let t = (x - ox) / 62.0
    (x, yp(calc.pow(calc.e, -0.17 * t) * 1.0))
  })
  curve(u, up, stroke: 0.7pt + dgray, dash: (4pt, 3pt))
  let dn = range(0, 100).map(i => {
    let x = ox + 2 + i * 3.8
    let t = (x - ox) / 62.0
    (x, yp(-calc.pow(calc.e, -0.17 * t)))
  })
  curve(u, dn, stroke: 0.7pt + dgray, dash: (4pt, 3pt))
  // 包络公式
  txt(u, 165, 75, [$e^(-alpha z)$], size: 8pt)
})
