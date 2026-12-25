// =====================================================================
// 图 5.8 —— 能量差随位移变化曲线（Basal / Prismatic，DFT 与 EAM 对比）
// 原图：figures/fig_5_8.png（670×529 px）
// 横轴 Displacement (Å) 0 … 3.2；纵轴 Energy difference (J/m²) 0 … 0.30。
// 实线+空心圆 = DFT 数据点；虚线 = EAM 曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 670
#let H = 529
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "en")

#let ink = rgb("#111111")
#let red = rgb("#e82020")

// 坐标框像素坐标
#let x0 = 90
#let x1 = 652
#let y0 = 13
#let y1 = 447
// 数据坐标 → 像素
#let DX(d) = x0 + d / 3.2 * (x1 - x0)
#let DY(v) = y1 - v / 0.3 * (y1 - y0)

// 折线
#let pline(pts, col, th: 1.6pt, dash: none) = {
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    let st = if dash == none {
      (paint: col, thickness: th)
    } else {
      (paint: col, thickness: th, dash: dash)
    }
    draw.line(P(DX(a.at(0)), DY(a.at(1))), P(DX(b.at(0)), DY(b.at(1))), stroke: st)
  }
}
// 空心圆标记
#let circ-mark(pt, col) = {
  draw.circle(P(DX(pt.at(0)), DY(pt.at(1))), radius: 5.2 * u, fill: white, stroke: col + 1.8pt)
}

// —— 数据 ——
// 红色实线 / 圆点：Prismatic (DFT)，间隔 0.2 的 17 个数据点
#let prism-dft = (
  (0.00, 0.000), (0.20, 0.014), (0.40, 0.045), (0.60, 0.086), (0.79, 0.127),
  (0.99, 0.164), (1.19, 0.192), (1.39, 0.209), (1.59, 0.214), (1.79, 0.209),
  (1.99, 0.192), (2.19, 0.164), (2.39, 0.127), (2.59, 0.086), (2.78, 0.045),
  (2.98, 0.014), (3.19, 0.000),
)
// 红色虚线：Prismatic (EAM)
#let prism-eam = (
  (0.00, 0.000), (0.14, 0.007), (0.26, 0.022), (0.37, 0.040), (0.48, 0.060),
  (0.60, 0.081), (0.71, 0.101), (0.82, 0.121), (0.94, 0.139), (1.05, 0.152),
  (1.16, 0.163), (1.28, 0.167), (1.39, 0.168), (1.51, 0.168), (1.62, 0.168),
  (1.73, 0.168), (1.85, 0.167), (1.96, 0.165), (2.07, 0.160), (2.19, 0.147),
  (2.30, 0.129), (2.41, 0.113), (2.53, 0.092), (2.64, 0.074), (2.76, 0.048),
  (2.87, 0.031), (2.98, 0.015), (3.10, 0.004), (3.19, 0.000),
)
// 黑色实线 / 圆点：Basal (DFT)，8 个数据点 + 原点
#let basal-dft = (
  (0.00, 0.000), (0.23, 0.016), (0.46, 0.051), (0.69, 0.079), (0.92, 0.093),
  (1.15, 0.089), (1.38, 0.073), (1.61, 0.051), (1.84, 0.043),
)
// 黑色虚线：Basal (EAM)
#let basal-eam = (
  (0.00, 0.000), (0.14, 0.006), (0.26, 0.016), (0.37, 0.025), (0.48, 0.036),
  (0.60, 0.047), (0.71, 0.057), (0.82, 0.065), (0.94, 0.073), (1.05, 0.079),
  (1.16, 0.083), (1.28, 0.082), (1.39, 0.077), (1.51, 0.067), (1.62, 0.057),
  (1.73, 0.049), (1.84, 0.041), (1.95, 0.034),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // —— 坐标框 ——
  draw.rect(P(x0, y0), P(x1, y1), stroke: ink + 1.8pt)

  // x 轴刻度：主刻度 1，次刻度 0.5
  for d in (0, 1, 2, 3) {
    let x = DX(d)
    draw.line(P(x, y1), P(x, y1 - 12), stroke: ink + 1.5pt)
    draw.line(P(x, y0), P(x, y0 + 12), stroke: ink + 1.5pt)
    draw.content(P(x, y1 + 24), text(size: 17pt)[#str(d)], anchor: "center")
  }
  for d in (0.5, 1.5, 2.5) {
    let x = DX(d)
    draw.line(P(x, y1), P(x, y1 - 7), stroke: ink + 1.2pt)
    draw.line(P(x, y0), P(x, y0 + 7), stroke: ink + 1.2pt)
  }
  // y 轴刻度：主刻度 0.1，次刻度 0.02
  for v in (0, 0.1, 0.2) {
    let y = DY(v)
    draw.line(P(x0, y), P(x0 + 12, y), stroke: ink + 1.5pt)
    draw.line(P(x1, y), P(x1 - 12, y), stroke: ink + 1.5pt)
    let lbl = if v == 0 { "0" } else { str(v) }
    draw.content(P(x0 - 8, y), text(size: 17pt)[#lbl], anchor: "east")
  }
  for i in range(1, 15) {
    let v = i * 0.02
    if calc.rem(i, 5) != 0 {
      let y = DY(v)
      draw.line(P(x0, y), P(x0 + 7, y), stroke: ink + 1.2pt)
      draw.line(P(x1, y), P(x1 - 7, y), stroke: ink + 1.2pt)
    }
  }

  // —— 曲线（先虚线，后实线；标记在实线上）——
  pline(prism-eam, red, th: 2.0pt, dash: (9pt, 7pt))
  pline(basal-eam, ink, th: 2.0pt, dash: (9pt, 7pt))
  pline(basal-dft, ink, th: 2.0pt)
  pline(prism-dft, red, th: 2.0pt)
  for pt in basal-dft { circ-mark(pt, ink) }
  for pt in prism-dft { circ-mark(pt, red) }

  // —— 图例（顶部两行两列，无边框）——
  // 第一行：Basal (DFT) / Prismatic (DFT)
  draw.line(P(105, 40), P(160, 40), stroke: ink + 2.0pt)
  draw.circle(P(132, 40), radius: 5.2 * u, fill: white, stroke: ink + 1.8pt)
  draw.content(P(180, 40), text(size: 16pt)[基面（DFT）], anchor: "west")
  draw.line(P(352, 40), P(407, 40), stroke: red + 2.0pt)
  draw.circle(P(379, 40), radius: 5.2 * u, fill: white, stroke: red + 1.8pt)
  draw.content(P(427, 40), text(size: 16pt)[柱面（DFT）], anchor: "west")
  // 第二行：Basal (EAM) / Prismatic (EAM)
  draw.line(P(105, 78), P(160, 78), stroke: (paint: ink, thickness: 2.0pt, dash: (9pt, 7pt)))
  draw.content(P(180, 78), text(size: 16pt)[基面（EAM）], anchor: "west")
  draw.line(P(352, 78), P(407, 78), stroke: (paint: red, thickness: 2.0pt, dash: (9pt, 7pt)))
  draw.content(P(427, 78), text(size: 16pt)[柱面（EAM）], anchor: "west")

  // —— 轴标题 ——
  draw.content(P(371, 508), text(size: 18pt)[位移（Å）], anchor: "center")
  draw.content(
    P(30, 230),
    box(rotate(-90deg, reflow: true, text(size: 18pt)[能量差（J/m²）])),
    anchor: "center",
  )
})
