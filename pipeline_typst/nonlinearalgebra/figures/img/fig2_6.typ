// =====================================================================
// 图 2.6 —— 方形基本域的同边粘合与环面
// 原图：figures/img/fig2_6.png（1518×392）
// 结构：左为带方向箭头的方形粘合示意，右为带两条黑色经线/纬线的灰白环面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_na.typ": *

#let W = 1518
#let H = 392
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial",), size: 8pt, lang: "zh", region: "cn")

#let thick = (paint: ink, thickness: 2.4pt)
// 椭圆采样点（用于绘制椭圆路径）
#let ell(cx, cy, rx, ry, n: 72) = range(n).map(i => {
  let a = 2 * calc.pi * i / n
  (cx + rx * calc.cos(a), cy + ry * calc.sin(a))
})

// 箭头头部（折线）
#let chev(P, x, y, dx, dy) = {
  draw.line(P(x - 14 * dx - 12 * dy, y - 14 * dy + 12 * dx), P(x, y),
            P(x - 14 * dx + 12 * dy, y - 14 * dy - 12 * dx), stroke: thick)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左：方形基本域 ----------------
  let x0 = 420; let x1 = 680; let y0 = 64; let y1 = 344; let ym = 204
  // 上下、左右边界与中间识别线
  draw.line(P(x0, y0), P(x1, y0), stroke: thick)
  draw.line(P(x0, y1), P(x1, y1), stroke: thick)
  draw.line(P(x0, ym), P(x1, ym), stroke: (paint: ink, thickness: 4.2pt))
  draw.line(P(x0, y0), P(x0, ym), stroke: thick)
  draw.line(P(x0, ym), P(x0, y1), stroke: thick)
  draw.line(P(x1, y0), P(x1, ym), stroke: thick)
  draw.line(P(x1, ym), P(x1, y1), stroke: thick)
  // 上/下边向右的箭头，左/右边向上（中间线下方）的箭头
  chev(P, 550, y0, 1, 0)
  chev(P, 550, y1, 1, 0)
  chev(P, x0, 158, 0, -1)
  chev(P, x1, 158, 0, -1)

  // ---------------- 右：环面 ----------------
  let cx = 953; let cy = 241
  // 外轮廓（径向渐变模拟光照）
  draw.line(..ell(cx, cy, 161, 104).map(p => P(p.at(0), p.at(1))), close: true,
    fill: gradient.radial(rgb("#fafafa"), rgb("#bdbdbd"), center: (35%, 35%)),
    stroke: (paint: rgb("#9a9a9a"), thickness: 0.5pt))
  // 内孔：白色椭圆，底部略暗的孔沿阴影
  draw.line(..ell(cx, 203, 62, 31).map(p => P(p.at(0), p.at(1))), close: true,
    fill: white, stroke: (paint: rgb("#8a8a8a"), thickness: 1.0pt))
  draw.line(..ell(cx, 197, 58, 27).map(p => P(p.at(0), p.at(1))), close: true,
    fill: gradient.linear(rgb("#c8c8c8"), rgb("#f4f4f4"), angle: 90deg), stroke: none)
  draw.line(..ell(cx, 201, 55, 24).map(p => P(p.at(0), p.at(1))), close: true,
    fill: gradient.linear(rgb("#ffffff"), rgb("#dcdcdc"), angle: 90deg), stroke: none)
  // 两条黑色曲线：环面右侧内弧 + 前侧外弧
  let arc1 = ((962, 140), (966, 170), (972, 205), (982, 240))
  let arc2 = ((924, 244), (924, 275), (932, 312), (944, 344))
  draw.catmull(..arc1.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 2.6pt))
  draw.catmull(..arc2.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 2.6pt))
})
