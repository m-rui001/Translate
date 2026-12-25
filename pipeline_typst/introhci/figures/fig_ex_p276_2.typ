// ============================================================
// 练习题图（p276 第 2 题）—— 文件选择对话的状态转移图（马尔可夫链）
// 状态：Start / File / Directory / Filename / OK / Cancel
// 转移概率：0.38、0.50、0.10、0.02、0.45、0.05、0.02、0.05
// 原图：figures/fig_ex_p276_2.png（712×568 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 712
#let H = 568
#let wcm = 14
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 12pt)

// 圆角状态框
#let state(x0, y0, x1, y1, label) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 18 * u, fill: white,
    stroke: (paint: ink, thickness: 1.5pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center",
    text(size: 16pt, weight: "bold", fill: ink, label))
}
// 带实心三角箭头的转移线
#let trans(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: 1.5pt),
    mark: (end: "triangle", fill: ink, size: 13pt, shorten: 1pt))
}
// 转移概率标注
#let prob(x, y, s) = {
  draw.content(P(x, y), anchor: "center", text(size: 15.5pt, weight: "bold", fill: ink, s))
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 状态框 ----------
  state(9, 248, 163, 323, [Start])
  state(265, 10, 420, 85, [File])
  state(265, 168, 420, 243, [Directory])
  state(265, 320, 420, 395, [Filename])
  state(545, 168, 702, 243, [OK])
  state(265, 480, 420, 555, [Cancel])

  // ---------- 转移箭头 ----------
  trans(163, 270, 263, 90)   // Start → File
  trans(163, 285, 263, 208)  // Start → Directory
  trans(163, 300, 263, 343)  // Start → Filename
  trans(163, 312, 263, 490)  // Start → Cancel
  trans(343, 168, 343, 87)   // Directory → File
  trans(343, 243, 343, 318)  // Directory → Filename
  trans(420, 62, 544, 192)   // File → OK
  trans(420, 360, 544, 222)  // Filename → OK

  // ---------- 转移概率 ----------
  prob(185, 147, [0.38])
  prob(243, 258, [0.50])
  prob(243, 315, [0.10])
  prob(182, 442, [0.02])
  prob(381, 142, [0.45])
  prob(381, 275, [0.05])
  prob(503, 94, [0.05])
  prob(503, 325, [0.02])
}, length: 1cm)
