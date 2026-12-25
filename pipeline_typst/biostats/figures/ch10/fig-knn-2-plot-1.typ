#import "../_vec_common.typ": *
// 第二组 kNN 网络：不规则布局，实线 pure 与虚线 mixed 边
#fig(720, 480, 11.5 / 720, P => {
  draw.rect(P(0, 0), P(720, 480), fill: white, stroke: none)
  let teal = rgb("#2bb6b0")
  let salmon = rgb("#ef7a72")
  let pts = ()
  for k in range(150) {
    let x = 285 + 190 * calc.sin(k * 0.71) * calc.sin(k * 0.17) + 40 * calc.cos(k * 0.31)
    let y = 240 + 160 * calc.cos(k * 0.53) * calc.sin(k * 0.13) + 35 * calc.sin(k * 0.47)
    pts.push((x, y, if calc.rem(k * 7 + calc.floor(k / 5), 3) == 0 { salmon } else { teal }))
  }
  for i in range(150) {
    for j in range(i + 1, 150) {
      let a = pts.at(i)
      let b = pts.at(j)
      let d = calc.sqrt((a.at(0) - b.at(0)) * (a.at(0) - b.at(0)) + (a.at(1) - b.at(1)) * (a.at(1) - b.at(1)))
      if d < 42 and calc.rem(i * 5 + j * 3, 7) < 2 {
        let same = a.at(2) == b.at(2)
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#222222"), thickness: 1.4pt, dash: if same { "solid" } else { "dotted" }))
      }
    }
  }
  for (x, y, c) in pts { draw.circle(P(x, y), radius: 4.2pt, fill: c, stroke: none) }
  t(P, 560, 150, [edgetype], size: 10pt)
  draw.line(P(560, 190), P(590, 190), stroke: (paint: rgb("#222222"), thickness: 1.4pt, dash: "dotted"))
  t(P, 600, 196, [mixed], size: 8pt)
  draw.line(P(560, 225), P(590, 225), stroke: (paint: rgb("#222222"), thickness: 1.4pt))
  t(P, 600, 231, [pure], size: 8pt)
  t(P, 560, 300, [sampletype], size: 10pt)
  draw.circle(P(566, 340), radius: 4.5pt, fill: salmon, stroke: none)
  t(P, 580, 346, [Litter1], size: 8pt)
  draw.circle(P(566, 375), radius: 4.5pt, fill: teal, stroke: none)
  t(P, 580, 381, [Litter2], size: 8pt)
})
