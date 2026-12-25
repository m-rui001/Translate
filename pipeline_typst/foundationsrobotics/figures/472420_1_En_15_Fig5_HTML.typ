// 图 15.5  Sigmoid 激活函数
// 原图 709×323
#import "_kit.typ": *
#fig(709, 323, wcm: 10, h => {
  let (P, rect, txt, ln, pl, arr) = (h.P, h.rect, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  // 坐标框
  rect(96, 4, 702, 248, fill: white, stroke: st(blk, 1.6pt))
  txt(26, 126, "sigmoid(a)", size: 22pt, angle: -90deg)
  txt(398, 308, "a", size: 22pt)
  // 刻度
  for (x, s) in ((116, "−10"), (222, "−5"), (380, "0"), (540, "5"), (694, "10")) {
    ln((x, 248), (x, 254), stroke: st(blk, 1.4pt))
    txt(x, 276, s, size: 22pt)
  }
  for (y, s) in ((240, "0.0"), (124, "0.5"), (12, "1.0")) {
    ln((90, y), (96, y), stroke: st(blk, 1.4pt))
    txt(82, y, s, size: 22pt, anchor: "east")
  }
  // 灰色参考虚线
  ln((98, 126), (700, 126), stroke: st(rgb("#c8c8c8"), 2.2pt, dash: "dashed"))
  ln((382, 8), (382, 246), stroke: st(rgb("#c8c8c8"), 2.2pt, dash: "dashed"))
  // sigmoid 曲线
  let pts = ()
  for i in range(0, 61) {
    let a = -10 + 20 * i / 60
    let y = 1 / (1 + calc.exp(-a))
    let x = 98 + (a + 10) / 20 * 600
    let sy = 246 - y * 238
    pts.push((x, sy))
  }
  pl(pts, stroke: st(blk, 3.2pt))
})
