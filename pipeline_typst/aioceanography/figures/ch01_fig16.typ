// =====================================================================
// 图 ch01_fig16 —— 条件 GAN（cGAN）与深度卷积 GAN（DCGAN）结构对比
// 原图 924×408：a cgan（条件 C 与噪声 Z 分别输入 G/D）与 b dcgan（G/E 与条件）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 408
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

// 竖排小圆点列（噪声/条件向量示意）
#let dots-col = (x, y0, n, fillc) => {
  rect(x - 15, y0 - 12, x + 15, y0 + n * 26 + 4, fill: fillc, stroke: none, radius: 4pt)
  for i in range(n) { circ(x, y0 + 14 + i * 26, 8, fill: white, stroke: 0.6pt) }
}
// 梯形块（G/D/E 模块）
#let trap = (x0, y0, x1, y1, fillc, 标签) => {
  draw.line(P(x0, y0), P(x1, y0 + (y1 - y0) * 0.2), P(x1, y0 + (y1 - y0) * 0.8), P(x0, y1), close: true, fill: fillc, stroke: 0.7pt)
  txt((x0 + x1) / 2, (y0 + y1) / 2, 标签, size: 11pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：a cgan =================
  // 噪声 Z（蓝）与条件 C（绿）
  dots-col(46, 20, 5, rgb("#b7e1f0"))
  txt(16, 232, [噪声 Z], size: 9pt, anchor: "west")
  dots-col(46, 240, 5, rgb("#c7e0a8"))
  txt(72, 356, [条件 C], size: 9pt, anchor: "west")
  // G 与 G(Z|C)
  trap(124, 36, 184, 108, rgb("#b7e1f0"), [G])
  rect(198, 54, 316, 92, fill: rgb("#c8c8c8"), stroke: 0.7pt)
  txt(257, 73, [G(Z|C)], size: 10pt)
  arr((62, 72), (122, 72), stroke: 0.8pt, scale: 0.5)
  arr((184, 72), (198, 72), stroke: 0.8pt, scale: 0.5)
  ln(((316, 73), (344, 140)), stroke: 0.8pt)
  // 条件 C 到 G 与 X
  ln(((62, 292), (100, 292), (100, 100), (124, 100)), stroke: 0.8pt)
  arr((100, 100), (124, 100), stroke: 0.8pt, scale: 0.5)
  arr((104, 292), (198, 292), stroke: 0.8pt, scale: 0.5)
  rect(198, 274, 316, 312, fill: rgb("#c8c8c8"), stroke: 0.7pt)
  txt(257, 293, [X], size: 10pt)
  // D 模块（黄）与输出 Real or Fake
  trap(368, 118, 432, 228, rgb("#ffe599"), [D])
  arr((316, 293), (368, 220), stroke: 0.8pt, scale: 0.5)
  arr((432, 168), (462, 168), stroke: 0.8pt, scale: 0.5)
  txt(468, 154, [真实], size: 10pt, anchor: "west")
  txt(468, 174, [or], size: 10pt, anchor: "west")
  txt(468, 194, [伪造], size: 10pt, anchor: "west")
  txt(250, 384, [a  CGAN], size: 11pt, weight: "bold")

  // ================= 右：b dcgan =================
  // 噪声 Z（蓝，上）与 E(X) 条件（绿，下）
  dots-col(520, 20, 4, rgb("#b7e1f0"))
  txt(486, 160, [噪声 Z], size: 9pt, anchor: "west")
  // 输入槽
  trap(584, 40, 620, 92, rgb("#b7e1f0"), [G])
  rect(632, 46, 700, 84, fill: rgb("#c8c8c8"), stroke: 0.7pt)
  txt(666, 65, [G(Z)], size: 10pt)
  arr((536, 64), (582, 64), stroke: 0.8pt, scale: 0.5)
  arr((620, 64), (632, 64), stroke: 0.8pt, scale: 0.5)
  // 下方 X → E → E(X)
  rect(632, 216, 700, 254, fill: rgb("#c8c8c8"), stroke: 0.7pt)
  txt(666, 235, [X], size: 10pt)
  trap(568, 208, 608, 262, rgb("#b7e1f0"), [E])
  rect(486, 218, 556, 256, fill: rgb("#c7e0a8"), stroke: 0.7pt)
  txt(521, 237, [E(X)], size: 10pt)
  arr((632, 236), (608, 236), stroke: 0.8pt, scale: 0.5)
  arr((568, 236), (556, 236), stroke: 0.8pt, scale: 0.5)
  // D 模块（黄）
  trap(774, 112, 840, 200, rgb("#ffe599"), [D])
  arr((700, 65), (774, 132), stroke: 0.8pt, scale: 0.5)
  arr((700, 235), (774, 184), stroke: 0.8pt, scale: 0.5)
  // 顶部噪声旁路与底部 E(X) 旁路到 D
  ln(((536, 40), (536, 20), (868, 20), (868, 136), (840, 136)), stroke: 0.8pt)
  ln(((520, 270), (520, 300), (868, 300), (868, 180), (840, 180)), stroke: 0.8pt)
  arr((840, 156), (864, 156), stroke: 0.8pt, scale: 0.5)
  txt(870, 142, [真实], size: 10pt, anchor: "west")
  txt(870, 162, [or], size: 10pt, anchor: "west")
  txt(870, 182, [伪造], size: 10pt, anchor: "west")
  txt(690, 384, [b  DCGAN], size: 11pt, weight: "bold")
})
