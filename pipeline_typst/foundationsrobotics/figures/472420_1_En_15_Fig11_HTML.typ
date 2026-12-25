// 图 15.11  最大池化（2×2 池化窗，步长 2）
// 原图 594×376
#import "_kit.typ": *
#fig(594, 376, wcm: 11, h => {
  let (P, rect, txt, ln, pl, arr) = (h.P, h.rect, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  // 输入 6×6 网格
  let gx = 4
  let gy = 4
  let cs = 54
  let vals = (
    ("0.1", "0", "0.1", "0.1", "0.1", "0.2"),
    ("0", "0", "0", "0.1", "0.2", "0.3"),
    ("0.1", "0.1", "0.2", "0.3", "0.3", "0.3"),
    ("0", "0", "0", "0.1", "0.2", "0.2"),
    ("0", "0", "0", "0", "0", "0.2"),
    ("0", "0", "0", "0", "0", "0.1"),
  )
  for r in range(0, 6) {
    for c in range(0, 6) {
      let v = float(vals.at(r).at(c))
      let sh = if v < 0.05 { 255 } else { 255 - int(v * 160) }
      let col = rgb(sh, sh, sh)
      rect(gx + c * cs, gy + r * cs, gx + (c + 1) * cs, gy + (r + 1) * cs, fill: col, stroke: st(blk, 2pt))
      txt(gx + c * cs + cs / 2, gy + r * cs + cs / 2, vals.at(r).at(c), size: 21pt)
    }
  }
  // 2×2 池化窗（粗黑框，右上四个）
  for (r0, c0) in ((0, 3), (2, 3)) {
    rect(gx + c0 * cs + 2, gy + r0 * cs + 2, gx + (c0 + 2) * cs - 2, gy + (r0 + 2) * cs - 2, fill: none, stroke: st(blk, 5pt))
  }
  // 输出 2×2 网格
  let ox = 472
  let oy = 206
  let ov = (("0.2", "0.3"), ("0", "0.2"))
  let osh = ((190, 160), (255, 190))
  for r in range(0, 2) {
    for c in range(0, 2) {
      let s = osh.at(r).at(c)
      rect(ox + c * 53, oy + r * 53, ox + (c + 1) * 53, oy + (r + 1) * 53, fill: rgb(s, s, s), stroke: st(blk, 2pt))
      txt(ox + c * 53 + 26, oy + r * 53 + 26, ov.at(r).at(c), size: 21pt)
    }
  }
  // 输出左上红/粗黑框
  rect(ox + 3, oy + 3, ox + 50, oy + 50, fill: none, stroke: st(blk, 5pt))
  // 池化曲线箭头
  ln((328, 82), (382, 82), stroke: st(blk, 2.4pt))
  let curve-pts = ()
  for i in range(0, 21) {
    let t = i / 20
    let x = 382 + t * 124
    let y = 82 + 120 * (t * t * (3 - 2 * t))
    curve-pts.push((x, y))
  }
  pl(curve-pts, stroke: st(blk, 2.4pt))
  arr((500, 198), (499, 206), col: blk, t: 2.4pt, scale: 0.7)
  txt(352, 56, "最大池化", size: 25pt, anchor: "west")
  // 底部标签
  txt(182, 358, "输入", size: 25pt)
  txt(524, 358, "输出", size: 25pt)
})
