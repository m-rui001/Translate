// =====================================================================
//  图 ch01_fig09 —— 大脑可塑性随发育阶段变化：感觉、运动/语言、高级认知三峰曲线
//  原图：figures/ch01_fig09.png（685×334），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, teal

#let W = 685
#let kit = kit(685, 334, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 334 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let c-sens = rgb("#3f9b7f")
#let c-motor = rgb("#1fa3b8")
#let c-cog = rgb("#4b7f9e")
#let sil = rgb("#a98b84")

// 钟形曲线生成：peak 处为峰值，左右半宽
#let bell(px, py, halfw, base-y, n: 26, skew: 0.0) = {
  let pts = ()
  for k in range(n + 1) {
    let t = -1 + 2 * k / n
    let xx = px + t * halfw * (if t > 0 { 1 + skew } else { 1 - skew })
    let yy = base-y + (py - base-y) * calc.exp(-3.2 * t * t)
    pts.push((xx, yy))
  }
  pts
}

#context canvas({
  draw.rect(P(0, 0), P(W, 334), fill: white, stroke: none)

  // ---------------- 坐标轴 ----------------
  arr((68, 360), (68, 44), col: rgb("#555555"), t: 1.2pt, scale: 0.5)
  arr((68, 306), (662, 306), col: rgb("#555555"), t: 1.2pt, scale: 0.5)
  txt(46, 48, [可塑性], size: 13pt, angle: 90deg)
  txt(370, 324, [发育], size: 14pt)

  // ---------------- 三条填充曲线（按面积透明效果，用浅色填充） ----------------
  let draw-bell(px, py, halfw, fillc, skew) = {
    let pts = bell(px, py, halfw, 306, skew: skew)
    let all = ((68, 306),) + pts + ((662, 306),)
    draw.line(..all.map(p => P(p.at(0), p.at(1))), fill: fillc, stroke: none, close: true)
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(fillc.darken(25%), 1.2pt))
  }
  draw-bell(250, 74, 150, rgb("#7cc4a8"), 0.15)
  draw-bell(342, 70, 140, rgb("#66c5d4"), 0.18)
  draw-bell(438, 64, 165, rgb("#7fa3bf"), 0.35)

  // 峰内文字
  txt(212, 184, [感觉], size: 10pt)
  txt(334, 184, [运动/], size: 10pt)
  txt(334, 198, [语言], size: 10pt)
  txt(468, 184, [高级认知], size: 10pt)

  // Birth 箭头
  arr((108, 194), (108, 292), col: rgb("#555555"), t: 1.2pt, scale: 0.35)
  txt(90, 188, [出生], size: 10pt)

  // ---------------- 剪影：婴儿、幼儿、成人学习者 ----------------
  // 婴儿（爬行）
  txt(120, 272, [🐣], size: 14pt)
  // 幼儿（行走）
  txt(330, 268, [🚶], size: 16pt)
  // 成人（阅读）
  txt(560, 264, [🧑‍🎓], size: 15pt)
})
