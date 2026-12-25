// =====================================================================
// 图 4.18 —— 多靶模型存活曲线与外推数（extrapolation number, n）
// 原图：pipeline_typst/radiobiology/figures/fig_4.18.png（617×480 px）
// 蓝色曲线带肩区；黑色虚线为高剂量段切线外推至纵轴，截距记为 n。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 617
#set page(width: W * 1cm, height: 480 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb(35, 70, 150)

#context canvas({
  draw.rect(P(0, 0), P(617, 480), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(72, 450), P(72, 18), stroke: 2pt + black)
  draw.line(P(72, 18), P(65, 32), stroke: 2pt + black)
  draw.line(P(72, 18), P(79, 32), stroke: 2pt + black)
  draw.line(P(72, 450), P(608, 450), stroke: 2pt + black)
  draw.line(P(608, 450), P(594, 443), stroke: 2pt + black)
  draw.line(P(608, 450), P(594, 457), stroke: 2pt + black)

  // ---------- 蓝色带肩存活曲线 ----------
  let pts = ()
  for i in range(41) {
    let t = i / 40
    let x = 88 + t * 408
    // 剂量较大时近似直线，小剂量时逐渐变平
    let y = 226 + 224 * (1 - calc.exp(-1.6 * t)) / (1 - calc.exp(-1.6))
    pts.push(P(x, 226 + (y - 226) * 0.98))
  }
  draw.line(..pts, stroke: 2.6pt + c-blue)

  // ---------- 切线外推（黑色虚线） ----------
  draw.line(P(82, 46), P(352, 304), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  // 外推数 n 标注（纵轴截距处）
  draw.content(P(62, 66), text(size: 13pt)[n], anchor: "mid-east")
  draw.content(P(250, 50), text(size: 13pt)[外推数], anchor: "center")

  // ---------- 轴标签 ----------
  draw.content(P(28, 235), rotate(-90deg, reflow: true, text(size: 13pt)[Ln(S/S0)]), anchor: "center")
  draw.content(P(340, 468), text(size: 13pt)[剂量 (Gy)], anchor: "center")
})
