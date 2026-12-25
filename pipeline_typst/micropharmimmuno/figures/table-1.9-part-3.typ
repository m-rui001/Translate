// 表 1.9 第 3 部分 —— 二聚体 IgA：两个 Y 形单体尾对尾，经 J 链连接，
// 并由蓝色分泌片（Secretory component）缠绕
// 原图：table-1.9-part-3.jpeg（204×173）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 204
#let H = 173
#let k = kit(W, H, wcm: 6.0)
#let (P, circle, curve, txt) = (k.P, k.circle, k.curve, k.txt)
#set page(width: 6.0cm, height: H * k.u * 1cm, margin: 0pt)

#let purple = rgb("#7b62ae")
#let green = rgb("#83b33c")
#let cyan = rgb("#2fa9d6")
#let sw = 4.4pt
#let wkx = 3.6pt
#let y0 = 82 // 单体中轴 y

// 画一个朝水平方向开口的单体：dir = -1 向左，+1 向右
#let monomer(dir) = {
  let x0 = 102 + dir * 22 // 尾端（接近中心）
  let x1 = 102 + dir * 56 // 分叉点
  // 尾部（重链两条并行）
  draw.line(P(x0, y0 - 6), P(x1, y0 - 6), stroke: st(purple, sw))
  draw.line(P(x0, y0 + 6), P(x1, y0 + 6), stroke: st(purple, sw))
  // 两条臂张开 ±28°
  for s in (-1, 1) {
    let aa = if dir > 0 { s * 45 } else { 180 - s * 45 }
    let ex = x1 + 54 * calc.cos(aa * 1deg)
    let ey = y0 + 6 * s + 54 * calc.sin(aa * 1deg)
    let sx = x1
    let sy = y0 + 6 * s
    draw.line(P(sx, sy), P(ex, ey), stroke: st(purple, sw))
    // 轻链（绿色，臂外侧并行）
    let nx = calc.cos((aa + 90) * 1deg)
    let ny = calc.sin((aa + 90) * 1deg)
    let off = if (s * dir) > 0 { 6.0 } else { -6.0 }
    draw.line(P(sx + off * nx + 6 * calc.cos(aa * 1deg), sy + off * ny + 6 * calc.sin(aa * 1deg)),
              P(ex + off * nx, ey + off * ny), stroke: st(green, wkx))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左右两个单体
  monomer(-1)
  monomer(1)

  // 中央 J 链（黑色拱形连接两单体的 Fc 尾端）
  curve(((102, 70), (102, 24), (90, 18), (89, 56), (91, 72)), stroke: st(ink, 3.2pt))
  // 中央连接小横线
  draw.line(P(94, 76), P(110, 76), stroke: st(ink, 2.4pt))

  // 蓝色分泌片：自左向右波浪状缠绕
  curve(((12, 66), (28, 76), (44, 68), (60, 84), (78, 76), (96, 68), (114, 78), (132, 84),
         (150, 68), (168, 76), (190, 66)), stroke: st(cyan, 5.0pt))

  // 引线与标签
  draw.line(P(58, 84), P(46, 118), stroke: st(ink, 1.4pt))
  txt(48, 138, [分泌型], size: 11pt)
  txt(48, 160, [组分], size: 11pt)
})
