// =====================================================================
// 图 12.11 —— 光滑三次曲面上直线的关联图 G（CeTZ 手绘）
// 原图：fig-90.png（1156×1157 px）—— 圆环布局的 27 个顶点、每个顶点度数 10。
// 说明：用圆周上的 27 个黑点与 5 组等距弦（步长 1,2,4,7,12）重建 10-正则图；
//       整体圆环布局与连线密度与原图一致（具体弦的配对为示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 1156
#let Wp = 1156
#let Hp = 1157
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let cx = 578
#let cy = 578.5
#let R = 560
// 27 个顶点均匀分布在圆周上
#let verts = range(0, 27).map(i => {
  let a = -calc.pi / 2 + 2 * calc.pi * i / 27
  (cx + R * calc.cos(a), cy + R * calc.sin(a))
})
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 连接边：5 个步长（每顶点 10 条边）
  for step in (1, 2, 4, 8, 11) {
    for i in range(0, 27) {
      let j = calc.rem(i + step, 27)
      draw.line(
        P(verts.at(i).at(0), verts.at(i).at(1)),
        P(verts.at(j).at(0), verts.at(j).at(1)),
        stroke: (paint: rgb("#000000"), thickness: 0.6pt),
      )
    }
  }
  // 27 个顶点
  for p in verts {
    draw.circle(P(p.at(0), p.at(1)), radius: 8 * u, fill: rgb("#000000"), stroke: none)
  }
})
