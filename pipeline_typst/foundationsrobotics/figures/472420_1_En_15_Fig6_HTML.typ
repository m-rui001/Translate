// 图 15.6  ReLU 激活函数
// 原图 706×321
#import "_kit.typ": *
#fig(706, 321, wcm: 10, h => {
  let (P, rect, txt, ln, pl) = (h.P, h.rect, h.txt, h.ln, h.pl)
  let blk = rgb("#111111")
  rect(96, 4, 700, 246, fill: white, stroke: st(blk, 1.6pt))
  txt(26, 125, "ReLU(a)", size: 22pt, angle: -90deg)
  txt(398, 306, "a", size: 22pt)
  // x 轴刻度（-1..1 映射到 118..686）
  let X(a) = 118 + (a + 1) / 2 * 568
  let Y(v) = 238 - v * 226
  for (a, s) in ((-1.0, "−1.0"), (-0.5, "−0.5"), (0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0")) {
    ln((X(a), 246), (X(a), 252), stroke: st(blk, 1.4pt))
    txt(X(a), 274, s, size: 22pt)
  }
  for (v, s) in ((0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0")) {
    ln((90, Y(v)), (96, Y(v)), stroke: st(blk, 1.4pt))
    txt(82, Y(v), s, size: 22pt, anchor: "east")
  }
  // 灰色参考虚线
  ln((X(0), 8), (X(0), 244), stroke: st(rgb("#c8c8c8"), 2.2pt, dash: "dashed"))
  ln((98, Y(0)), (698, Y(0)), stroke: st(rgb("#c8c8c8"), 2.2pt, dash: "dashed"))
  // ReLU 折线
  pl(((X(-1), Y(0)), (X(0), Y(0)), (X(1), Y(1))), stroke: st(blk, 3.2pt))
})
