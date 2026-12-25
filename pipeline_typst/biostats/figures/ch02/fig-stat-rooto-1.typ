// 图 2.x —— 统计量的平方根频数柱状图（原图 640×640，base R 风格）
// 绿色柱表示 sqrt(频数)，中间柱略低于 0；柱顶叠加红色点并由红线相连。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 640
#let u = 8.5 / W
#let g = rgb("#4C9A00")
#let red = rgb("#E02020")

#fig(W, H, u, P => {
  let y0 = 445 // y=0 基线
  let sy = 39.67 // 每单位 sqrt(频数) 的像素高
  let x0 = 130
  seg(P, x0, y0, 575, y0, sw: 0.9pt)
  seg(P, x0, y0, x0, 190, sw: 0.9pt)
  // 三根柱：值 7.8、5.4（向下延伸到 -0.35）、2.65
  let hs = (7.8, 5.4, 2.65)
  let xc = (228.5, 351.5, 474.5)
  for k in range(3) {
    box(P, xc.at(k) - 47.5, y0 - hs.at(k) * sy, xc.at(k) + 47.5, y0, fill: g, paint: black, sw: 0.9pt)
  }
  // 中间柱向下延伸的小段（负值）
  let xb0 = xc.at(1) - 47.5
  let xb1 = xc.at(1) + 47.5
  seg(P, xb0, y0, xb0, y0 + 14, sw: 0.9pt)
  seg(P, xb1, y0, xb1, y0 + 14, sw: 0.9pt)
  seg(P, xb0, y0 + 14, xb1, y0 + 14, sw: 0.9pt)
  // 红色点与连线
  let pts = ()
  for k in range(3) {
    let yy = y0 - hs.at(k) * sy
    pts.push((xc.at(k), yy))
    cr(P, xc.at(k), yy, 6.5 * u, fill: red, paint: red, sw: 0.5pt)
  }
  ln(P, pts, paint: red, sw: 1.2pt)
  // y 轴刻度 0,2,4,6（竖排）
  for v in (0, 2, 4, 6) {
    by-tick(P, x0, y0 - v * sy, str(v), size: 8.5pt, tick: 8)
  }
  // x 轴标签 0,1,2
  for k in range(3) {
    bx-tick(P, xc.at(k), y0, str(k), size: 8.5pt, tick: 0)
  }
  // y 轴标题
  t(P, 52, 300, "sqrt(频数)", size: 9pt, anchor: "center", rot: 90deg)
}, size: 8pt)
