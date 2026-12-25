// 图 3.38 —— ggplot2 默认色相的饼图（原图 640×480，ggplot 风格）
// 8 个等大小扇区，按 ggplot2 默认 8 色 hue 调色板着色；右侧图例 U = 1..8。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 480
#let u = 8.5 / W

#let cols = (rgb("#F8766D"), rgb("#CD9600"), rgb("#7CAE00"), rgb("#00BE67"), rgb("#00BFC4"), rgb("#00A9FF"), rgb("#C77CFF"), rgb("#FF61CC"))

#let wedge(P, cx, cy, r, a0, a1, fill) = {
  let pts = ()
  for k in range(13) {
    let a = (a0 + (a1 - a0) * k / 12) * calc.pi / 180
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  pts.push((cx, cy))
  ln(P, pts, closed: true, fill: fill, paint: none)
}

#fig(W, H, u, P => {
  let cx = 235
  let cy = 235
  let R = 155
  // 8 个扇区：从顶部开始逆时针排列 1..8
  for i in range(8) {
    let center = -90 - i * 45
    wedge(P, cx, cy, R, center - 22.5, center + 22.5, cols.at(i))
  }
  // 图例
  let lx = 495
  let ly = 105
  t(P, lx + 28, ly - 30, "U", size: 12pt, anchor: "center")
  for i in range(8) {
    let yy = ly + i * 34
    box(P, lx + 8, yy, lx + 36, yy + 24, fill: cols.at(i), paint: none)
    t(P, lx + 48, yy + 15, str(i + 1), size: 9pt, anchor: "start")
  }
}, size: 8pt)
