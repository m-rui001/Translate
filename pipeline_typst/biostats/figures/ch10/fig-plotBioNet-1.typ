#import "../_vec_common.typ": *
// 生物网络：环形分布的基因节点（红/绿/蓝），灰色边与节点标签
#fig(1280, 1280, 12 / 1280, P => {
  draw.rect(P(0, 0), P(1280, 1280), fill: white, stroke: none)
  // 节点按极坐标分布（带径向扰动）
  let n = 58
  let pts = ()
  for k in range(n) {
    let a = k * 2.39996
    let r = 360 * calc.sqrt((k + 0.5) / n) + 40
    let x = 640 + r * calc.cos(a)
    let y = 640 + r * calc.sin(a)
    pts.push((x, y))
  }
  let cs = (rgb("#e05a5a"), rgb("#6fc06f"), rgb("#6f8fe0"))
  // 连边：近邻
  for i in range(n) {
    for j in range(i + 1, n) {
      let a = pts.at(i)
      let b = pts.at(j)
      let d = calc.sqrt((a.at(0) - b.at(0)) * (a.at(0) - b.at(0)) + (a.at(1) - b.at(1)) * (a.at(1) - b.at(1)))
      if d < 220 and calc.rem(i * 3 + j * 5, 4) < 2 {
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#b0b0b0"), thickness: 1pt))
      }
    }
  }
  let labs = ("B1", "A1", "D1", "D2", "C1", "C2", "B2", "A2", "E1", "E2", "F1", "F2", "B3", "A3", "D3", "C3",
    "C4", "D4", "E3", "E4", "B4", "A4", "F3", "F4", "D5", "C5", "C6", "B5", "A5", "A6")
  for (k, (x, y)) in pts.enumerate() {
    let c = cs.at(calc.rem(k + calc.floor(k / 5), 3))
    draw.circle(P(x, y), radius: 15pt, fill: c.transparentize(30%), stroke: (paint: rgb("#222222"), thickness: 1pt))
    t(P, x, y - 5, labs.at(calc.rem(k, labs.len())), size: 7pt, anchor: "center")
  }
})
