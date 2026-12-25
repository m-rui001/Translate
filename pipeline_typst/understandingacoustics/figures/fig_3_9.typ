// =====================================================================
// 图 3.9 —— 单摆模态曲线与特征长度 L_p（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_3_9.png（268×554 px）
//
// 左侧灰色细长矩形（圆角）为杆件/摆长示意，中间有向左的刻度；粗黑曲线
// 从杆顶向右鼓出再回到底部黑点；右下标注 L_p = (g/ω_n²)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 268
#let H = 554
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// Catmull-Rom 样条
#let spline(pts, stroke-obj, n: 14) = {
  let path = ()
  let m = pts.len()
  for i in range(0, m - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, m - 1))
    for k in range(0, n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let w0 = -0.5 * t3 + t2 - 0.5 * t
      let w1 = 1.5 * t3 - 2.5 * t2 + 1.0
      let w2 = -1.5 * t3 + 2.0 * t2 + 0.5 * t
      let w3 = 0.5 * t3 - 0.5 * t2
      path.push(P(
        w0 * p0.at(0) + w1 * p1.at(0) + w2 * p2.at(0) + w3 * p3.at(0),
        w0 * p0.at(1) + w1 * p1.at(1) + w2 * p2.at(1) + w3 * p3.at(1),
      ))
    }
  }
  path.push(P(pts.last().at(0), pts.last().at(1)))
  draw.line(..path, stroke: stroke-obj)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左侧细长杆（灰色圆角矩形轮廓） ----------
  draw.rect(P(38, 8), P(76, 488), radius: 14 * u, stroke: stroke(paint: rgb("#777777"), thickness: 1.4pt), fill: none)
  // 中部向左的刻度尖
  draw.line(P(0, 248), P(38, 248), stroke: stroke(paint: rgb("#777777"), thickness: 1.4pt))

  // ---------- 粗黑曲线（单摆振型） ----------
  let pts = ((80, 5), (160, 35), (220, 90), (250, 150), (255, 205), (240, 280), (200, 350), (140, 420), (80, 470), (16, 503))
  spline(pts, stroke(paint: ink, thickness: 3pt), n: 16)

  // ---------- 底部黑点 ----------
  draw.circle(P(18, 505), radius: 12 * u, fill: ink, stroke: none)

  // ---------- 公式标签 ----------
  draw.content(P(120, 512), text(size: 10.5pt, fill: ink, $L_p = (g \/ omega_n^2)$), anchor: "west")
})
