// 图 3.37 批归一化（BN）
#set page(width: 14cm, height: 8.66cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 949
#let Hpx = 587
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cGreen = rgb("#2f8f3f")

  // 左侧输入 z 节点
  let ys = (45, 160, 390, 505)
  circ(38, 45, 26, fill: white, stroke-color: ink, thick: 1.6pt)
  lbl(38, 45, [$z_1$], size: 14pt)
  circ(38, 160, 26, fill: white, stroke-color: ink, thick: 1.6pt)
  lbl(38, 160, [$z_2$], size: 14pt)
  lbl(38, 275, [$dots.v$], size: 15pt)
  circ(38, 390, 26, fill: white, stroke-color: ink, thick: 1.6pt)
  circ(38, 505, 26, fill: white, stroke-color: ink, thick: 1.6pt)
  lbl(38, 505, [$z_n$], size: 14pt)

  // 右侧输出 z̃ 节点
  circ(895, 45, 26, fill: white, stroke-color: ink, thick: 1.6pt)
  lbl(895, 45, [$tilde(z)_1$], size: 13pt)
  circ(895, 160, 26, fill: white, stroke-color: ink, thick: 1.6pt)
  lbl(895, 160, [$tilde(z)_2$], size: 13pt)
  lbl(895, 275, [$dots.v$], size: 15pt)
  circ(895, 390, 26, fill: white, stroke-color: ink, thick: 1.6pt)
  circ(895, 505, 26, fill: white, stroke-color: ink, thick: 1.6pt)
  lbl(895, 505, [$tilde(z)_n$], size: 13pt)

  // 绿色 BN 框
  box-rect(130, 12, 735, 548, fill: none, stroke-color: cGreen, thick: 2.4pt, radius: 20)
  // 输入 / 输出箭头
  for yy in ys {
    arr(68, yy, 125, yy, color: ink, thick: 0.9pt, scale: 0.22)
    arr(848, yy, 867, yy, color: ink, thick: 0.9pt, scale: 0.22)
  }

  // 1. 归一化
  lbl(500, 34, [1. 归一化（逐分量）], size: 13pt, weight: "bold")
  lbl(500, 82, [$z_"norm" = frac(z - mu_B, sqrt(sigma_B^2 + epsilon))$], size: 19pt)
  lbl(500, 155, [$mu_B = frac(1, m) sum_(i in B) z_i$], size: 16pt)
  lbl(500, 208, [$sigma_B^2 = frac(1, m) sum_(i in B) (z_i - mu_B)^2$], size: 16pt)
  lbl(500, 262, [其中 $B = \{z_1, ..., z_m\}$ 为相关批次], size: 13pt)

  // 2. 自定义缩放
  lbl(500, 330, [2. 自定义缩放], size: 15pt, weight: "bold")
  lbl(500, 395, [$tilde(z) = gamma z_"norm" + beta$], size: 19pt)
  lbl(500, 465, [$gamma, beta in RR^n$（可学习参数）], size: 14pt)
})
