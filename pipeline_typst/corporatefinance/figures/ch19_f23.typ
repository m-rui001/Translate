// 图 19.23 实物期权的分类（看涨、看跌及组合）
#import "../cf_common.typ": *

#fig(685, 218, {
  let cols = (
    ("实际看涨期权", rgb("#4472c4"), rgb("#d6e0ef"), ("• 延迟期权", "• 扩张期权", "• 延长期权", "• 扩大范围期权")),
    ("实际看跌期权", rgb("#2f9e8f"), rgb("#d7ede9"), ("• 放弃期权", "• 收缩期权", "• 缩短期权")),
    ("实际期权的组合", rgb("#6fa52c"), rgb("#e2efd5"), ("• 后续（复合）期权", "• 转换期权")),
  )
  let xs = (2, 222, 442)
  let ws = (210, 210, 241)
  for i in range(3) {
    let (title, hcol, bcol, items) = cols.at(i)
    let x = xs.at(i)
    let w = ws.at(i)
    rect(x, 2, w, 62, fill: hcol, stroke: none)
    tb(x + w / 2, 33, w - 12, title, size: 17, fill: white)
    rect(x, 64, w, 152, fill: bcol, stroke: none)
    let y = 82
    for it in items {
      let lines = it.split("\n")
      for j in range(lines.len()) {
        tb(x + 26, y + j * 18, w - 34, if j == 0 { it } else { "" }, size: 13, anchor: "north", al: left)
      }
      y += 34 + (lines.len() - 1) * 16
    }
  }
})
