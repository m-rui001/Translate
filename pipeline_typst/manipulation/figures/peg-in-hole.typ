// =====================================================================
// peg-in-hole —— 轴孔配合截面示意（含黑色嵌件与点状填充机体）
// 原图：pipeline_typst/manipulation/figures/peg-in-hole.png（417×315 px）
// 黑点填充区域用确定性伪随机小圆点模拟（矢量点阵，非位图）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 417
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 315 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")

// 在矩形区域内撒点（确定性抖动）
#let stipple(x1, y1, x2, y2, step: 6.2) = {
  let nx = int((x2 - x1) / step)
  let ny = int((y2 - y1) / step)
  for i in range(nx + 1) {
    for j in range(ny + 1) {
      let jx = calc.rem(i * 13 + j * 7, 5) - 2
      let jy = calc.rem(i * 5 + j * 11, 5) - 2
      let x = x1 + i * step + jx * 0.9
      let y = y1 + j * step + jy * 0.9
      if x < x2 and y < y2 {
        draw.circle(P(x, y), radius: 1.25 * u * 1cm, fill: black, stroke: none)
      }
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(417, 315), fill: white, stroke: none)

  // ---- 点状填充机体 ----
  stipple(55, 130, 150, 168)
  stipple(108, 165, 150, 272)
  stipple(150, 266, 282, 286)
  stipple(282, 130, 385, 168)
  stipple(282, 165, 336, 272)

  // 机体内孔轮廓（左侧与底部）
  draw.line(P(55, 130), P(150, 130), stroke: 3.2pt)
  draw.line(P(150, 130), P(150, 268), stroke: 2.6pt)
  draw.line(P(150, 268), P(285, 268), stroke: 3.2pt)
  draw.line(P(285, 130), P(385, 130), stroke: 3.2pt)

  // ---- 黑色嵌件：左侧 T 形件 ----
  draw.rect(P(155, 142), P(181, 258), fill: black, stroke: none)
  draw.rect(P(150, 138), P(191, 154), fill: black, stroke: none)
  // ---- 黑色嵌件：右侧大矩形 + 顶部杆 ----
  draw.rect(P(222, 56), P(272, 206), fill: black, stroke: none)
  draw.rect(P(238, 0), P(255, 56), fill: black, stroke: none)

  // ---- 柱塞外轮廓（白底） ----
  draw.line(P(145, 62), P(145, 262), stroke: 2.2pt)
  draw.line(P(282, 40), P(282, 262), stroke: 2.2pt)
  // 顶部椭圆边缘（上后弧 + 下前弧）
  let rim-top = range(9).map(i => {
    let t = calc.pi * i / 8
    P(213.5 + 68.5 * calc.cos(t), 62 - 26 * calc.sin(t))
  })
  draw.line(..rim-top, stroke: 2.2pt)
  let rim-front = range(9).map(i => {
    let t = -calc.pi * i / 8
    P(213.5 + 68.5 * calc.cos(t), 62 + 14 * calc.sin(t))
  })
  draw.line(..rim-front, stroke: 2.2pt)

  // ---- 中心点划线 ----
  draw.line(P(212, 0), P(212, 300), stroke: (paint: black, thickness: 1.1pt, dash: "dash-dotted"))

  // ---- 载荷箭头 C ----
  draw.line(P(60, 88), P(112, 88), stroke: 1.6pt)
  draw.line(P(121, 88), P(104, 78), stroke: 2.2pt)
  draw.line(P(121, 88), P(104, 98), stroke: 2.2pt)
  draw.line(P(176, 88), P(146, 88), stroke: 1.6pt)
  draw.line(P(139, 88), P(156, 78), stroke: 2.2pt)
  draw.line(P(139, 88), P(156, 98), stroke: 2.2pt)
  draw.content(P(103, 86), text(size: 16pt, weight: "bold")[C], anchor: "center")
})
