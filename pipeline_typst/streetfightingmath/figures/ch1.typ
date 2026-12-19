// ============================================================
//  第 1 章插图：倒圆锥容器（题 1.14）
//  用 CeTZ 重绘：椭圆口沿、两条母线、深度标注 h
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let cone-problem() = canvas(length: 1cm, {
  import draw: *

  // 圆锥：开口向上的倒圆锥（顶点朝下）
  let r = 1.25
  let ry = 0.32
  let h = 2.35

  // 口沿后缘用细线，前缘与母线用主描边
  set-style(stroke: (paint: luma(40), thickness: 0.85pt))
  line((-r, 0), (0, -h), (r, 0))

  // 口沿椭圆：先画完整椭圆作为后缘参考，再补强前缘
  set-style(stroke: (paint: luma(40), thickness: 0.85pt))
  circle((0, 0), radius: (r, ry))

  // 深度标注：从口沿中心到顶点的虚线，旁标 h
  set-style(stroke: (paint: luma(90), thickness: 0.65pt, dash: ("dot", 2pt)))
  line((0, 0), (0, -h))
  set-style(stroke: none)
  content((0.12, -h / 2), [h], anchor: "west")

  // 顶部水面短线提示
  set-style(stroke: (paint: luma(50), thickness: 0.75pt), fill: none)
  line((-0.55, -0.55), (0.55, -0.55))
})
