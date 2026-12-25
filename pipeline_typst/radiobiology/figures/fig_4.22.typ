// =====================================================================
// 图 4.22 —— 不同放射敏感性细胞系的 LQ 与 LQL 模型存活分数预测
// 蓝线：α/β = 3 Gy；红线：α/β = 10 Gy；实线为 LQ，虚线为 LQL。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 800
#set page(width: W * 1cm, height: 540 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb(35, 85, 165)
#let c-red = rgb(195, 70, 45)

// 坐标：x 0..15 Gy → 90..630；y 10⁻⁴..1 → 460..60
#let gx(d) = 90 + d / 15 * 510
#let gy(v) = 460 + 100 * calc.log(v, base: 10)

// 画一条曲线（LQ 或 LQL）
#let draw-curve(col, a, b, lql: false) = {
  let pts = ()
  for i in range(151) {
    let d = i / 150 * 15
    let v = if lql { calc.exp(-(a + b) * d) } else { calc.exp(-(a * d + b * d * d)) }
    if v >= 5e-5 {
      pts.push(P(gx(d), gy(v)))
    }
  }
  draw.line(..pts, stroke: (paint: col, thickness: 2.1pt, dash: if lql { "dashed" } else { "solid" }))
}

#context canvas({
  draw.rect(P(0, 0), P(800, 540), fill: white, stroke: none)

  // ================= 坐标轴 =================
  draw.line(P(90, 60), P(90, 460), P(600, 460), stroke: 1.3pt + black)
  for (t, v) in (("1", 1.0), ("10⁻¹", 0.1), ("10⁻²", 0.01), ("10⁻³", 0.001), ("10⁻⁴", 0.0001)) {
    let y = gy(v)
    draw.line(P(82, y), P(90, y), stroke: 0.9pt + black)
    draw.content(P(76, y), text(size: 9pt)[#t], anchor: "mid-east")
  }
  for d in (0, 3, 6, 9, 12, 15) {
    draw.line(P(gx(d), 460), P(gx(d), 468), stroke: 0.9pt + black)
    draw.content(P(gx(d), 486), text(size: 9pt)[#d], anchor: "center")
  }
  draw.content(P(360, 516), text(size: 11pt)[剂量 (Gy)], anchor: "center")
  draw.content(P(34, 260), rotate(-90deg, reflow: true, text(size: 11pt)[存活分数]), anchor: "center")

  // ================= 4 条模型曲线 =================
  // α/β = 3 Gy：α = 0.30, β = 0.10（LQ）；LQL 斜率 α + βDc = 0.40
  draw-curve(c-blue, 0.30, 0.10, lql: false)
  draw-curve(c-blue, 0.30, 0.10, lql: true)
  // α/β = 10 Gy：α = 0.30, β = 0.03（LQ）；LQL 斜率 0.33
  draw-curve(c-red, 0.30, 0.03, lql: false)
  draw-curve(c-red, 0.30, 0.03, lql: true)

  // ================= 图例 =================
  draw.line(P(615, 120), P(645, 120), stroke: 2.1pt + c-blue)
  draw.content(P(651, 120), text(size: 8.5pt)[LQ，α/β = 3 Gy], anchor: "mid-west")
  draw.line(P(615, 158), P(645, 158), stroke: (paint: c-blue, thickness: 2.1pt, dash: "dashed"))
  draw.content(P(651, 158), text(size: 8.5pt)[LQL，α/β = 3 Gy], anchor: "mid-west")
  draw.line(P(615, 196), P(645, 196), stroke: 2.1pt + c-red)
  draw.content(P(651, 196), text(size: 8.5pt)[LQ，α/β = 10 Gy], anchor: "mid-west")
  draw.line(P(615, 234), P(645, 234), stroke: (paint: c-red, thickness: 2.1pt, dash: "dashed"))
  draw.content(P(651, 234), text(size: 8.5pt)[LQL，α/β = 10 Gy], anchor: "mid-west")
})