// =====================================================================
// 图 3.6 —— 归一化振型曲线（x/L 从 -0.5 到 0.5）（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_3_6.png（953×492 px）
//
// 横轴为归一化坐标 x/L（-0.5 ~ 0.5），四条曲线在两端为零、中心为峰值：
// 虚线为三角形（分段线性）近似，三条灰色实线为不同尖锐度的光滑振型。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 953
#let H = 492
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.2pt)

// 振型：y = ybase - A*(1 - |t|^p)，t∈[-1,1]
#let mode(p, color, width) = {
  let pts = ()
  for i in range(0, 241) {
    let x = 4 + i * (935 - 4) / 240
    let t = (x - 470.5) / 466.5
    let y = 392 - 384 * (1 - calc.pow(calc.abs(t), p))
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: stroke(paint: color, thickness: width))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(0, 392), P(940, 392), stroke: st)
  // 刻度与标签 -0.5 ~ 0.5
  for i in range(0, 11) {
    let x = 4 + i * 93.6
    let lab = (i - 5) / 10
    draw.line(P(x, 392), P(x, 402), stroke: st)
    let txt = if i == 5 { "0.0" } else if i < 5 { "-0." + str(5 - i) } else { "0." + str(i - 5) }
    draw.content(P(x, 420), text(size: 9pt, fill: ink, font: ("Arial",), txt), anchor: "center")
  }
  draw.content(P(478, 456), text(size: 11.5pt, fill: ink, style: "italic", $x \/ L$), anchor: "center")

  // ---------- 曲线 ----------
  // 三条灰色光滑振型（尖锐度略有差异）
  mode(1.00, rgb("#666666"), 1.4pt)
  mode(1.10, rgb("#8a8a8a"), 1.5pt)
  mode(1.22, rgb("#a8a8a8"), 1.6pt)
  // 黑色虚线（三角形/分段线性）
  draw.line(P(4, 392), P(470.5, 8), P(935, 392), stroke: (paint: ink, thickness: 1.9pt, dash: (7pt, 4pt)))
})
