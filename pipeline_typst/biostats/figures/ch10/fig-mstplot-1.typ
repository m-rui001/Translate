#import "../_vec_common.typ": *
// 凋落物样本 MST：Litter1 圆点 / Litter2 三角，颜色按 id 区分
#fig(640, 720, 10 / 640, P => {
  draw.rect(P(0, 0), P(640, 470), fill: rgb("#ebebeb"), stroke: none)
  let cs = (rgb("#d95f5f"), rgb("#f0a030"), rgb("#c9c04a"), rgb("#9a9a4a"), rgb("#5ec9a0"), rgb("#4a9a4a"),
    rgb("#3fc4d0"), rgb("#6a9fe0"), rgb("#e07ac0"))
  // 三条主要树枝：左上→中心、右上→中心、下方→中心
  let branches = (
    ((40, 110), (300, 250), 16), ((590, 80), (310, 240), 16), ((340, 450), (300, 270), 14),
    ((300, 250), (190, 330), 7), ((300, 250), (460, 330), 8), ((300, 250), (360, 120), 6),
  )
  let nodes = ()
  for (bi, (a, b, n)) in branches.enumerate() {
    for k in range(n) {
      let q = (k + 0.5) / n
      let x = a.at(0) + (b.at(0) - a.at(0)) * q + 14 * calc.sin(k * 1.3 + bi)
      let y = a.at(1) + (b.at(1) - a.at(1)) * q + 8 * calc.cos(k * 1.7 + bi)
      nodes.push((x, y, calc.rem(k + bi * 3, 9), calc.rem(k + bi, 2) == 0))
    }
  }
  for k in range(nodes.len() - 1) {
    let a = nodes.at(k)
    let b = nodes.at(k + 1)
    let d = calc.sqrt((a.at(0) - b.at(0)) * (a.at(0) - b.at(0)) + (a.at(1) - b.at(1)) * (a.at(1) - b.at(1)))
    if d < 70 { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#9a9a9a"), thickness: 1pt)) }
  }
  for (x, y, ci, isTri) in nodes {
    let c = cs.at(ci)
    // 每个节点旁一个小三角/圆点
    if isTri {
      draw.line(P(x, y - 6), P(x - 5, y + 4), P(x + 5, y + 4), closed: true, fill: cs.at(calc.rem(ci + 3, 9)), stroke: none)
    } else {
      draw.circle(P(x, y), radius: 3.6pt, fill: c, stroke: none)
    }
  }
  // 图例（底部两行）
  draw.circle(P(40, 500), radius: 4pt, fill: rgb("#444444"), stroke: none)
  t(P, 52, 506, [Litter1], size: 8pt)
  draw.line(P(120, 494), P(130, 494), P(125, 506), closed: true, fill: rgb("#444444"), stroke: none)
  t(P, 138, 506, [Litter2], size: 8pt)
  t(P, 320, 530, [id], size: 9pt)
  let labs = ("F003", "F004", "F005", "F006", "F007", "F008", "M001", "M002", "M003")
  for (i, s) in labs.enumerate() {
    let x = 380 + calc.rem(i, 3) * 80
    let y = 490 + calc.floor(i / 3) * 28
    draw.circle(P(x, y), radius: 4pt, fill: cs.at(i), stroke: none)
    t(P, x + 10, y + 5, s, size: 8pt)
  }
})
