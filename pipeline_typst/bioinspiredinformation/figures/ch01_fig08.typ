// =====================================================================
//  图 ch01_fig08 —— 不同发育阶段大脑皮层的神经元密度变化（Newborn / 1 Month /
//  2 Months / 2 Years / 4 Years），显微照片以矢量剪影示意近似
//  原图：figures/ch01_fig08.png（685×370），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, teal

#let W = 685
#let kit = kit(685, 370, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 370 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let dark = rgb("#2b2b2b")
#let mid = rgb("#4a4a4a")

// 伪随机数（确定性）
#let rnd(i) = calc.abs(calc.fract(calc.sin(i * 12.9898 + 4.1) * 43758.5453))

// 单个神经元剪影：胞体 + 向上顶树突 + 若干侧支
#let neuron(cx, cy, h, col, lw: 0.7pt, seed: 0) = {
  // 胞体（小三角形/卵形）
  draw.circle(P(cx, cy), radius: 3.2 * u, fill: col, stroke: none)
  // 顶树突（向上微弯）
  let top = cy - h
  draw.catmull(P(cx, cy), P(cx + (rnd(seed) - 0.5) * 10, (cy + top) / 2), P(cx + (rnd(seed + 1) - 0.5) * 12, top), stroke: st(col, lw))
  // 侧支
  for k in range(4) {
    let t = 0.15 + 0.2 * k
    let yy = cy - h * t
    let dir = if calc.rem(k, 2) == 0 { -1 } else { 1 }
    let len = 10 + 16 * rnd(seed + k * 3)
    draw.line(P(cx, yy), P(cx + dir * len, yy - 5 - 8 * rnd(seed + k * 5)), stroke: st(col, lw * 0.8))
  }
  // 基树突（向下）
  draw.line(P(cx, cy), P(cx + (rnd(seed + 7) - 0.5) * 14, cy + 18 + 10 * rnd(seed + 8)), stroke: st(col, lw))
}

#context canvas({
  draw.rect(P(0, 0), P(W, 370), fill: white, stroke: none)

  // 五个面板的 x 范围与标签、神经元数量
  let panels = (
    (10, 120, "新生儿", 7, 0.35pt, rgb("#3a3a3a")),
    (135, 255, "1 个月", 13, 0.5pt, rgb("#333333")),
    (270, 388, "2 个月", 17, 0.65pt, rgb("#2b2b2b")),
    (400, 528, "2 年", 34, 0.55pt, rgb("#262626")),
    (542, 678, "4 年", 30, 0.6pt, rgb("#262626")),
  )
  for (pi, p) in panels.enumerate() {
    let (x0, x1, label, n, lw, col) = p
    // 面板浅灰背景（显微照片底色）
    draw.rect(P(x0, 6), P(x1, 302), fill: rgb("#f4f4f2"), stroke: none)
    // 纵向顶树突束（模拟皮层柱）
    let ncol = 5 + pi * 2
    for c in range(ncol) {
      let xx = x0 + 8 + (x1 - x0 - 16) * c / (ncol - 1)
      draw.line(P(xx, 6), P(xx + (rnd(pi * 31 + c) - 0.5) * 8, 300), stroke: st(rgb("#6f6f6f"), 0.3pt + lw * 0.15))
    }
    // 神经元按确定性伪随机位置布置
    for k in range(n) {
      let rx = rnd(pi * 100 + k * 7.3)
      let ry = rnd(pi * 200 + k * 11.7)
      let cx = x0 + 10 + rx * (x1 - x0 - 20)
      let cy = 60 + ry * 220
      neuron(cx, cy, 26 + 20 * rnd(pi * 300 + k * 3.1), col, lw: lw, seed: pi * 17 + k * 13)
    }
    // 底部标签
    txt((x0 + x1) / 2, 338, label, size: 14pt)
  }
})
