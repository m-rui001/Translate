// =====================================================================
// 图 p253_1 —— 两个幂函数图像：y = x² 与 y = x³ − x
// 原图：figures/fig_p253_1.png（516 × 254 px）
// 说明：左右两幅直角坐标系，采样数据点后用 CeTZ 折线绘制曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let H = 254 / 516 * W
#let u = W / 516
#let P(x, y) = (x * u, -y * u)

// 坐标轴：原点 (cx, cy)，每单位 s 像素
#let axes(cx, cy, s) = {
  draw.line(P(cx - 3 * s, cy), P(cx + 3.1 * s, cy), stroke: 0.7pt,
    mark: (end: "stealth", fill: black, scale: 0.65))
  draw.line(P(cx, cy + 2.7 * s), P(cx, cy - 2.7 * s), stroke: 0.7pt,
    mark: (end: "stealth", fill: black, scale: 0.65))
  for k in (-2, -1, 1, 2) {
    draw.line(P(cx + k * s, cy), P(cx + k * s, cy - 4), stroke: 0.6pt)
    draw.line(P(cx - 4, cy - k * s), P(cx, cy - k * s), stroke: 0.6pt)
  }
  for k in (-2, -1, 0, 1, 2) {
    draw.content(P(cx + k * s, cy + 11), text(size: 6.5pt)[#k], anchor: "center")
  }
  for k in (-2, -1, 1, 2) {
    draw.content(P(cx - 10, cy - k * s), text(size: 6.5pt)[#k], anchor: "center")
  }
  draw.content(P(cx - 8, cy + 9), text(size: 6.5pt)[0], anchor: "center")
}

// 生成函数曲线折线点
#let curve-pts(f, x0, x1, n, cx, cy, s, ymax: 2.6) = {
  let pts = ()
  for i in range(n + 1) {
    let x = x0 + (x1 - x0) * i / n
    let y = calc.min(calc.max(f(x), -ymax), ymax)
    pts.push(P(cx + x * s, cy - y * s))
  }
  pts
}

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(516, 254), fill: white, stroke: none)
  let s = 31

  // ---- 左图：y = x² ----
  axes(148, 128, s)
  let pts1 = curve-pts(x => x * x, -1.72, 1.72, 60, 148, 128, s, ymax: 2.6)
  draw.line(..pts1, stroke: 0.85pt)
  draw.content(P(148 + 1.55 * s, 128 - 1.35 * s), text(size: 7.5pt)[#emph[y] = #emph[x]²], anchor: "center")

  // ---- 右图：y = x³ − x ----
  axes(395, 128, s)
  let pts2 = curve-pts(x => x * x * x - x, -1.62, 1.62, 90, 395, 128, s, ymax: 2.8)
  draw.line(..pts2, stroke: 0.85pt)
  draw.content(P(395 + 1.75 * s, 128 - 0.95 * s), text(size: 7.5pt)[#emph[y] = #emph[x]³ − #emph[x]], anchor: "center")
})
