// =====================================================================
// 图 3.3 —— 损失锥分布（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig3_3.png（640×437 px）
// 横轴 v_⊥、纵轴 v_∥；左右两片透镜形（叶形）区域为损失锥内粒子，
// 蓝色渐变填充、黑色描边；坐标轴黑色粗箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 640
#let H = 437
#let u = 10 / W
#set page(width: 10cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  let cx = 300
  let cy = 232

  // 两片叶形区域：以圆心为尖端、向左右张开
  // 右叶：从原点出发，外边界为圆弧，内边界为折角
  let leaf(sign) = {
    let pts-outer = ()
    for k in range(0, 25) {
      let t = -55deg + k * (110deg / 24)
      // 极坐标：r = 180 的圆弧，中心在 (cx + sign*80, cy)
      let ax = 95
      let x = cx + sign * (ax + ax * calc.cos(t)) * 1.15
      let y = cy + 150 * calc.sin(t)
      pts-outer.push((x, y))
    }
    let pts = ()
    // 外弧从下到上
    for p in pts-outer { pts.push(p) }
    // 回到原点（尖端）
    pts.push((cx, cy))
    pts
  }
  // 左叶（向 -x 张开）与右叶（向 +x 张开）
  for sign in (-1, 1) {
    // 外弧（椭圆弧）
    let arc = ()
    let samples = 28
    for k in range(0, samples + 1) {
      let t = -64deg + k * (128deg / samples)
      let x = cx + sign * (75 + 108 * calc.cos(t)) * 1.0
      let y = cy + 152 * calc.sin(t)
      arc.push((x, y))
    }
    // 多边形：原点 + 下弧端 → 沿弧到上弧端 → 回原点
    let polypts = ((cx, cy),) + arc + ((cx, cy),)
    // 渐变：用内外两层叶形近似（外层浅蓝、内层深蓝）
    poly(polypts, u, fill: rgb("#b7cbe4"), color: ink, w: lw(2.0, u))
    // 内层稍小（向叶中心收缩）以近似深色中心
    let inner = ()
    for p in arc {
      let px = p.at(0)
      let py = p.at(1)
      inner.push((cx + (px - cx) * 0.78, cy + (py - cy) * 0.72))
    }
    let poly2 = ((cx, cy),) + inner + ((cx, cy),)
    poly(poly2, u, fill: rgb("#7fa2cb"), color: rgb("#7fa2cb"), w: 0pt)
    let inner2 = ()
    for p in arc {
      let px = p.at(0)
      let py = p.at(1)
      inner2.push((cx + (px - cx) * 0.45, cy + (py - cy) * 0.42))
    }
    poly(((cx, cy),) + inner2 + ((cx, cy),), u, fill: rgb("#4a74ad"), color: rgb("#7fa2cb"), w: 0pt)
  }

  // 坐标轴（穿过原点）
  arrow((20, cy), (cx + 210, cy), u, color: ink, w: lw(2.6, u), scale: 1.0)
  arrow((cx, cy + 155), (cx, 18), u, color: ink, w: lw(2.6, u), scale: 1.0)
  draw.content(P(cx + 232, cy, u), anchor: "center", text(font: sfont, size: 22pt, style: "italic")[$v_⊥$])
  draw.content(P(cx + 32, 28, u), anchor: "center", text(font: sfont, size: 22pt, style: "italic")[$v_(parallel)$])
})
