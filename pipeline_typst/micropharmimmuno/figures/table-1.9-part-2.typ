// 表 1.9 第 2 部分 —— 五聚体 IgM：5 个 Y 形单体环绕 J 链（黑线）成星形
// 原图：table-1.9-part-2.jpeg（202×192）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 202
#let H = 192
#let k = kit(W, H, wcm: 6.0)
#let (P, circle, pl, curve) = (k.P, k.circle, k.pl, k.curve)
#set page(width: 6.0cm, height: H * k.u * 1cm, margin: 0pt)

#let cx = 101
#let cy = 96
#let purple = rgb("#7b62ae")
#let green = rgb("#83b33c")
#let sw = 5.2pt
#let wkx = 4.0pt
#let Q(r, deg) = (cx + r * calc.cos(deg * 1deg), cy + r * calc.sin(deg * 1deg))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 5 个单体：沿五重轴均匀分布，Y 形臂朝外
  for i in range(5) {
    let a = -90 + i * 72
    // 重链干：由内侧（J 链处）向外至分叉点
    let b = Q(20, a)
    let j = Q(46, a)
    draw.line(P(b.at(0), b.at(1)), P(j.at(0), j.at(1)), stroke: st(purple, sw))
    // 两条臂：相对径向张开 ±30°
    for s in (-1, 1) {
      let aa = a + s * 30
      let e = Q(86, a + s * 30)
      draw.line(P(j.at(0), j.at(1)), P(e.at(0), e.at(1)), stroke: st(purple, sw))
      // 轻链（绿色）：平行位于臂的一侧
      let nx = calc.cos((aa + 90) * 1deg)
      let ny = calc.sin((aa + 90) * 1deg)
      let off = if s > 0 { 6.5 } else { -6.5 }
      let p1 = (j.at(0) + off * nx + 12 * calc.cos(aa * 1deg), j.at(1) + off * ny + 12 * calc.sin(aa * 1deg))
      let p2 = (e.at(0) + off * nx, e.at(1) + off * ny)
      draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: st(green, wkx))
    }
  }
  // 中央 J 链：黑色五边形连接各重链内端
  for i in range(5) {
    let p1 = Q(19, -90 + i * 72)
    let p2 = Q(19, -90 + (i + 1) * 72)
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: st(ink, 2.0pt))
  }
  // 中央黑色小环（J 链折叠示意）
  draw.circle(P(cx, cy + 10), radius: 8 * k.u, stroke: st(ink, 2.4pt), fill: none)
  draw.line(P(cx - 14, cy + 33), P(cx - 9, cy + 17), stroke: st(ink, 2.2pt))
  draw.line(P(cx + 14, cy + 33), P(cx + 9, cy + 17), stroke: st(ink, 2.2pt))
})
