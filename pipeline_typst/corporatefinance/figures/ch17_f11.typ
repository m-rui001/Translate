// 图 17.11 影响报告的基础知识（六步影响报告流程）
#import "../cf_common.typ": *

#fig(685, 302, {
  let cols = (rgb("#a9c94a"), rgb("#5cbf6b"), rgb("#5cbf8a"), rgb("#5cb8b2"), rgb("#5a9ec9"), rgb("#7b74b8"))
  let items = (
    "识别价值链上的重大影响",
    "影响的计量",
    "可比性——用共同货币计量",
    "福利类别内的影响加总",
    "跨价值链的影响归因",
    "影响报告的列报",
  )
  for i in range(6) {
    let y = 2 + i * 50
    let col = cols.at(i)
    let hx = 18
    let pts = ()
    for k in range(6) {
      let a = (k * 60 + 30) * 1deg
      pts.push((hx + 19 * calc.cos(a), y + 22 + 19 * calc.sin(a)))
    }
    poly(pts, fill: white, stroke: 1.6, color: rgb("#bfbfbf"), close: true)
    rect(36, y + 2, 648, 38, fill: col, stroke: none)
    tc(50, y + 21, items.at(i), size: 12.5, fill: white, anchor: "west")
  }
})
