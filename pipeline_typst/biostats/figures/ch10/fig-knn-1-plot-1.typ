#import "../_vec_common.typ": *
// kNN 网络（圆形布局）：节点按样本类型着色，少数边区分 mixed / pure
#fig(640, 480, 11.5 / 640, P => {
  draw.rect(P(0, 0), P(640, 480), fill: white, stroke: none)
  let teal = rgb("#2bb6b0")
  let salmon = rgb("#ef7a72")
  let pts = ()
  // 圆内确定性散点
  for k in range(150) {
    let r = 150 * calc.sqrt((k + 0.5) / 150)
    let a = k * 2.39996
    pts.push((200 + r * calc.cos(a), 240 + r * calc.sin(a), if calc.rem(k, 3) == 0 { salmon } else { teal }))
  }
  // 少数边
  for i in range(150) {
    for j in range(i + 1, 150) {
      let a = pts.at(i)
      let b = pts.at(j)
      let d = calc.sqrt((a.at(0) - b.at(0)) * (a.at(0) - b.at(0)) + (a.at(1) - b.at(1)) * (a.at(1) - b.at(1)))
      if d < 30 and calc.rem(i * 3 + j, 17) == 0 {
        let same = a.at(2) == b.at(2)
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#333333"), thickness: 1.3pt, dash: if same { "solid" } else { "dotted" }))
      }
    }
  }
  for (x, y, c) in pts { draw.circle(P(x, y), radius: 4.2pt, fill: c, stroke: none) }
  // 图例
  t(P, 430, 160, [edgetype], size: 10pt)
  draw.line(P(430, 200), P(460, 200), stroke: (paint: rgb("#333333"), thickness: 1.3pt, dash: "dotted"))
  t(P, 470, 206, [mixed], size: 8pt)
  draw.line(P(430, 235), P(460, 235), stroke: (paint: rgb("#333333"), thickness: 1.3pt))
  t(P, 470, 241, [pure], size: 8pt)
  t(P, 430, 310, [sampletype], size: 10pt)
  draw.circle(P(436, 350), radius: 4.5pt, fill: salmon, stroke: none)
  t(P, 450, 356, [Litter1], size: 8pt)
  draw.circle(P(436, 385), radius: 4.5pt, fill: teal, stroke: none)
  t(P, 450, 391, [Litter2], size: 8pt)
})
