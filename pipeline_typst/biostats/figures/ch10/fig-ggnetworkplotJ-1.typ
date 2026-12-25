#import "../_vec_common.typ": *
// 凋落物样本网络：按 id 着色，形状区分 litter（圆=Litter1，三角=Litter2）
#fig(800, 640, 11.5 / 800, P => {
  draw.rect(P(0, 0), P(800, 640), fill: white, stroke: none)
  let cs = (rgb("#e57373"), rgb("#fb8c00"), rgb("#fdd835"), rgb("#9ccc65"), rgb("#26a69a"), rgb("#66bb6a"),
    rgb("#4dd0e1"), rgb("#42a5f5"), rgb("#5c6bc0"), rgb("#ab47bc"), rgb("#ec407a"), rgb("#f06292"))
  // 生成节点（位置与颜色固定参数）
  let pts = ()
  for k in range(150) {
    let x = 330 + 210 * calc.sin(k * 0.71) * calc.sin(k * 0.17) + 45 * calc.cos(k * 0.31)
    let y = 300 + 175 * calc.cos(k * 0.53) * calc.sin(k * 0.13) + 40 * calc.sin(k * 0.47)
    pts.push((x, y))
  }
  // 近邻连边
  for i in range(150) {
    for j in range(i + 1, 150) {
      let a = pts.at(i)
      let b = pts.at(j)
      let d = calc.sqrt((a.at(0) - b.at(0)) * (a.at(0) - b.at(0)) + (a.at(1) - b.at(1)) * (a.at(1) - b.at(1)))
      if d < 48 { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#9a9a9a"), thickness: 1.2pt)) }
    }
  }
  for (k, (x, y)) in pts.enumerate() {
    let c = cs.at(calc.rem(k * 5 + calc.floor(k / 12), 12))
    if calc.rem(k, 3) == 0 {
      draw.line(P(x, y - 6), P(x - 6, y + 5), P(x + 6, y + 5), closed: true, fill: c, stroke: none)
    } else {
      draw.circle(P(x, y), radius: 4pt, fill: c, stroke: none)
    }
  }
  // 图例：litter
  t(P, 660, 100, [litter], size: 10pt)
  draw.circle(P(668, 140), radius: 4pt, fill: black, stroke: none)
  t(P, 682, 146, [Litter1], size: 8pt)
  draw.line(P(662, 170), P(674, 170), P(668, 182), closed: true, fill: black, stroke: none)
  t(P, 682, 178, [Litter2], size: 8pt)
  // 图例：id
  t(P, 660, 235, [id], size: 10pt)
  for (i, (c, lab)) in ((cs.at(0), "F003"), (cs.at(1), "F004"), (cs.at(2), "F005"), (cs.at(3), "F006"), (cs.at(4), "F007"), (cs.at(5), "F008")).enumerate() {
    draw.circle(P(668, 275 + i * 22), radius: 4pt, fill: c, stroke: none)
    t(P, 682, 281 + i * 22, lab, size: 7.5pt)
  }
  for (i, (c, lab)) in ((cs.at(7), "M001"), (cs.at(8), "M002"), (cs.at(9), "M003"), (cs.at(10), "M004"), (cs.at(11), "M005"), (rgb("#4db6ac"), "M006")).enumerate() {
    draw.circle(P(725, 275 + i * 22), radius: 4pt, fill: c, stroke: none)
    t(P, 739, 281 + i * 22, lab, size: 7.5pt)
  }
})
