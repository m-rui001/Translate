#import "../_vec_common.typ": *
// NMDS 碎石图：各维度 stress 值（箱线图形式）
#fig(640, 640, 10 / 640, P => {
  gpanel(P, 60, 30, 550, 540, xg: (125, 250, 375, 500), yg: (70, 230, 390, 550))
  // 四个箱线图（近似水平线与离群点）
  let rows = ((0.27, 60, 100, 78), (0.02, 120, 280, 205), (0.008, 240, 430, 360), (0.0, 360, 540, 470))
  for (i, (v, xa, xb, xm)) in rows.enumerate() {
    let y = 535 - v * 1500
    draw.rect(P(xa, y - 8), P(xb, y + 8), fill: rgb("#d0d0d0"), stroke: (paint: black, thickness: 1pt))
    draw.line(P(xa, y), P(xb, y), stroke: (paint: black, thickness: 1.6pt))
    draw.circle(P(xm, y), radius: 3pt, fill: black, stroke: none)
  }
  draw.circle(P(100, 55), radius: 3pt, fill: black, stroke: none)
  for (i, s) in ([1], [2], [3], [4]).enumerate() { t(P, 125 + i * 125, 560, s, size: 8pt, anchor: "center") }
  t(P, 305, 615, [dimensions], size: 10pt, anchor: "center")
  t(P, 22, 300, [值], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((70, [0.2]), (230, [0.1]), (500, [0.0])) { t(P, 52, y, s, size: 8pt, anchor: "end") }
})
