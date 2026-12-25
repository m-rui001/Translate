// =====================================================================
// 图 4.4 —— 各向同性弹性体的 D/E 随泊松比变化（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_4.png（457×337 px）
//
// 横轴 Poisson's ratio（0.0~0.5），纵轴 D/E（0~4）。曲线由公式
// D/E = (1-ν)/[(1+ν)(1-2ν)] 计算，在 ν→0.5 时发散。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 457
#let H = 337
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.2pt)
#let curve-st = stroke(paint: ink, thickness: 2.0pt)

// 数据坐标：ν∈[0,0.5] → x = 75 + 770ν；D/E∈[0,4] → y = 258 - 60*(D/E)
#let X(v) = 75 + 770 * v
#let Y(r) = 258 - 60 * r

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(75, 8), P(75, 270), stroke: st)
  draw.line(P(75, 258), P(460, 258), stroke: st)

  // 纵轴刻度与标签
  for r in (0, 1, 2, 3, 4) {
    let y = Y(r)
    draw.line(P(70, y), P(80, y), stroke: st)
    draw.content(P(62, y), text(size: 11pt, fill: ink, font: ("Arial",), str(r)), anchor: "east")
  }
  // 横轴刻度与标签
  for i in range(0, 6) {
    let x = X(i * 0.1)
    draw.line(P(x, 253), P(x, 263), stroke: st)
    draw.content(P(x, 280), text(size: 11pt, fill: ink, font: ("Arial",), if i == 0 { "0.0" } else { "0." + str(i) }), anchor: "center")
  }

  // 轴标题
  draw.content(P(28, 135), text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[D/E]), anchor: "center")
  draw.content(P(272, 318), text(size: 11.5pt, fill: ink, font: ("Arial",))[Poisson's ratio], anchor: "center")

  // ---------- 曲线 D/E = (1-ν)/((1+ν)(1-2ν)) ----------
  let pts = ()
  for i in range(0, 201) {
    let nu = 0.05 + (0.455 - 0.05) * i / 200
    let r = (1 - nu) / ((1 + nu) * (1 - 2 * nu))
    let y = Y(r)
    if y >= 10 and y <= 252 {
      pts.push(P(X(nu), y))
    }
  }
  draw.line(..pts, stroke: curve-st)
})
