// 图 2.51 —— 九种节点连接模式（3×3 网格）
// 原图：figures/2.51.png（747×774）
// 说明：灰色圆点为节点，黑色箭头为有向连接；部分面板带浅绿色背景。
#import "hug13_kit.typ": *

#fig(747, 774, wcm: 10.0, (u, P) => {
  let greenbg = rgb("#8cf58c")
  let nodec = rgb("#b8b8b8")
  let cx = (127, 372, 627)
  let cy = (135, 400, 665)
  // 浅绿色背景面板（行，列）
  for g in ((0, 1), (1, 0), (1, 2), (2, 1)) {
    let x = cx.at(g.at(1))
    let y = cy.at(g.at(0))
    rect(u, x - 112, y - 105, x + 112, y + 115, fill: greenbg, color: greenbg, w: 0pt)
  }
  // 节点位置
  let nodes(c, r) = {
    let x = cx.at(c)
    let y = cy.at(r)
    ((x, y - 95), (x - 92, y + 95), (x + 88, y + 95))
  }
  // 各面板的边（起点索引 → 终点索引）
  let edges = (
    (0, 0, ((0, 1),)),
    (0, 1, ((0, 1), (0, 2))),
    (0, 2, ((0, 1), (0, 2), (2, 1))),
    (1, 0, ((2, 0),)),
    (1, 1, ()),
    (1, 2, ((1, 0), (1, 2))),
    (2, 0, ((2, 1),)),
    (2, 1, ((0, 2), (2, 1))),
    (2, 2, ((2, 0), (2, 1))),
  )
  for e in edges {
    let nd = nodes(e.at(1), e.at(0))
    for edge in e.at(2) {
      let a = nd.at(edge.at(0))
      let b = nd.at(edge.at(1))
      arr(u, a.at(0), a.at(1), b.at(0), b.at(1), color: ink, w: 2.8pt, head: 22)
    }
    for p in nd {
      dot(u, p.at(0), p.at(1), r: 14, color: nodec)
    }
  }
})
