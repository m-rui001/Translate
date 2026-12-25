// 图 13.5  被试内设计与被试间设计的优缺点对比表
// 原图 1357×494
#import "_kit.typ": *
#fig(1357, 494, wcm: 14, h => {
  let (P, rect, circle, txt, ln, lines) = (h.P, h.rect, h.circle, h.txt, h.ln, h.lines)
  let blk = rgb("#111111")
  // 表格边框与网格
  rect(2, 2, 1354, 492, fill: white, stroke: st(blk, 2pt))
  ln((2, 120), (1354, 120), stroke: st(blk, 2pt))
  ln((2, 318), (1354, 318), stroke: st(blk, 2pt))
  ln((386, 2), (386, 492), stroke: st(blk, 2pt))
  ln((872, 2), (872, 492), stroke: st(blk, 2pt))
  // 表头
  txt(628, 60, "优点", size: 30pt)
  txt(1112, 60, "缺点", size: 30pt)
  // 行标题
  txt(40, 172, "被试内", size: 27pt, anchor: "west")
  txt(40, 222, "设计", size: 27pt, anchor: "west")
  txt(40, 390, "被试间", size: 27pt, anchor: "west")
  txt(40, 440, "设计", size: 27pt, anchor: "west")
  // 项目符号列表
  let bullet(x, y, body, size: 27pt) = {
    circle(x, y - 4, 5, fill: blk, stroke: none)
    txt(x + 40, y, body, size: size, anchor: "west")
  }
  // 被试内：利
  bullet(400, 160, "Fewer participants required.")
  bullet(400, 210, "Greater statistical power.")
  bullet(400, 260, "Less random variance.")
  // 被试内：弊
  bullet(892, 152, "Exposure to one condition can")
  bullet(892, 202, "affect responses to another.")
  bullet(892, 252, "Can be more difficult to set")
  bullet(892, 302, "up.")
  // 被试间：利
  bullet(400, 360, "No learning or interference")
  txt(440, 410, "跨条件。", size: 27pt, anchor: "west")
  bullet(400, 458, "Can be easier logistically.")
  // 被试间：弊
  bullet(892, 358, "More participants required.")
  bullet(892, 408, "Lower statistical power.")
  bullet(892, 458, "More random variance.")
})
