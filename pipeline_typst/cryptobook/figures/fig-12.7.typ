// 图 12.7：MD 哈希函数的第 i 块压缩结构（z 经 W 与 H 两个压缩函数与 r 混淆，输出 x）
#set page(width: 14cm, height: 7.08cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 924.0
#let P(x, y) = (x * u, -y * u)
// 粗箭头：杆 + 实心三角头，按原图像素坐标绘制
#let barr(x1, y1, x2, y2, thick: 1.8pt, hl: 11, hw: 5) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(x1, y1), P(x2 - ux * (hl - 1), y2 - uy * (hl - 1)), stroke: (paint: black, thickness: thick))
  draw.line(
    P(x2, y2),
    P(x2 - ux * hl - uy * hw, y2 - uy * hl + ux * hw),
    P(x2 - ux * hl + uy * hw, y2 - uy * hl - ux * hw),
    close: true, fill: black, stroke: none,
  )
}
// 带竖线端点的尺寸标注线
#let dim(x1, x2, y, label) = {
  draw.line(P(x1, y - 8), P(x1, y + 8), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(x2, y - 8), P(x2, y + 8), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(x1, y), P(x2, y), stroke: (paint: black, thickness: 0.8pt))
  draw.content(P((x1 + x2) / 2, y - 16), label)
}
// 异或符号圆圈
#let xor(cx, cy, r: 10) = {
  draw.circle(P(cx, cy), radius: r * u, stroke: (paint: black, thickness: 1.0pt), fill: white)
  draw.line(P(cx - 6, cy), P(cx + 6, cy), stroke: (paint: black, thickness: 1.0pt))
  draw.line(P(cx, cy - 6), P(cx, cy + 6), stroke: (paint: black, thickness: 1.0pt))
}

#canvas({
  draw.rect(P(0, 0), P(924, 467), fill: white, stroke: none)
  // ---- 顶部：z 块 ----
  dim(295, 895, 58, text(size: 10pt)[$(t - h - 8)$ 位])
  draw.content(P(232, 90), text(size: 10pt)[$z :=$])
  draw.rect(P(295, 82), P(450, 115), stroke: (paint: black, thickness: 1.2pt), fill: white)
  draw.rect(P(450, 82), P(735, 115), stroke: (paint: black, thickness: 1.2pt), fill: white)
  draw.rect(P(735, 82), P(895, 115), stroke: (paint: black, thickness: 1.2pt), fill: white)
  draw.content(P(372, 99), text(size: 10pt)[$d$])
  draw.content(P(592, 99), text(size: 10pt)[00 00 00 ... 00 00 01])
  draw.content(P(815, 99), text(size: 10pt)[$m$])
  // z 块底部的托线
  draw.line(P(295, 118), P(304, 132), P(886, 132), P(895, 118), stroke: (paint: black, thickness: 0.9pt))
  // ---- r 块 ----
  dim(145, 300, 175, text(size: 10pt)[$h$ 位])
  draw.rect(P(145, 200), P(305, 233), stroke: (paint: black, thickness: 1.2pt), fill: white)
  draw.content(P(225, 217), text(size: 10pt)[$r$])
  // ---- 压缩函数 W ----
  draw.circle(P(430, 217), radius: 14 * u, stroke: (paint: black, thickness: 1.5pt), fill: white)
  draw.content(P(430, 217), text(size: 11pt)[$W$])
  barr(305, 216, 414, 216)
  barr(446, 216, 580, 216)
  xor(595, 216)
  // 从 z 到第一个异或
  barr(595, 132, 595, 204)
  // ---- 压缩函数 H 与第二个异或 ----
  xor(230, 284)
  draw.circle(P(440, 284), radius: 14 * u, stroke: (paint: black, thickness: 1.5pt), fill: white)
  draw.content(P(440, 284), text(size: 11pt)[$H$])
  barr(595, 284, 456, 284)
  barr(424, 284, 242, 284)
  // 从第一个异或向下到 z'
  barr(595, 226, 595, 340)
  // 从 r 向下经第二个异或到 r'
  barr(230, 233, 230, 272)
  barr(230, 296, 230, 340)
  // ---- 底部：x 块 ----
  draw.content(P(62, 355), text(size: 10pt)[$x :=$])
  draw.rect(P(95, 340), P(150, 373), stroke: (paint: black, thickness: 1.2pt), fill: white)
  draw.rect(P(150, 340), P(300, 373), stroke: (paint: black, thickness: 1.2pt), fill: white)
  draw.rect(P(300, 340), P(900, 373), stroke: (paint: black, thickness: 1.2pt), fill: white)
  draw.content(P(122, 356), text(size: 10pt)[$00$])
  draw.content(P(225, 356), text(size: 10pt)[$r'$])
  draw.content(P(600, 356), text(size: 10pt)[$z'$])
  // 8 位尺寸标注与底部 t 位尺寸标注
  draw.line(P(95, 302), P(95, 318), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(145, 302), P(145, 318), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(95, 310), P(145, 310), stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(120, 300), text(size: 10pt)[$8$])
  draw.line(P(95, 392), P(95, 408), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(900, 392), P(900, 408), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(95, 400), P(900, 400), stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(497, 388), text(size: 10pt)[$t$ 位])
})
