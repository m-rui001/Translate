// ============================================================
//  图 4.8（原 ch04_fig8.png） 染色质与核小体结构（黑底三维渲染示意图，
//  以矢量球体/管状环示意近似；承蒙 Joseph Roland 惠允）。
//  原图 862×684；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 862
#let H = 684
#let wcm = 15
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: rgb("#050505"), stroke: none)

  let dna-d = rgb("#5d5a18")
  let dna-l = rgb("#a7a33a")
  let red = rgb("#a6403a")
  let yellow = rgb("#c7bf4a")
  let green = rgb("#7d9a5a")
  let blue = rgb("#4f6f9e")
  let purple = rgb("#7a5a8e")

  // 组蛋白球体（带高光）
  let hist(x, y, r, col) = {
    circle(x, y, r, fill: col, stroke: none)
    rect(x - r * 0.55, y - r * 0.55, x - r * 0.1, y - r * 0.1, fill: luma(255, 35%), stroke: none, radius: r * 0.22)
  }
  // DNA 管状环绕（深色底 + 亮色高光）
  let dna-ring(cx, cy, rx, ry, w) = {
    ellipse(cx, cy, rx, ry, fill: none, stroke: st(dna-d, w + 4pt))
    ellipse(cx, cy, rx, ry, fill: none, stroke: st(dna-l, w))
  }

  // ---------- 左上：单个核小体（局部放大）----------
  dna-ring(112, 130, 62, 40, 8pt)
  hist(96, 108, 24, red)
  hist(132, 108, 23, yellow)
  hist(90, 145, 23, green)
  hist(130, 148, 24, blue)

  // ---------- 右上：染色质纤维（串珠）----------
  curve(((560, 175), (600, 130), (660, 90), (720, 70), (780, 110), (820, 160)), stroke: st(dna-d, 13pt))
  curve(((560, 175), (600, 130), (660, 90), (720, 70), (780, 110), (820, 160)), stroke: st(dna-l, 8pt))
  let bead-colors = (blue, green, red, yellow, purple, red, green, blue)
  let bead-pts = ((575, 165), (610, 132), (648, 105), (688, 85), (728, 78), (765, 92), (795, 120), (818, 152))
  for (i, pt) in bead-pts.enumerate() {
    hist(pt.at(0), pt.at(1), 23, bead-colors.at(calc.rem(i, bead-colors.len())))
  }
  // 右上大球（近景核小体核心）
  hist(690, 208, 52, red)
  hist(628, 190, 40, green)
  hist(590, 205, 32, blue)
  hist(748, 188, 38, yellow)

  // ---------- 下方：大核小体（组蛋白八聚体 + DNA 双圈）----------
  // 后圈 DNA
  dna-ring(370, 432, 232, 126, 12pt)
  // 八聚体球体
  hist(355, 356, 58, red)
  hist(440, 356, 52, yellow)
  hist(448, 438, 58, green)
  hist(378, 470, 60, blue)
  hist(300, 452, 56, purple)
  hist(286, 384, 54, blue)
  hist(360, 420, 50, red)
  hist(415, 405, 44, yellow)
  // 前圈 DNA 半环（盖在球体前方）
  curve(((165, 474), (230, 540), (360, 566), (492, 528), (560, 462)), stroke: st(dna-d, 20pt))
  curve(((165, 474), (230, 540), (360, 566), (492, 528), (560, 462)), stroke: st(dna-l, 13pt))
  // 核小体伸出的连接 DNA 与组蛋白尾巴
  ln((565, 468), (700, 430), stroke: st(dna-d, 15pt))
  ln((565, 468), (700, 430), stroke: st(dna-l, 9pt))
  // 细黑线（原图的纤维/尾巴）
  for p in ((110, 150), (130, 170), (470, 330), (500, 300), (540, 280)) {
    ln(p, (p.at(0) + 14, p.at(1) - 60), stroke: st(luma(220), 1.0pt))
  }

  // ---------- 白色标注（对应原图 DNA / packaging proteins / nucleosome）----------
  txt(415, 118, [DNA], size: 11pt, fill: white, weight: "bold")
  ln((445, 128), (520, 158), stroke: st(white, 1.0pt))
  // 包装蛋白引线（指向核小体球体）
  txt(438, 238, [包装蛋白], size: 11pt, fill: white, weight: "bold")
  ln((438, 258), (350, 335), stroke: st(white, 1.0pt))
  ln((468, 258), (425, 330), stroke: st(white, 1.0pt))
  // 右侧花括号与“核小体（1 个包装单元）”说明
  pl(((560, 330), (585, 330), (585, 560), (560, 560)), stroke: st(white, 2.2pt))
  mtext(745, 425, ([核小体], [（1 个包装单元）]), dy: 32, size: 11pt, fill: white)
  txt(830, 475, [DNA], size: 11pt, fill: white, weight: "bold")
}, length: 1cm))
