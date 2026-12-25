// =====================================================================
// 图 4.1  后鞭毛生物/真菌及卵菌主要类群系统发生树
// 原图 810 x 874 px；坐标沿用原图像素（左上原点，y 向下）。
// 左侧黑色拓扑树，右侧彩色类群色块 + 各门代表结构线描图。
// =====================================================================
#set page(width: 13cm, height: 14.03cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 810
#let H = 874
#let u = 13cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, bold: false, anchor: "west") = draw.content(
  P(x, y), text(size: size, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 1pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1.2pt + rgb("#333333"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.2pt + rgb("#333333")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

#context canvas({
  draw.rect((0pt, 0pt), (13cm, -14.03cm), fill: white, stroke: none)

  // ===================== 1. 类群色块 =====================
  draw.rect(P(285, 6), P(782, 236), fill: rgb("#afd5d5"), stroke: none)     // Basidiomycota + Ascomycota
  draw.rect(P(285, 246), P(782, 366), fill: rgb("#9a9ea4"), stroke: none)   // Kickxellomycotina
  draw.rect(P(285, 377), P(782, 491), fill: rgb("#acbe6a"), stroke: none)   // Blastocladiomycota
  draw.rect(P(285, 506), P(782, 716), fill: rgb("#7fa1bc"), stroke: none)   // Neocallimastigomycota + Chytridiomycota
  draw.rect(P(285, 741), P(782, 865), fill: rgb("#bc9993"), stroke: none)   // Oomycota

  // ===================== 2. 系统发生树 =====================
  let w = 4.2 * px
  draw.line(P(4, 512), P(52, 512), stroke: w + black)
  draw.line(P(52, 314), P(52, 709), stroke: w + black)
  draw.line(P(52, 314), P(157, 314), stroke: w + black)
  draw.line(P(157, 206), P(157, 422), stroke: w + black)
  draw.line(P(157, 206), P(204, 206), stroke: w + black)
  draw.line(P(204, 104), P(204, 296), stroke: w + black)
  draw.line(P(204, 104), P(252, 104), stroke: w + black)
  draw.line(P(204, 296), P(285, 296), stroke: w + black)
  draw.line(P(252, 42), P(252, 170), stroke: w + black)
  draw.line(P(252, 42), P(285, 42), stroke: w + black)
  draw.line(P(252, 170), P(285, 170), stroke: w + black)
  draw.line(P(157, 422), P(285, 422), stroke: w + black)
  draw.line(P(52, 708), P(100, 708), stroke: w + black)
  draw.line(P(100, 612), P(100, 802), stroke: w + black)
  draw.line(P(100, 612), P(148, 612), stroke: w + black)
  draw.line(P(148, 550), P(148, 676), stroke: w + black)
  draw.line(P(148, 550), P(285, 550), stroke: w + black)
  draw.line(P(148, 676), P(285, 676), stroke: w + black)
  draw.line(P(100, 802), P(285, 802), stroke: w + black)

  // ===================== 3. 类群名称 =====================
  let bold-sans = (font: "Noto Sans SC", weight: "bold", size: 12.5pt)
  draw.content(P(330, 42), text(..bold-sans, [Basidiomycota]), anchor: "west")
  draw.content(P(330, 170), text(..bold-sans, [Ascomycota]), anchor: "west")
  draw.content(P(330, 296), text(..bold-sans, [Kickxellomycotina]), anchor: "west")
  draw.content(P(330, 422), text(..bold-sans, [Blastocladiomycota]), anchor: "west")
  draw.content(P(330, 550), text(..bold-sans, [Neocallimastigomycota]), anchor: "west")
  draw.content(P(330, 676), text(..bold-sans, [Chytridiomycota]), anchor: "west")
  draw.content(P(330, 802), text(..bold-sans, [Oomycota]), anchor: "west")

  // ===================== 4. 代表形态线描（右侧） =====================
  let g1 = rgb("#c9c9c6")
  let g2 = rgb("#9a9a96")
  // --- Basidiomycota：担子 + 4 个小梗与担孢子 ---
  blob(((692, 118), (686, 86), (690, 52), (704, 30), (724, 22), (740, 32), (748, 56), (746, 86), (742, 118), (730, 126), (716, 126), (704, 126)), fill: g1, stroke: 1.4pt + rgb("#444444"))
  for p in ((704, 24), (716, 12), (734, 10), (746, 22)) {
    curve(((p.at(0), 46), (p.at(0) - 4, 26), (p.at(0), 14)), stroke: 2pt + rgb("#444444"))
    ell(p.at(0), 12, 6, 8, fill: g1, stroke: rgb("#444444"), sw: 1pt)
  }
  // --- Ascomycota：分生孢子梗（顶囊 + 辐射孢子链）---
  curve(((716, 236), (716, 210), (718, 190), (720, 170)), stroke: 3pt + rgb("#555555"))
  ell(722, 170, 12, 16, fill: g1, stroke: rgb("#444444"), sw: 1.2pt)
  for k in range(11) {
    let a = (188 + k * 16) * 1deg
    for j in range(5) {
      let r = 18 + j * 9
      circ(722 + calc.cos(a) * r, 170 + calc.sin(a) * r, 5.2, fill: g1, stroke: rgb("#444444"), sw: 0.9pt)
    }
  }
  ell(716, 228, 22, 10, fill: g1, stroke: rgb("#444444"), sw: 1.2pt)
  // --- Kickxellomycotina：分枝孢子梗 + 梳状小孢子囊 ---
  curve(((716, 356), (716, 326), (714, 300), (716, 276)), stroke: 2.4pt + rgb("#555555"))
  curve(((716, 310), (706, 286), (694, 266)), stroke: 2pt + rgb("#555555"))
  curve(((716, 300), (728, 276), (738, 258)), stroke: 2pt + rgb("#555555"))
  curve(((716, 322), (700, 304), (678, 292)), stroke: 2pt + rgb("#555555"))
  // 梳状小孢子囊（带横齿的棒）
  for p in ((694, 266, -60deg), (738, 258, -54deg), (678, 292, -80deg), (748, 286, -40deg)) {
    let r = p.at(2) / 1deg * calc.pi / 180
    for j in range(7) {
      let t = (j - 3) * 8
      let cx = p.at(0) + calc.cos(r) * t
      let cy = p.at(1) + calc.sin(r) * t
      draw.line(P(cx, cy), P(cx + calc.cos(r + 1.2) * 20, cy + calc.sin(r + 1.2) * 20), stroke: 2pt + rgb("#444444"))
      draw.line(P(cx, cy), P(cx + calc.cos(r - 1.2) * 20, cy + calc.sin(r - 1.2) * 20), stroke: 2pt + rgb("#444444"))
    }
  }
  // --- Blastocladiomycota：孢子囊 + 假根 ---
  blob(((712, 388), (728, 382), (744, 396), (748, 430), (742, 462), (726, 474), (710, 462), (704, 430)), fill: rgb("#9a9a62"), stroke: 1.6pt + rgb("#444444"))
  for row in range(7) {
    for col in range(2) {
      circ(718 + col * 14 + calc.rem(row, 2) * 4, 398 + row * 10, 4.5, fill: rgb("#d9d9a8"), stroke: rgb("#444444"), sw: 0.8pt)
    }
  }
  // 基部柄与假根
  curve(((726, 474), (724, 486), (722, 496)), stroke: 3pt + rgb("#555555"))
  for k in range(6) {
    let a = (220 + k * 26) * 1deg
    curve(((722, 496), (722 + calc.cos(a) * 22, 496 - calc.sin(a) * 16), (722 + calc.cos(a) * 42, 496 - calc.sin(a) * 14)), stroke: 2pt + rgb("#555555"))
  }
  // --- Neocallimastigomycota：分枝假根 + 3 个孢子囊 ---
  curve(((690, 590), (708, 566), (724, 548), (742, 530)), stroke: 3pt + rgb("#555555"))
  for p in ((724, 548, 10), (742, 530, 10), (706, 572, 8)) {
    circ(p.at(0), p.at(1), p.at(2), fill: rgb("#8a9aa8"), stroke: rgb("#333333"), sw: 1.2pt)
    circ(p.at(0) + 6, p.at(1) - 8, 14, fill: rgb("#8a9aa8"), stroke: rgb("#333333"), sw: 1.4pt)
  }
  for k in range(5) {
    let a = (200 + k * 30) * 1deg
    curve(((690, 590), (690 + calc.cos(a) * 18, 590 - calc.sin(a) * 12 - 6), (690 + calc.cos(a) * 38, 590 - calc.sin(a) * 20 + 4)), stroke: 2pt + rgb("#555555"))
  }
  // --- Chytridiomycota：球形孢子囊（黄褐，带孔）+ 假根 ---
  blob(((704, 700), (724, 678), (762, 672), (786, 690), (792, 720), (780, 742), (750, 748), (722, 740), (704, 720)), fill: rgb("#b8a84a"), stroke: 1.6pt + rgb("#444444"))
  for p in ((728, 700), (752, 692), (774, 706), (736, 724), (762, 724), (780, 730)) {
    circ(p.at(0), p.at(1), 6, fill: rgb("#6e5a1c"))
  }
  for k in range(6) {
    let a = (210 + k * 26) * 1deg
    curve(((716, 738), (716 + calc.cos(a) * 14, 738 - calc.sin(a) * 16), (716 + calc.cos(a) * 28, 738 - calc.sin(a) * 30)), stroke: 1.8pt + rgb("#555555"))
  }
  // --- Oomycota：藏卵器（多枚卵球）+ 雄器 ---
  blob(((706, 762), (730, 750), (764, 752), (788, 770), (792, 800), (774, 826), (742, 834), (714, 822), (700, 796)), fill: rgb("#9a9a9a"), stroke: 1.6pt + rgb("#444444"))
  for p in ((728, 776), (752, 768), (774, 782), (730, 804), (754, 800), (772, 810), (748, 820)) {
    circ(p.at(0), p.at(1), 10, fill: rgb("#d4d4d0"), stroke: rgb("#444444"), sw: 1pt)
  }
  // 雄器（附着的长条）与菌丝
  blob(((744, 834), (762, 842), (784, 860), (770, 866), (746, 852), (736, 840)), fill: rgb("#c4c4c0"), stroke: 1.4pt + rgb("#444444"))
  blob(((706, 804), (690, 826), (676, 852), (668, 860), (680, 862), (698, 836), (716, 814)), fill: rgb("#c4c4c0"), stroke: 1.4pt + rgb("#444444"))
  curve(((760, 760), (772, 748), (782, 752)), stroke: 2pt + rgb("#555555"))
})
