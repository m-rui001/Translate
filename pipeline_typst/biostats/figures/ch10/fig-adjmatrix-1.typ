#import "../_vec_common.typ": *
// 邻接矩阵热图（6×6）：深蓝=1，白=0
#fig(720, 640, 9 / 720, P => {
  draw.rect(P(0, 0), P(720, 640), fill: white, stroke: none)
  let x0 = 150
  let y0 = 40
  let s = 75
  let on = rgb("#00008b")
  let mat = (
    (0, 0, 1, 0, 0, 0),
    (0, 0, 1, 0, 0, 0),
    (1, 1, 0, 1, 0, 0),
    (0, 0, 1, 0, 1, 1),
    (0, 0, 1, 0, 0, 0),
    (0, 0, 1, 0, 0, 0),
  )
  for (i, row) in mat.enumerate() {
    for (j, v) in row.enumerate() {
      draw.rect(P(x0 + j * s, y0 + i * s), P(x0 + (j + 1) * s, y0 + (i + 1) * s), fill: if v == 1 { on } else { white },
        stroke: (paint: rgb("#444444"), thickness: 1pt))
    }
  }
  for i in range(6) {
    t(P, x0 - 15, y0 + (i + 0.5) * s + 5, str(i + 1), size: 13pt, anchor: "end")
    t(P, x0 + (i + 0.5) * s, y0 + 6 * s + 28, str(i + 1), size: 13pt, anchor: "center")
  }
  t(P, 650, 250, [值], size: 12pt)
  draw.rect(P(630, 285), P(670, 325), fill: white, stroke: (paint: rgb("#444444"), thickness: 1pt))
  t(P, 680, 310, [0], size: 11pt)
  draw.rect(P(630, 350), P(670, 390), fill: on, stroke: (paint: rgb("#444444"), thickness: 1pt))
  t(P, 680, 375, [1], size: 11pt)
})
