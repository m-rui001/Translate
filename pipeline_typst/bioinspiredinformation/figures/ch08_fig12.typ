// =====================================================================
//  图 ch08_fig12 —— 9 节点（3×3）忆阻交叉网络电路：各边忆阻器 W_XY 及权重数字
//  （1–8），左上电流源 e，各端接地
//  原图：figures/ch08_fig12.png（685×687），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 687, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 687 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wc = rgb("#222222")

// 水平忆阻器
#let mem-h(x0, x1, y, black-left: false) = {
  draw.rect(P(x0, y - 8), P(x1, y + 8), fill: white, stroke: st(wc, 1.6pt))
  let bw = 10
  if black-left { draw.rect(P(x0, y - 8), P(x0 + bw, y + 8), fill: wc, stroke: none) }
  else { draw.rect(P(x1 - bw, y - 8), P(x1, y + 8), fill: wc, stroke: none) }
  // 内部折线
  let a = if black-left { x0 + bw + 3 } else { x0 + 4 }
  let b = if black-left { x1 - 4 } else { x1 - bw - 3 }
  let mid = (a + b) / 2
  draw.line(P(a, y - 3), P(a, y), P(mid - 6, y), P(mid - 6, y - 4), P(mid + 2, y - 4), P(mid + 2, y + 4), P(mid + 8, y + 4), P(mid + 8, y), P(b, y), P(b, y - 3), stroke: st(wc, 1.3pt))
}
// 竖直忆阻器
#let mem-v(x, y0, y1, black-top: false) = {
  draw.rect(P(x - 8, y0), P(x + 8, y1), fill: white, stroke: st(wc, 1.6pt))
  let bh = 10
  if black-top { draw.rect(P(x - 8, y0), P(x + 8, y0 + bh), fill: wc, stroke: none) }
  else { draw.rect(P(x - 8, y1 - bh), P(x + 8, y1), fill: wc, stroke: none) }
  let a = if black-top { y0 + bh + 4 } else { y0 + 4 }
  let b = if black-top { y1 - 4 } else { y1 - bh - 4 }
  let mid = (a + b) / 2
  draw.line(P(x - 3, a), P(x, a), P(x, mid - 6), P(x - 4, mid - 6), P(x - 4, mid + 2), P(x + 4, mid + 2), P(x + 4, mid + 8), P(x, mid + 8), P(x, b), P(x - 3, b), stroke: st(wc, 1.3pt))
}
// 斜向忆阻器（从 p0 到 p1，黑端在 p1 或 p0）
#let mem-d(p0, p1, black-at: 1) = {
  let (x0, y0) = p0
  let (x1, y1) = p1
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len
  let ny = dx / len
  let w = 9
  // 外框四边形
  pl(((x0 + nx * w, y0 + ny * w), (x1 + nx * w, y1 + ny * w), (x1 - nx * w, y1 - ny * w), (x0 - nx * w, y0 - ny * w)),
    close: true, fill: white, stroke: st(wc, 1.6pt))
  // 黑端
  let bl = 10
  let s = if black-at == 1 { 1 } else { 0 }
  let bx = if black-at == 1 { x1 } else { x0 }
  let by = if black-at == 1 { y1 } else { y0 }
  let ux = dx / len
  let uy = dy / len
  let dir-sign = if black-at == 1 { 1 } else { -1 }
  let c1 = (bx - dir-sign * ux * bl, by - dir-sign * uy * bl)
  pl(((bx + nx * w, by + ny * w), (bx - nx * w, by - ny * w), (c1.at(0) - nx * w, c1.at(1) - ny * w), (c1.at(0) + nx * w, c1.at(1) + ny * w)),
    close: true, fill: wc, stroke: none)
}
// 接地符号
#let gnd(x, y, dir: "下") = {
  if dir == "下" {
    ln((x, y), (x, y + 8), stroke: st(wc, 1.6pt))
    ln((x - 9, y + 8), (x + 9, y + 8), stroke: st(wc, 1.6pt))
    ln((x - 5, y + 13), (x + 5, y + 13), stroke: st(wc, 1.4pt))
    ln((x - 2, y + 17), (x + 2, y + 17), stroke: st(wc, 1.2pt))
  } else if dir == "left" {
    ln((x, y), (x - 8, y), stroke: st(wc, 1.6pt))
    ln((x - 8, y - 9), (x - 8, y + 9), stroke: st(wc, 1.6pt))
    ln((x - 13, y - 5), (x - 13, y + 5), stroke: st(wc, 1.4pt))
    ln((x - 17, y - 2), (x - 17, y + 2), stroke: st(wc, 1.2pt))
  } else if dir == "right" {
    ln((x, y), (x + 8, y), stroke: st(wc, 1.6pt))
    ln((x + 8, y - 9), (x + 8, y + 9), stroke: st(wc, 1.6pt))
    ln((x + 13, y - 5), (x + 13, y + 5), stroke: st(wc, 1.4pt))
  } else if dir == "ul" {
    ln((x, y), (x - 10, y - 10), stroke: st(wc, 1.6pt))
    pl(((x - 10, y - 22), (x - 22, y - 10), (x - 6, y - 8), (x - 8, y - 6)), close: true, fill: wc, stroke: none)
  } else if dir == "ur" {
    ln((x, y), (x + 10, y - 10), stroke: st(wc, 1.6pt))
    pl(((x + 10, y - 22), (x + 22, y - 10), (x + 6, y - 8), (x + 8, y - 6)), close: true, fill: wc, stroke: none)
  } else if dir == "ul2" {
    ln((x, y), (x - 10, y - 10), stroke: st(wc, 1.6pt))
    ln((x - 18, y - 18), (x - 4, y - 10), stroke: st(wc, 1.6pt))
    ln((x - 10, y - 4), (x - 18, y - 18), stroke: st(wc, 1.6pt))
  } else if dir == "ur2" {
    ln((x, y), (x + 10, y - 10), stroke: st(wc, 1.6pt))
    ln((x + 18, y - 18), (x + 4, y - 10), stroke: st(wc, 1.6pt))
    ln((x + 10, y - 4), (x + 18, y - 18), stroke: st(wc, 1.6pt))
  } else if dir == "dl" {
    ln((x, y), (x - 10, y + 10), stroke: st(wc, 1.6pt))
    ln((x - 20, y + 12), (x - 4, y + 20), stroke: st(wc, 1.6pt))
    ln((x - 12, y + 28), (x - 4, y + 12), stroke: st(wc, 1.6pt))
  } else if dir == "dr" {
    ln((x, y), (x + 10, y + 10), stroke: st(wc, 1.6pt))
    ln((x + 20, y + 12), (x + 4, y + 20), stroke: st(wc, 1.6pt))
    ln((x + 12, y + 28), (x + 4, y + 12), stroke: st(wc, 1.6pt))
  } else if dir == "center" {
    ln((x, y), (x + 10, y + 10), stroke: st(wc, 1.6pt))
    ln((x + 22, y + 10), (x + 8, y + 22), stroke: st(wc, 1.6pt))
    ln((x + 6, y + 26), (x + 22, y + 10), stroke: st(wc, 1.6pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 687), fill: white, stroke: none)

  let l1 = 120
  let l2 = 342
  let l3 = 558
  let r1 = 120
  let r2 = 302
  let r3 = 562

  // ================= 导线（先画） =================
  let wire = st(wc, 1.8pt)
  // 网格连线
  ln((l1, r1), (l2, r1), stroke: wire)
  ln((l2, r1), (l3, r1), stroke: wire)
  ln((l1, r1), (l1, r2), stroke: wire)
  ln((l2, r1), (l2, r2), stroke: wire)
  ln((l3, r1), (l3, r2), stroke: wire)
  ln((l1, r2), (l2, r2), stroke: wire)
  ln((l2, r2), (l3, r2), stroke: wire)
  ln((l1, r2), (l1, r3), stroke: wire)
  ln((l2, r2), (l2, r3), stroke: wire)
  ln((l3, r2), (l3, r3), stroke: wire)
  ln((l1, r3), (l2, r3), stroke: wire)
  ln((l2, r3), (l3, r3), stroke: wire)
  // 对角连线
  ln((l1, r2), (l2, r1), stroke: wire)
  ln((l1, r3), (l2, r2), stroke: wire)
  ln((l2, r2), (l3, r2), stroke: wire)
  draw.line(P(l2, r1), P(l2, 0), stroke: wire)
  draw.line(P(l3, r1), P(650, 0), stroke: wire)
  draw.line(P(l1, r2), P(0, r2), stroke: wire)
  draw.line(P(l3, r2), P(685, r2), stroke: wire)
  draw.line(P(l1, r3), P(0, 650), stroke: wire)
  draw.line(P(l2, r3), P(l2, 687), stroke: wire)
  draw.line(P(l3, r3), P(685, 650), stroke: wire)
  // 中心到接地
  draw.line(P(l2, r2), P(448, 440), stroke: wire)
  // 左上电流源
  ln((l1, r1), (l1, 78), stroke: wire)
  circle(88, 56, 22, fill: white, stroke: st(wc, 1.6pt))
  draw.line(P(70, 38), P(106, 74), stroke: st(wc, 1.6pt))
  ln((l1, 78), (106, 72), stroke: wire)
  ln((70, 40), (12, 12), stroke: wire)
  txt(84, 34, [$e$], size: 13pt, style: "italic")
  arr((68, 34), (56, 26), col: wc, t: 1.2pt, scale: 0.3)

  // 节点黑点
  for (x, y) in ((l1, r1), (l2, r1), (l3, r1), (l1, r2), (l2, r2), (l3, r2), (l1, r3), (l2, r3), (l3, r3)) {
    circle(x, y, 5.5, fill: wc, stroke: none)
  }

  // ================= 忆阻器 =================
  // 顶部 W_D（到接地）
  mem-v(l2, 20, 100, black-top: false)
  gnd(l2, 0, dir: "下")
  txt(362, 58, [$W_D$], size: 14pt, style: "italic")
  // W_DG（D 到 G）
  mem-h(400, 490, r1, black-left: false)
  txt(444, 92, [$W_"DG"$], size: 14pt, style: "italic")
  txt(452, 36, [3], size: 15pt)
  // W_G 斜向到右上接地
  mem-d((590, 84), (628, 44), black-at: 0)
  txt(636, 82, [$W_G$], size: 14pt, style: "italic")
  gnd(655, 18, dir: "ur")
  // W_AB
  mem-v(l1, 200, 262, black-top: false)
  txt(58, 234, [$W_"AB"$], size: 14pt, style: "italic")
  txt(134, 236, [1], size: 15pt)
  // W_B（左端口）
  mem-h(40, 104, r2, black-left: false)
  txt(60, 274, [$W_B$], size: 14pt, style: "italic")
  gnd(14, r2, dir: "left")
  // W_BE
  mem-h(194, 240, r2, black-left: false)
  txt(218, 278, [$W_"BE"$], size: 14pt, style: "italic")
  txt(218, 326, [2], size: 15pt)
  // W_EH
  mem-h(402, 488, r2, black-left: false)
  txt(446, 278, [$W_"εH"$], size: 14pt, style: "italic")
  txt(446, 326, [5], size: 15pt)
  // W_H（右端口）
  mem-h(584, 664, r2, black-left: false)
  txt(630, 326, [$W_H$], size: 14pt, style: "italic")
  gnd(670, r2, dir: "right")
  // W_BC
  mem-v(l1, 420, 480, black-top: false)
  txt(66, 454, [$W_"BC"$], size: 14pt, style: "italic")
  txt(134, 452, [1], size: 15pt)
  // W_EF
  mem-v(l2, 420, 470, black-top: false)
  txt(362, 452, [$W_"εF"$], size: 14pt, style: "italic")
  txt(306, 450, [3], size: 15pt)
  // W_IH
  mem-v(l3, 420, 480, black-top: false)
  txt(596, 452, [$W_"IH"$], size: 14pt, style: "italic")
  txt(540, 450, [1], size: 15pt)
  // W_CF
  mem-h(196, 244, r3, black-left: false)
  txt(218, 538, [$W_"CF"$], size: 14pt, style: "italic")
  txt(218, 586, [2], size: 15pt)
  // W_FI
  mem-h(420, 480, r3, black-left: false)
  txt(454, 538, [$W_"FI"$], size: 14pt, style: "italic")
  txt(452, 586, [4], size: 15pt)
  // W_C 斜向到左下接地
  mem-d((50, 588), (98, 628), black-at: 0)
  txt(88, 644, [$W_C$], size: 14pt, style: "italic")
  gnd(20, 646, dir: "ul2")
  // W_F 竖直到下方接地
  mem-v(l2, 596, 668, black-top: false)
  txt(362, 622, [$W_F$], size: 14pt, style: "italic")
  gnd(l2, 676, dir: "下")
  // W_I 斜向到右下接地
  mem-d((592, 588), (634, 632), black-at: 1)
  txt(634, 590, [$W_I$], size: 14pt, style: "italic")
  gnd(656, 654, dir: "dr")
  // 对角 W_BD（标 7）
  mem-d((178, 272), (224, 214), black-at: 1)
  txt(196, 302, [$W_"BD"$], size: 14pt, style: "italic")
  txt(192, 232, [7], size: 15pt)
  // 对角 W_Cε（标 2）
  mem-d((214, 478), (244, 444), black-at: 1)
  txt(206, 450, [$W_"Cε"$], size: 14pt, style: "italic")
  txt(230, 482, [2], size: 15pt)
  // 对角 W_εG（标 8）到中心接地
  mem-d((350, 352), (404, 400), black-at: 1)
  txt(390, 356, [$W_"εG"$], size: 14pt, style: "italic", angle: 42deg)
  txt(346, 392, [8], size: 15pt)
  gnd(448, 440, dir: "center")
  // 中上竖直 W_ED（标 3）
  mem-v(l2, 240, 290, black-top: true)
  txt(362, 270, [$W_"ED"$], size: 14pt, style: "italic")
  txt(306, 254, [3], size: 15pt)
  // 右上竖直 W_HG（标 3）
  mem-v(l3, 232, 290, black-top: true)
  txt(596, 262, [$W_"HG"$], size: 14pt, style: "italic")
  txt(540, 250, [3], size: 15pt)
})
