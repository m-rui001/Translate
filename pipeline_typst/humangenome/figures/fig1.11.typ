// 图 1.11 —— 转录因子与 DNA 结合：紫色 DNA 结合结构域 + 蛋白其余部分
// 原图 1660×1303（三维分子渲染，此处以矢量丝带/螺旋示意近似）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1660
#let H = 1303
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#e01e1e")
  let dkred = rgb("#9c1010")
  let pur = rgb("#9b6fc4")
  let dpur = rgb("#6a3f93")
  let grey = rgb("#b9b9bf")
  let dgrey = rgb("#6f6f78")
  let yel = rgb("#e8d21a")
  let blu = rgb("#2b2bc8")
  // 红色 DNA 双螺旋（左侧竖向）
  let ax = 330
  let pts1 = ()
  let pts2 = ()
  for i in range(70) {
    let t = i / 69
    let y = 40 + t * 1240
    let amp = 190 - 20 * calc.sin(t * 6)
    pts1.push((ax + amp * calc.sin(t * 6.28 * 2.2), y))
    pts2.push((ax - amp * calc.sin(t * 6.28 * 2.2), y))
  }
  curve(pts1, stroke: st(red, 11pt))
  curve(pts2, stroke: st(dkred, 11pt))
  // 碱基对横档
  for i in range(34) {
    let t = (i + 0.5) / 34
    let y = 40 + t * 1240
    let s = calc.sin(t * 6.28 * 2.2)
    let x1 = ax + 190 * s
    let x2 = ax - 190 * s
    ln((x1 + 20, y), (x2 - 20, y), stroke: st(red, 4pt))
  }
  // 紫色 DNA 结合结构域（螺旋丝带）
  for (x, y, w, h) in ((180, 400, 120, 150), (310, 500, 150, 120), (440, 470, 120, 130), (380, 680, 130, 120)) {
    curve(((x, y + h), (x + 30, y + 20), (x + w * 0.6, y), (x + w, y + 40), (x + w * 0.7, y + h * 0.7), (x + w * 0.2, y + h * 0.9)), stroke: st(pur, 16pt))
    curve(((x + 10, y + h * 0.9), (x + 40, y + h * 0.3), (x + w * 0.6, y + 10), (x + w * 0.9, y + 50)), stroke: st(dpur, 5pt))
  }
  // 右侧灰色长螺旋束（蛋白其余部分）
  let xs = 620
  for j in range(3) {
    let yb = 560 + j * 55
    for i in range(9) {
      let x = xs + i * 105
      curve(((x, yb), (x + 30, yb - 55), (x + 70, yb - 60), (x + 95, yb - 15), (x + 60, yb - 5), (x + 25, yb - 10)), stroke: st(if j == 0 { grey } else { rgb("#d2d2d6") }, 18pt))
      curve(((x + 16, yb - 4), (x + 40, yb - 48), (x + 70, yb - 52), (x + 86, yb - 18)), stroke: st(dgrey, 4pt))
    }
  }
  // 侧链小棒（黄/蓝）
  for i in range(16) {
    let x = 700 + i * 58
    let y = 520 + 40 * calc.rem(i, 3)
    ln((x, y), (x + 20, y - 42), stroke: st(if calc.rem(i, 2) == 0 { yel } else { blu }, 5pt))
    ln((x + 20, y - 42), (x + 36, y - 30), stroke: st(if calc.rem(i, 3) == 0 { blu } else { yel }, 4pt))
  }
  for i in range(10) {
    let x = 720 + i * 78
    let y = 640 + 25 * calc.rem(i, 2)
    ln((x, y), (x - 16, y + 36), stroke: st(if calc.rem(i, 2) == 0 { blu } else { yel }, 5pt))
  }
})
