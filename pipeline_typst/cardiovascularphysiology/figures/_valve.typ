// 心脏瓣膜短轴切面（图 4.2a 主动脉瓣 / 图 4.2b 二尖瓣）共用底座
// 坐标基准：原图 293×300 像素，左上原点。外层为纤维环（浅棕），其内为褐色窦腔，
// 中央暗红色区为瓣口/关闭线，奶油色为瓣叶，瓣叶上浅棕色小结节为增厚/钙化灶。
#import "@preview/cetz:0.5.3": draw
#import draw: *

#let c-ring = rgb("#d7a48a")
#let c-ring-line = rgb("#2b1a12")
#let c-cavity = rgb("#8b4a3e")
#let c-lumen = rgb("#5a1d1a")
#let c-leaf = rgb("#efe6c8")
#let c-nodule = rgb("#e6d6b8")


// Catmull-Rom 闭合样条加密：把少量控制点变成平滑曲线（用于有机形状）
#let catmull(pts, n: 10) = {
  let m = pts.len()
  let out = ()
  for i in range(0, m) {
    let p0 = pts.at(calc.rem(i - 1 + m, m))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, m))
    let p3 = pts.at(calc.rem(i + 2, m))
    for k in range(0, n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out
}

#let pp(P, pts) = pts.map(p => P(p.at(0), p.at(1)))
#let poly(P, pts, fill: none, stroke: none, width: 2.0, smooth: true) = {
  let src = if smooth { catmull(pts) } else { pts }
  let q = pp(P, src)
  if fill != none {
    line(..q, close: true, fill: fill, stroke: (paint: fill, thickness: 0pt))
  }
  if stroke != none {
    line(..q, close: true, stroke: (paint: stroke, thickness: width))
  }
}
#let ell-pts(cx, cy, rx, ry, rot: 0deg, n: 16, wobble: 0) = range(0, n).map(i => {
  let a = 2 * calc.pi * i / n
  let w = 1 + wobble * calc.sin(3 * a + 0.7) * calc.cos(2 * a - 0.3)
  let x = rx * w * calc.cos(a)
  let y = ry * w * calc.sin(a)
  (cx + x * calc.cos(rot) - y * calc.sin(rot), cy + x * calc.sin(rot) + y * calc.cos(rot))
})
#let nodule(P, cx, cy, rx, ry, rot: 0deg, lw: 1.2) = {
  let q = pp(P, ell-pts(cx, cy, rx, ry, rot: rot, wobble: 0.18))
  line(..q, close: true, fill: c-nodule, stroke: (paint: c-ring-line, thickness: lw))
}

// 绘制纤维环、窦腔与白色背景底板
#let valve-base(P, lw: 1.6) = {
  let outer = (
    (8, 145), (14, 100), (40, 55), (85, 20), (130, 5), (175, 10),
    (225, 35), (260, 70), (285, 105), (292, 145), (285, 190),
    (265, 230), (235, 262), (195, 285), (150, 298), (105, 292),
    (65, 270), (30, 235), (12, 195),
  )
  let inner = (
    (37, 150), (42, 95), (75, 50), (120, 25), (165, 22), (210, 42),
    (250, 80), (270, 125), (268, 175), (245, 220), (210, 250),
    (165, 268), (120, 270), (80, 255), (50, 220), (35, 185),
  )
  poly(P, outer, fill: c-ring, stroke: c-ring-line, width: lw(2.6))
  poly(P, inner, fill: c-cavity, stroke: c-ring-line, width: lw(2.2))
}
