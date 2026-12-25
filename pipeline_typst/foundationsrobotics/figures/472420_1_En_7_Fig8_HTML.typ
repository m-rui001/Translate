// 图 7.8  带 16 个槽的简化旋转增量式编码器
// 原图 1358×571
#import "_kit.typ": *
#fig(1358, 571, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr)
  let cx = 492
  let cy = 286
  let R = 286
  // 码盘外圆与中心轴
  circle(cx, cy, R, fill: white, stroke: st(ink, 0.7pt))
  circle(cx, cy, 42, fill: white, stroke: st(ink, 1.4pt))
  // 16 个扇形槽（梯形）
  for i in range(0, 16) {
    let a = i * 22.5
    let a1 = (a + 2.4) * 1deg
    let a2 = (a + 9.6) * 1deg
    let r1 = 208
    let r2 = 262
    let q1 = (cx + r1 * calc.cos(a1), cy + r1 * calc.sin(a1))
    let q2 = (cx + r2 * calc.cos(a1), cy + r2 * calc.sin(a1))
    let q3 = (cx + r2 * calc.cos(a2), cy + r2 * calc.sin(a2))
    let q4 = (cx + r1 * calc.cos(a2), cy + r1 * calc.sin(a2))
    pl((q1, q2, q3, q4), fill: white, stroke: st(ink, 0.7pt), close: true)
  }
  // 左侧光传感器
  let sgray = rgb("#9a9a9a")
  circle(68, 288, 62, fill: white, stroke: st(sgray, 5pt))
  ln((0, 288), (130, 288), stroke: st(sgray, 5pt))
  // 指向右的三角形与竖线（发射/接收符号）
  pl(((42, 270), (86, 288), (42, 306)), fill: sgray, stroke: none, close: true)
  rect(82, 262, 98, 314, fill: sgray, stroke: none)
  // 两个向右上的灰色小箭头
  arr((102, 216), (126, 184), col: sgray, t: 3pt, scale: 0.5)
  arr((122, 232), (146, 200), col: sgray, t: 3pt, scale: 0.5)
  // 右侧方波
  let x = 842
  let y0 = 270
  let amp = 90
  let step = 55
  let pts = ((x, y0 + amp),)
  let wave = (0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0)
  let cur-y = y0 + amp
  for (i, lvl) in wave.enumerate() {
    let nx = x + (i + 1) * step
    let ny = y0 + (if lvl == 1 { 0 } else { amp })
    pts.push((nx, cur-y))
    if ny != cur-y {
      pts.push((nx, ny))
      cur-y = ny
    }
  }
  pl(pts, stroke: st(sgray, 5pt))
})
