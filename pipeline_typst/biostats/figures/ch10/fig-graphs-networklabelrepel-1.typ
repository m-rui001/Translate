#import "../_vec_common.typ": *
// 国家间网络图（节点按国家着色，少数标签用连线引出）
#fig(960, 960, 12 / 960, P => {
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 中心节点 + 放射分支
  let cx = 330
  let cy = 470
  let cs = (rgb("#e57373"), rgb("#fb8c00"), rgb("#fdd835"), rgb("#9ccc65"), rgb("#26a69a"), rgb("#66bb6a"),
    rgb("#4dd0e1"), rgb("#42a5f5"), rgb("#5c6bc0"), rgb("#ab47bc"), rgb("#ec407a"), rgb("#f06292"))
  let nodes = ()
  for k in range(170) {
    let a = k * 0.618 * 6.283
    let r = 40 + 300 * (0.15 + 0.85 * calc.abs(calc.sin(k * 0.37)))
    let x = cx + r * calc.cos(a) + 60 * calc.sin(k * 0.7)
    let y = cy + r * calc.sin(a) * 1.25
    nodes.push((x, y))
  }
  for i in range(170) {
    for j in range(i + 1, 170) {
      let a = nodes.at(i)
      let b = nodes.at(j)
      let d = calc.sqrt((a.at(0) - b.at(0)) * (a.at(0) - b.at(0)) + (a.at(1) - b.at(1)) * (a.at(1) - b.at(1)))
      if d < 48 { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#777777"), thickness: 1pt)) }
    }
  }
  for (k, (x, y)) in nodes.enumerate() {
    let c = cs.at(calc.rem(k * 3 + calc.floor(k / 9), 12))
    // 大节点用圆，其余用小点
    if calc.rem(k, 4) == 0 { draw.circle(P(x, y), radius: 14pt, fill: c, stroke: none) }
    else { draw.circle(P(x, y), radius: 5pt, fill: c, stroke: none) }
  }
  // 标注框（带引线）
  let callout(x, y, tx, ty, s) = {
    draw.line(P(x, y), P(tx, ty), stroke: (paint: rgb("#777777"), thickness: 1.2pt))
    let w = s.len() * 6 + 10
    draw.rect(P(tx - w / 2, ty - 12), P(tx + w / 2, ty + 12), fill: white, stroke: (paint: rgb("#555555"), thickness: 1pt))
    t(P, tx, ty - 5, [#s], size: 8pt, anchor: "center")
  }
  callout(280, 200, 300, 95, "Mexico")
  callout(160, 330, 120, 250, "Uganda")
  callout(320, 560, 235, 590, "China")
  callout(300, 600, 220, 660, "China")
  // 国家图例（两列）
  let names1 = ("Australia", "Benin", "Brazil", "Cambodia", "Cameroon", "Canada", "China", "Cuba", "Cyprus", "France", "Guinea", "India", "Iran", "Italy", "Kenya", "Malawi")
  let names2 = ("Mexico", "Morocco", "Niger", "Nigeria", "Rwanda", "South Africa", "Spain", "Sweden", "Taiwan", "Thailand", "Uganda", "United States", "Venezuela", "Vietnam", "Zambia", "Zimbabwe")
  t(P, 750, 180, [国家], size: 11pt)
  for (i, s) in names1.enumerate() {
    let c = cs.at(calc.rem(i, 12))
    draw.circle(P(750, 215 + i * 26), radius: 5pt, fill: c, stroke: none)
    t(P, 762, 221 + i * 26, s, size: 8pt)
  }
  for (i, s) in names2.enumerate() {
    let c = cs.at(calc.rem(i + 3, 12))
    draw.circle(P(850, 215 + i * 26), radius: 5pt, fill: c, stroke: none)
    t(P, 862, 221 + i * 26, s, size: 8pt)
  }
})
