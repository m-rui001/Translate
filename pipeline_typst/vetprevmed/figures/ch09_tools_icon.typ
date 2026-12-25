// =====================================================================
// 图 ch09_tools_icon —— 训练工具图标：酒红圆底 + 交叉的扳手与锤子
// 原图：ch09_tools_icon.png（300 × 298 px）
// =====================================================================
#set page(width: 8cm, height: 298 / 300 * 8cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8
#let H = 298 / 300 * W
#let u = W / 300
#let P(x, y) = (x * u, -y * u)

#let maroon = rgb("#a51b36")
#let maroon-dark = rgb("#8c0b25")
#let gear-dark = rgb("#94102a")

// 齿轮星形多边形：圆心 (150,150)，外半径 r1，内半径 r2，齿数 n
#let gear(cx, cy, r1, r2, n, fill) = {
  let pts = ()
  for i in range(2 * n) {
    let ang = i * 180deg / n
    let r = if calc.even(i) { r1 } else { r2 }
    pts.push((cx + r * calc.cos(ang), cy + r * calc.sin(ang)))
  }
  draw.line(..pts.map(p => P(..p)), close: true, fill: fill, stroke: none)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(300, 298), fill: white, stroke: none)

  // 酒红圆形底色 + 深红外圈
  draw.circle(P(150, 149), radius: 122 * u, fill: maroon, stroke: (paint: maroon-dark, thickness: 3pt))

  // 背景齿轮剪影（略深）
  gear(150, 149, 108, 93, 14, gear-dark)

  // 扳手（左上开口钳口 → 右下手柄）
  draw.line(P(100, 86), P(214, 200), stroke: (paint: white, thickness: 7pt))
  draw.circle(P(94, 78), radius: 23 * u, fill: white, stroke: none)
  // 钳口缺口（用底色切出 C 形开口）
  draw.line(P(78, 62), P(104, 88), stroke: (paint: maroon, thickness: 9pt))
  draw.circle(P(80, 62), radius: 9 * u, fill: maroon, stroke: none)

  // 锤子（右上锤头 → 左下锤柄）
  draw.line(P(180, 86), P(84, 196), stroke: (paint: white, thickness: 7pt))
  // 锤头：绕中心旋转约 35° 的圆角块（四点旋转后连成闭合多边形）
  let rot(px, py, cx, cy, ang) = {
    let a = ang * 1rad
    (cx + (px - cx) * calc.cos(a) - (py - cy) * calc.sin(a), cy + (px - cx) * calc.sin(a) + (py - cy) * calc.cos(a))
  }
  let hpts = ((138, 48), (212, 48), (212, 84), (138, 84)).map(p => P(..rot(p.at(0), p.at(1), 175, 66, 35)))
  draw.line(..hpts, close: true, fill: white, stroke: (paint: white, thickness: 3pt, join: "round"))
  // 锤柄尾端挂孔
  draw.circle(P(208, 200), radius: 9 * u, fill: maroon, stroke: none)
})
