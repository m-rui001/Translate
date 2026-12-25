// 图 1.6 为当前和未来利益相关方创造价值（KPN 五类利益相关方指标）
#import "../cf_common.typ": *

#fig(685, 662, {
  let blue = rgb("#4472c4")
  let lblue = rgb("#5b9bd5")
  let cx = 342
  let cy = 330
  // 五个圆形节点
  let nodes = (
    (342, 90, "环境", "节能", "81%"),
    (585, 300, "社会", "网速", "221 Mbps"),
    (500, 560, "员工", "员工敬业度", "77%"),
    (175, 560, "股东", "ROIC", "8.9%"),
    (95, 300, "客户", "NPS KPN NL", "+9"),
  )
  for (x, y, t1, t2, v) in nodes {
    circ(x, y, 84, fill: blue, stroke: none)
    tb(x, y - 26, 150, t1, size: 14, fill: white, weight: "bold")
    tb(x, y + 4, 150, t2, size: 11, fill: white)
    tb(x, y + 30, 150, v, size: 14, fill: white, weight: "bold")
  }
  // 顺时针环形箭头
  let ring = ((342, 185), (470, 230), (545, 380), (450, 500), (260, 500), (130, 410))
  for i in range(ring.len()) {
    let a = ring.at(i)
    let b = ring.at(calc.rem(i + 1, ring.len()))
    line(a.at(0), a.at(1), b.at(0), b.at(1), color: lblue, w: 5, arrow: true, mark-size: 1.0)
  }
})
