// =====================================================================
// 图 2.77 —— 流感病毒的复制周期（6 个步骤）
// 原图：2.77.jpg（866×680）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 866
#let H = 680
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

#let cellf = rgb("#cfe8f0")
#let cellb = rgb("#a88ab0")
#let nucf = rgb("#c8a8d8")
#let nucb = rgb("#8a6ab0")
#let rna = rgb("#3a8a8a")
#let red = rgb("#c83232")
#let gray = rgb("#7a7a7a")
#let boxbg = rgb("#fbeeda")
#let virc = rgb("#e8d8e0")
#let vird = rgb("#9a7a8a")

#let cell(cx, cy, rx: 130, ry: 76, nucx: -70) = {
  let pts = range(48).map(i => {
    let t = i / 48 * 2 * calc.pi
    (cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  curve(pts, fill: cellf, stroke: st(cellb, 2.4pt), close: true)
  // 细胞核
  circle(cx + nucx, cy + 4, 34, fill: nucf, stroke: st(nucb, 2pt))
}
#let virus(cx, cy, r: 30) = {
  // 包膜刺突
  for i in range(14) {
    let a = i * 360 / 14 * 1deg
    let x0 = cx + r * calc.cos(a)
    let y0 = cy + r * calc.sin(a)
    let x1 = cx + (r + 9) * calc.cos(a)
    let y1 = cy + (r + 9) * calc.sin(a)
    draw.line(P(x0, y0), P(x1, y1), stroke: st(vird, 2.6pt))
    circle(x1, y1, 3, fill: virc, stroke: st(vird, 1pt))
  }
  circle(cx, cy, r, fill: virc, stroke: st(vird, 2pt))
  // 内部 RNA 片段
  for i in range(6) {
    let a = i * 1.05
    curve(((cx - 14 + i * 4, cy - 14 + i * 5), (cx - 10 + i * 4 + 6 * calc.sin(a), cy - 8 + i * 5),
           (cx - 14 + i * 4, cy - 2 + i * 5)), stroke: st(rna, 2.6pt))
  }
}
#let rnaseg(x, y, h: 30) = {
  for i in range(6) {
    let yy = y - h / 2 + i * h / 6
    curve(((x, yy), (x + 5, yy + 3), (x, yy + 5)), stroke: st(rna, 2.8pt))
  }
}
#let garr(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(gray, 5pt),
    mark: (end: "triangle", fill: gray, scale: 1.9))
#let numbox(x, y, w, h, n, lines) = {
  rect(x, y, x + w, y + h, fill: boxbg, stroke: st(rgb("#f0e0b8"), 0.6pt), radius: 3pt)
  circle(x + 16, y + 18, 11, fill: rgb("#fbe8d0"), stroke: st(rgb("#a86828"), 1.1pt))
  txt(x + 16, y + 17, str(n), size: 8.6pt, weight: "bold")
  for i in range(lines.len()) {
    txt(x + 34, y + 8 + i * 18, lines.at(i), size: 7.2pt, anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部标注 =================
  txt(46, 12, [细胞核], size: 8.4pt)
  draw.line(P(72, 22), P(84, 86), stroke: st(ink, 1.1pt))
  txt(178, 8, [流感病毒], size: 8.4pt)
  draw.line(P(202, 18), P(142, 46), stroke: st(ink, 1.1pt))
  txt(336, 38, [上皮细胞], size: 8.4pt)
  draw.line(P(328, 46), P(240, 86), stroke: st(ink, 1.1pt))

  // ================= 上排 3 个细胞 =================
  // 1 吸附
  cell(150, 132, rx: 132, ry: 80, nucx: -72)
  virus(122, 46, r: 28)
  // 2 内吞
  cell(432, 150, rx: 122, ry: 64, nucx: -60)
  virus(472, 154, r: 32)
  // 3 融合与脱壳，RNA 释放
  cell(722, 150, rx: 122, ry: 64, nucx: -82)
  // 融合中的病毒囊泡
  circle(740, 150, 40, fill: virc, stroke: st(vird, 2pt))
  circle(740, 150, 30, fill: rgb("#f0e4ea"), stroke: none)
  for i in range(10) {
    let a = i * 36deg + 10deg
    draw.line(P(740 + 40 * calc.cos(a), 150 + 40 * calc.sin(a)), P(740 + 50 * calc.cos(a), 150 + 50 * calc.sin(a)),
              stroke: st(vird, 2.4pt))
  }
  // 释放的 RNA 进入胞质
  rnaseg(646, 168, h: 34)
  garr((288, 132), (306, 132))
  garr((560, 150), (594, 150))
  // 向下箭头
  garr((722, 232), (722, 276))

  // ================= 下排 3 个细胞（自右向左）=================
  // 4 RNA 进入核内复制
  cell(722, 400, rx: 122, ry: 64, nucx: -82)
  rnaseg(642, 400, h: 40)
  // 红色弯箭头（RNA 进入核）
  curve(((682, 424), (666, 436), (650, 426)), stroke: st(red, 3pt))
  pl(((640, 420), (654, 420), (650, 434)), fill: red, stroke: none, close: true)
  // 5 翻译病毒蛋白
  cell(462, 420, rx: 126, ry: 72, nucx: -80)
  rnaseg(384, 420, h: 44)
  // 红色箭头：核内 RNA → 胞质 → 组装
  curve(((404, 384), (420, 356), (466, 348)), stroke: st(red, 3.2pt))
  pl(((478, 346), (462, 340), (464, 354)), fill: red, stroke: none, close: true)
  curve(((384, 456), (388, 476), (414, 474)), stroke: st(red, 3.2pt))
  pl(((424, 470), (412, 464), (408, 478)), fill: red, stroke: none, close: true)
  // 胞质中散落的病毒蛋白小圆（粉/青小颗粒）
  for (x, y) in ((500, 386), (516, 400), (530, 380), (546, 398), (510, 416), (540, 420), (560, 392), (566, 414)) {
    circle(x, y, 4.4, fill: if calc.rem(x, 3) == 0 { virc } else { rgb("#c8a0a0") }, stroke: st(vird, 1pt))
  }
  txt(428, 360, [组装], size: 8.4pt)
  txt(398, 492, [RNA 基因组], size: 8.4pt)
  // 6 新病毒粒子组装并释放
  cell(206, 432, rx: 134, ry: 84, nucx: -74)
  rnaseg(144, 438, h: 36)
  // 胞质内组装中的病毒
  virus(236, 368, r: 24)
  virus(304, 402, r: 24)
  // 释放到胞外的两个病毒
  virus(190, 296, r: 22)
  virus(248, 282, r: 20)
  // 红色弯箭头（自核内 RNA → 胞质 → 胞外）
  curve(((162, 398), (176, 360), (218, 336)), stroke: st(red, 3.2pt))
  pl(((228, 332), (212, 328), (216, 342)), fill: red, stroke: none, close: true)
  curve(((162, 462), (196, 476), (228, 452)), stroke: st(red, 3.2pt))
  pl(((236, 444), (222, 440), (228, 454)), fill: red, stroke: none, close: true)
  // 释放小颗粒
  for (x, y) in ((280, 462), (300, 450), (290, 478), (262, 484)) {
    circle(x, y, 4.2, fill: virc, stroke: st(vird, 1pt))
  }
  garr((588, 400), (542, 400))
  garr((320, 424), (272, 424))

  // ================= 底部 6 个说明框 =================
  numbox(6, 286, 328, 96, 1, ("流感病毒附着于", "靶上皮细胞。"))
  numbox(356, 266, 220, 76, 2, ("细胞通过内吞作用", "吞入病毒。"))
  numbox(586, 266, 226, 76, 3, ("融合与脱壳：", "病毒 RNA 释放。"))
  numbox(692, 382, 170, 112, 4, ("病毒 RNA 进入", "细胞核，由病毒", "RNA 聚合酶", "复制。"))
  numbox(388, 504, 240, 76, 5, ("病毒 mRNA 用于", "合成病毒蛋白。"))
  numbox(6, 506, 348, 140, 6, ("新病毒颗粒形成并释放到", "细胞外液中。该细胞在", "此过程中未被杀死，", "继续产生新病毒。"))
})
