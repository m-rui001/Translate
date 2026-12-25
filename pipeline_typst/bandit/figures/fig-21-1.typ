// =====================================================================
// 图 21.1 —— 包含点云的最小体积中心椭球
// 原图：figures/fig-21-1.png（499×427）
// 原点处的坐标轴上分布着一组样本点；椭圆
// E = {x : ||x||_{V(π)^{-1}}² = d} 以原点为中心，
// 边界上的点构成核心集。数据点坐标由原图逐点量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 499
#let H = 427
#let WCM = 10.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 样本点（像素坐标）
#let pts = (
  (258, 68), (420, 101), (290, 104), (384, 114), (385, 129),
  (298, 136), (321, 149), (285, 150), (351, 152), (340, 158),
  (290, 173), (404, 191), (320, 200), (430, 205), (281, 244),
)

// 椭圆参数：中心 (249, 213)，长半轴 205、短半轴 132，长轴方向 −61.3°
#let cx = 249
#let cy = 213
#let a = 205.3
#let b = 131.6
#let ang = -61.3deg
#let ellipse-pts = {
  let out = ()
  for i in range(100) {
    let t = i / 100 * 2 * calc.pi
    let lx = a * calc.cos(t)
    let ly = b * calc.sin(t)
    out.push((cx + lx * calc.cos(ang) - ly * calc.sin(ang), cy + lx * calc.sin(ang) + ly * calc.cos(ang)))
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 椭圆边界
  draw.line(..ellipse-pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.6pt), close: true)

  // 坐标轴（双向箭头）
  draw.line(P(26, 213), P(472, 213), stroke: st(ink, 1.6pt))
  draw.line(P(40, 206), P(18, 213), P(40, 220), fill: ink, stroke: none, close: true)
  draw.line(P(458, 206), P(480, 213), P(458, 220), fill: ink, stroke: none, close: true)
  draw.line(P(249, 30), P(249, 397), stroke: st(ink, 1.6pt))
  draw.line(P(242, 44), P(249, 18), P(256, 44), fill: ink, stroke: none, close: true)
  draw.line(P(242, 383), P(249, 408), P(256, 383), fill: ink, stroke: none, close: true)

  // 样本点
  for p in pts {
    draw.circle(P(p.at(0), p.at(1)), radius: 4.4 * u, fill: ink, stroke: none)
  }
})
