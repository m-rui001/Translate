// =====================================================================
// 图 15.2 —— 点汇（源）势流场：流线（蓝）、等势线（黑）与质点轨迹（红）
// 原图：figures/fig15.2.png（1035×772）
// 中心位于坐标原点；蓝色为流线，黑色为等势线，红色为质点轨迹。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1035
#let H = 772
#let k = kit(W, H, wcm: 13.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a3fc1")
#let red = rgb("#e00000")

// 绘图区：x ∈ [−400, 500] 对应 px 90..1015；y ∈ [−400, 500] 对应 px 700..35
#let X(v) = 518 + v * (1015 - 90) / 900
#let Y(v) = 368 - v * (700 - 35) / 900

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴与刻度
  draw.line(P(X(-400), Y(-400)), P(X(-400), Y(500)), stroke: st(ink, 1.0pt))
  draw.line(P(X(-400), Y(-400)), P(X(500), Y(-400)), stroke: st(ink, 1.0pt))
  for v in range(-400, 501, step: 100) {
    draw.line(P(X(v), Y(-400)), P(X(v), Y(-400) + 8 * u), stroke: st(ink, 0.9pt))
    draw.line(P(X(-400), Y(v)), P(X(-400) + 8 * u, Y(v)), stroke: st(ink, 0.9pt))
    if v != 0 {
      txt(X(v), Y(-430), str(v), size: 9pt)
      txt(X(-440), Y(v), str(v), size: 9pt)
    }
  }
  txt(X(10), Y(10), [0], size: 9pt)

  // 蓝色流线：自中心向外辐射的射线
  for i in range(0, 72) {
    let a = i * 5deg
    let pts = ()
    for j in range(1, 25) {
      let r = 20 * j
      let xx = r * calc.cos(a)
      let yy = r * calc.sin(a)
      if xx >= -420 and xx <= 500 and yy >= -420 and yy <= 520 {
        pts.push(P(X(xx), Y(yy)))
      }
    }
    if pts.len() > 1 {
      draw.line(..pts, stroke: st(wblue, 1.3pt))
    }
  }

  // 黑色等势线：同心圆（部分弧段）
  for r in (65, 120, 190, 290) {
    let pts = ()
    for i in range(0, 360, step: 6) {
      let a = i * 1deg
      let xx = r * calc.cos(a)
      let yy = r * calc.sin(a)
      if xx >= -390 and xx <= 490 and yy >= -390 and yy <= 490 {
        pts.push(P(X(xx), Y(yy)))
      }
    }
    if pts.len() > 2 {
      draw.line(..pts, stroke: st(ink, 1.2pt))
    }
  }
  // 黑色优点线：与射线正交的曲线（以阿基米德螺线示意）
  for arm in range(0, 8) {
    let a0 = arm * 45deg
    let pts = ()
    for j in range(0, 60) {
      let r = 70 + j * 12
      let a = a0 + j * 0.035deg
      let xx = r * calc.cos(a)
      let yy = r * calc.sin(a)
      if xx >= -390 and xx <= 490 and yy >= -390 and yy <= 490 {
        pts.push(P(X(xx), Y(yy)))
      }
    }
    if pts.len() > 1 {
      draw.line(..pts, stroke: st(ink, 1.4pt))
    }
  }

  // 中心汇点（黄色小圆）
  draw.circle(P(X(0), Y(0)), radius: 14 * u, fill: rgb("#d8d820"), stroke: st(ink, 1.2pt))

  // 红色质点轨迹（右上分支）
  draw.catmull(
    P(X(280), Y(210)), P(X(260), Y(160)), P(X(245), Y(115)),
    P(X(270), Y(75)), P(X(330), Y(45)), P(X(430), Y(25)), P(X(500), Y(-10)),
    stroke: st(red, 2.2pt),
  )
  // 起点 × 号
  draw.line(P(X(272), Y(218)), P(X(288), Y(202)), stroke: st(red, 1.6pt))
  draw.line(P(X(272), Y(202)), P(X(288), Y(218)), stroke: st(red, 1.6pt))
})
