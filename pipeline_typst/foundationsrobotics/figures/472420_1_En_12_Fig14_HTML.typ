// 图 12.14  第一角投影与第三角投影符号
// 原图 1181×432
#import "_kit.typ": *
#fig(1181, 432, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let lw = st(blk, 4.2pt)
  // 中心线（长划短划）
  let cline(a, b) = {
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let n = int(len / 40)
    for i in range(0, n) {
      let t0 = i / n
      let t1 = (i + 0.62) / n
      ln((a.at(0) + dx * t0, a.at(1) + dy * t0), (a.at(0) + dx * t1, a.at(1) + dy * t1), stroke: st(blk, 1.8pt))
    }
  }
  // 同心圆
  let rings(cx, cy) = {
    circle(cx, cy, 103, fill: white, stroke: lw)
    circle(cx, cy, 47, fill: white, stroke: lw)
    cline((cx - 140, cy), (cx + 400, cy))
    cline((cx, cy - 120), (cx, cy + 120))
  }
  // 圆台侧视图（梯形）
  let frustum(x0, x1, y0, y1, shrink) = {
    pl(((x0, y0), (x1, y0 + shrink), (x1, y1 - shrink), (x0, y1)), stroke: lw, close: true)
  }
  // 第一角投影：圆在左、梯形在右
  rings(168, 150)
  frustum(320, 522, 62, 242, 32)
  txt(310, 350, "第一角投影符号", size: 21pt)
  // 第三角投影：梯形在左、圆在右
  frustum(656, 860, 62, 242, 32)
  rings(1000, 150)
  txt(882, 350, "第三角投影符号", size: 21pt)
})
