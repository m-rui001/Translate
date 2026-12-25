// =====================================================================
// 图 12.5 —— 线性映射的纤维维数：三维空间映到一维空间（CeTZ 手绘）
// 原图：fig-83.png（407×592 px）—— 深蓝色立方体（三个可见面）、内部两块
//       深紫蓝色平行纤维平面、3 条竖直黑色箭头落向底部蓝色直线。
// 说明：用正交投影重建立方体与平行平面，箭头与底线按原图像素位置绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": mk-proj, vsub, vcross, vdot, vunit
#let u = 12 / 407
#let Wp = 407
#let Hp = 592
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
// 3D 投影（像素单位）：与图 10 相同的俯视方位角，标定到原图立方体顶点
#let pj = mk-proj(az: -58deg, el: 24deg, s: 147, cx: 202.7, cy: Hp - 217.8)
// 3D 点 → 画布坐标（pj 输出的是“像素单位”，需乘 u）
#let Q(p) = {
  let q = pj(p)
  (q.at(0) * u, (Hp - q.at(1)) * u)
}
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 立方体三个可见面
  let top = ((-1, -1, 1), (1, -1, 1), (1, 1, 1), (-1, 1, 1))
  let front = ((-1, -1, -1), (1, -1, -1), (1, -1, 1), (-1, -1, 1))
  let right = ((1, -1, -1), (1, 1, -1), (1, 1, 1), (1, -1, 1))
  draw.line(..top.map(Q), closed: true, fill: rgb("#2525a6"), stroke: (paint: rgb("#111111"), thickness: 0.8pt))
  draw.line(..front.map(Q), closed: true, fill: rgb("#000087"), stroke: (paint: rgb("#111111"), thickness: 0.8pt))
  draw.line(..right.map(Q), closed: true, fill: rgb("#10109a"), stroke: (paint: rgb("#111111"), thickness: 0.8pt))
  // 内部两块平行纤维平面（y = ±0.32），深紫蓝色，半透明叠在立方体上
  for y0 in (-0.32, 0.32) {
    let quad = ((-1, y0, -1), (1, y0, -1), (1, y0, 1), (-1, y0, 1))
    draw.line(..quad.map(Q), closed: true, fill: rgb("#220078").transparentize(18%), stroke: (paint: rgb("#0a0040"), thickness: 0.8pt))
  }
  // 三条竖直黑色箭头（原图像素位置）
  for (x, y0, y1) in ((119, 323, 481), (208, 353, 516), (301, 385, 545)) {
    draw.line(P(x, y0), P(x, y1), stroke: (paint: rgb("#000000"), thickness: 1.4pt), mark: (end: "stealth", scale: 0.55))
  }
  // 底部蓝色直线
  draw.line(P(77, 555), P(347, 590), stroke: (paint: rgb("#1515c8"), thickness: 4.0pt))
})
