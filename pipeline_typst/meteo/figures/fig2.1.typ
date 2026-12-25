// =====================================================================
// 图 2.1 —— 圆锥曲线示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig2.1.png（515×747 px）
//
// 画面为单个圆锥被不同平面所截：蓝色椭圆（Ellipse）、红色抛物线
// （Parabola）、绿色双曲线（Hyperbola）三块截面区域，圆孔轮廓与三条
// 截面边界均以黑色描边，颜色与文字取自原图。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 515
#let H = 747
#let u = 9.4 / W
#set page(width: 9.4cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let rtext(angle, body) = text(rotate(angle, reflow: true, body))

#let c-ink = rgb("#1a1a1a")
#let c-blue = rgb("#3b5fb4")
#let c-red = rgb("#e63329")
#let c-green = rgb("#1a9850")

// 截面区域轮廓（按原图逐点量取，像素坐标）
#let ellipse-pts = ((332, 221), (314, 210), (287, 210), (255, 218), (217, 235), (162, 277), (146, 304), (148, 321), (164, 330), (193, 330), (227, 321), (264, 304), (318, 262), (331, 242))
#let parabola-pts = ((354, 272), (337, 277), (295, 330), (237, 425), (198, 501), (235, 716), (339, 412), (363, 301), (362, 282))
#let hyperbola-pts = ((416, 426), (399, 444), (372, 511), (405, 688), (425, 494), (424, 447))

// 圆锥底面的椭圆（仅轮廓）
#let base-ellipse(cx: 262, cy: 581, rx: 240, ry: 105) = {
  let pts = ()
  for i in range(0, 73) {
    let t = 2 * calc.pi * i / 72
    pts.push(P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
  }
  pts
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 圆锥轮廓：两条母线 + 底面椭圆 ----
  draw.line(P(265, 20), P(25, 579), stroke: 2.2pt + c-ink)
  draw.line(P(265, 20), P(502, 579), stroke: 2.2pt + c-ink)
  draw.line(..base-ellipse(), stroke: 2.2pt + c-ink, close: true)

  // ---- 三条圆锥曲线截面 ----
  draw.line(..parabola-pts.map(((x, y)) => P(x, y)), stroke: 1.8pt + c-ink, fill: c-red, close: true)
  draw.line(..hyperbola-pts.map(((x, y)) => P(x, y)), stroke: 1.8pt + c-ink, fill: c-green, close: true)
  draw.line(..ellipse-pts.map(((x, y)) => P(x, y)), stroke: 1.8pt + c-ink, fill: c-blue, close: true)

  // ---- 文字标注（沿各自截面方向旋转） ----
  draw.content(P(252, 205), rtext(-20deg, text(size: 12pt, fill: c-blue)[椭圆]))
  draw.content(P(196, 358), rtext(-67deg, text(size: 12pt, fill: c-red)[抛物线]))
  draw.content(P(363, 592), rtext(-83deg, text(size: 12pt, fill: c-green)[双曲线]))
})
