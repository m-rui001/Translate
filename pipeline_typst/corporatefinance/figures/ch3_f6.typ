// 图 3.6 促进利益相关方利益的董事会机制（五项机制）
#import "../cf_common.typ": *

#fig(685, 347, {
  let items = (
    ("正式的利益相关方模型", 14, rgb("#4472c4")),
    ("董事会的可持续性职责", 74, rgb("#00b0a0")),
    ("董事会构成与专长", 132, rgb("#5b9bd5")),
    ("利益相关方委员会", 190, rgb("#70ad47")),
    ("激励机制", 248, rgb("#7f8c2b")),
  )
  for (s, y, col) in items {
    circ(32, y + 23, 22, fill: white, stroke: 3, color: rgb("#1f3864"))
    rect(62, y, 606, 46, fill: col, stroke: none)
    tc(365, y + 23, s, size: 13, fill: white)
  }
})
