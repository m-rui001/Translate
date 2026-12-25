// =====================================================================
// 图 p125_1 —— 分形河网/分枝结构示意（递归二叉分枝，6 级）
// 原图：figures/fig_p125_1.png（709 × 545 px）
// 说明：用递归函数从左侧主干出发逐级生成与原文一致的分枝形态：
//       每个节点向上/下各分出一条 45° 斜枝，并带竖直短干。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10
#let H = 545 / 709 * W
#let u = W / 709
#let P(x, y) = (x * u, -y * u)

// 递归分枝：从 (x, y) 出发，长度 L，向右生长
#let branch(x, y, L, level) = {
  if level > 0 {
  // 上下两条 45° 斜枝
  let dx = L * 0.70
  let dy = L * 0.16
  draw.line(P(x, y), P(x + dx, y - dy), stroke: 0.45pt)
  draw.line(P(x, y), P(x + dx, y + dy), stroke: 0.45pt)
  // 末端竖直短干
  draw.line(P(x + dx, y - dy), P(x + dx, y - dy - L * 0.45), stroke: 0.45pt)
  draw.line(P(x + dx, y + dy), P(x + dx, y + dy + L * 0.45), stroke: 0.45pt)
  // 向更小尺度递归
  branch(x + dx, y - dy, L * 0.80, level - 1)
  branch(x + dx, y + dy, L * 0.80, level - 1)
  }
}

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(709, 545), fill: white, stroke: none)

  // 左侧主干（通高竖线）
  draw.line(P(52, 14), P(52, 396), stroke: 0.6pt)
  // 三级较大的主干竖线（与斜枝端点相连）
  draw.line(P(160, 14), P(160, 132), stroke: 0.5pt)
  draw.line(P(160, 288), P(160, 396), stroke: 0.5pt)
  draw.line(P(266, 14), P(266, 92), stroke: 0.5pt)
  draw.line(P(266, 320), P(266, 396), stroke: 0.5pt)

  // 从主干向右的二叉分枝
  branch(52, 205, 160, 7)
})
