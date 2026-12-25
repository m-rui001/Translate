// =====================================================================
// 图 p253_0 —— 两个一次函数图像：y = 1 与 y = 2x − 1
// 原图：figures/fig_p253_0.png（482 × 260 px）
// 说明：左右两幅直角坐标系，刻度为 −2…2，手写 CeTZ 逐点绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let H = 260 / 482 * W
#let u = W / 482
#let P(x, y) = (x * u, -y * u) // 原图像素坐标（左上原点，y 向下）

// 画一套坐标轴：原点 (cx, cy)，单位长度 s 像素，范围 x∈[-3,3], y∈[-2.6,2.6]
#let axes(cx, cy, s) = {
  // x 轴箭头
  draw.line(P(cx - 3 * s, cy), P(cx + 3.1 * s, cy), stroke: 0.7pt,
    mark: (end: "stealth", fill: black, scale: 0.65))
  // y 轴箭头
  draw.line(P(cx, cy + 2.7 * s), P(cx, cy - 2.7 * s), stroke: 0.7pt,
    mark: (end: "stealth", fill: black, scale: 0.65))
  // x 刻度与数字
  for k in (-3, -2, -1, 1, 2, 3) {
    draw.line(P(cx + k * s, cy), P(cx + k * s, cy - 4), stroke: 0.6pt)
  }
  for k in (-2, -1, 0, 1, 2) {
    draw.content(P(cx + k * s, cy + 11), text(size: 6.5pt)[#k], anchor: "center")
  }
  // y 刻度与数字
  for k in (-2, -1, 1, 2) {
    draw.line(P(cx - 4, cy - k * s), P(cx, cy - k * s), stroke: 0.6pt)
    draw.content(P(cx - 10, cy - k * s), text(size: 6.5pt)[#k], anchor: "center")
  }
  draw.content(P(cx - 8, cy + 9), text(size: 6.5pt)[0], anchor: "center")
}

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  // 白色满幅底板，固定画布范围
  draw.rect(P(0, 0), P(482, 260), fill: white, stroke: none)

  let s = 30
  // ---- 左图：y = 1 ----
  axes(128, 130, s)
  draw.line(P(128 - 2.9 * s, 130 - 1 * s), P(128 + 2.8 * s, 130 - 1 * s), stroke: 0.85pt)
  draw.content(P(128 + 1.75 * s, 130 - 1 * s + 14), text(size: 7.5pt)[#emph[y] = 1], anchor: "center")

  // ---- 右图：y = 2x − 1 ----
  axes(375, 130, s)
  // 直线经过 (-1.75,-4.5) 到 (1.8,2.6)
  draw.line(P(375 - 1.78 * s, 130 + 4.56 * s), P(375 + 1.8 * s, 130 - 2.6 * s), stroke: 0.85pt)
  draw.content(P(375 + 1.75 * s, 130 - 1.25 * s), text(size: 7.5pt)[#emph[y] = 2#emph[x] − 1], anchor: "center")
})
