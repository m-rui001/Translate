// ============================================================
//  第 2 章插图
// ============================================================
#import "common.typ": *

// ---------- 图 2.5 用 STL 模型逼近几何形状 ----------
#let fig-2-5() = canvas(length: 0.72cm, {
  // (a) 圆弧的割线逼近
  let cx = 0.4
  let cy = 0.4
  let R = 4.0
  let a0 = 18deg
  let a1 = 80deg
  let pt(i, n) = {
    let a = a0 + (a1 - a0) * (i / n)
    (cx + R * calc.cos(a), cy + R * calc.sin(a))
  }
  // 真实圆弧
  let arcpts = ()
  for i in range(61) {
    arcpts.push(pt(i, 60))
  }
  draw.line(..arcpts, stroke: 0.7pt + ink)
  // 割线多边形：4、8、12 段
  for (n, col) in ((4, rgb("#3f6fb5")), (8, rgb("#b23a2b")), (12, rgb("#1e7a46"))) {
    let pts = ()
    for i in range(n + 1) {
      pts.push(pt(i, n))
    }
    draw.line(..pts, stroke: 0.9pt + col)
  }
  // 引线与标注
  let q4 = pt(2, 4)
  let q8 = pt(4, 8)
  let q12 = pt(6, 12)
  lbl(0.15, 3.55, [4 段], size: 7.6pt, fill: rgb("#3f6fb5"))
  lin((0.62, 3.6), q4, stroke: 0.5pt + rgb("#3f6fb5"))
  lbl(0.05, 2.35, [8 段], size: 7.6pt, fill: rgb("#b23a2b"))
  lin((0.55, 2.4), q8, stroke: 0.5pt + rgb("#b23a2b"))
  lbl(0.05, 1.55, [12 段], size: 7.6pt, fill: rgb("#1e7a46"))
  lin((0.62, 1.6), q12, stroke: 0.5pt + rgb("#1e7a46"))
  lbl(2.4, 4.55, [a)], size: 9pt)
  // (b) 球面三角网格逼近
  let sx = 8.2
  let sy = 3.05
  let sr = 2.15
  dot(sx, sy, r: sr, fill: white, stroke: 0.7pt + ink)
  // 纬线与三角网格
  let nl = 5
  let nm = 10
  let lat(k) = {
    let th = -PI / 2 + PI * k / nl
    let y = sy + sr * calc.sin(th)
    let hw = sr * calc.cos(th)
    (y, hw)
  }
  let lpt(k, j, odd: false) = {
    let (y, hw) = lat(k)
    let ang = -PI / 2 + 2 * PI * (j + (if odd { 0.5 } else { 0 })) / nm
    (sx + hw * calc.cos(ang), y + hw * 0.0)
  }
  // 纬线（用椭圆弧模拟：y 随经度变化，仅显示正面）
  for k in range(1, nl) {
    let (y, hw) = lat(k)
    let pts = ()
    for i in range(41) {
      let t = -PI / 2 + PI * i / 40
      pts.push((sx + hw * calc.cos(t), y + hw * 0.28 * calc.sin(t)))
    }
    draw.line(..pts, stroke: 0.45pt + luma(130))
  }
  // 经线
  for j in range(5) {
    let ang = -PI / 2 + PI * j / 4
    let pts = ()
    for i in range(25) {
      let t = -PI / 2 + PI * i / 24
      pts.push((sx + sr * calc.sin(t) * calc.cos(ang), sy - sr * calc.cos(t) + sr * calc.sin(t) * calc.sin(ang) * 0.28))
    }
    draw.line(..pts, stroke: 0.45pt + luma(130))
  }
  // 三角剖分示意（正面纬线之间交替连线）
  for k in range(0, nl) {
    let (y1, hw1) = lat(k)
    let (y2, hw2) = lat(k + 1)
    for j in range(-5, 5) {
      let a1 = (sx + hw1 * calc.sin((j + 0.5) * PI / 5), y1 + hw1 * 0.28 * calc.cos((j + 0.5) * PI / 5))
      let b1 = (sx + hw2 * calc.sin(j * PI / 5), y2 + hw2 * 0.28 * calc.cos(j * PI / 5))
      let b2 = (sx + hw2 * calc.sin((j + 1) * PI / 5), y2 + hw2 * 0.28 * calc.cos((j + 1) * PI / 5))
      draw.line(a1, b1, stroke: 0.38pt + luma(150))
      draw.line(a1, b2, stroke: 0.38pt + luma(150))
      draw.line(b1, b2, stroke: 0.38pt + luma(150))
    }
  }
  dot(sx, sy - sr, r: 0.05, fill: ink)
  lbl(sx, 0.75, [b)], size: 9pt)
})
