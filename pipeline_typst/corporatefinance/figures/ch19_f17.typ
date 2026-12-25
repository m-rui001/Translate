// 图 19.17 看涨期权的两期二叉树（t=0、t=1、t=2）
#import "../cf_common.typ": *

#fig(685, 622, {
  let blue = rgb("#4472c4")
  // 时间列标题
  tc(2, 16, "t = 0", size: 20, anchor: "west")
  tc(264, 16, "t = 1", size: 20, anchor: "west")
  tc(600, 16, "t = 2", size: 20, anchor: "west")
  // 节点坐标
  let n0 = (96, 330)
  let nu = (350, 214)
  let nd = (350, 450)
  let nuu = (645, 100)
  let nud = (645, 330)
  let ndu = (645, 330)
  let ndd = (645, 560)
  // 边
  let e = (a, b) => draw.line((a.at(0), -a.at(1)), (b.at(0), -b.at(1)), stroke: (paint: blue, thickness: 1.6pt))
  e(n0, nu)
  e(n0, nd)
  e(nu, nuu)
  e(nu, nud)
  e(nd, ndu)
  e(nd, ndd)
  // 节点值
  tc(2, 330, "$S = $10$", size: 20, anchor: "west")
  tc(360, 214, "$12", size: 20)
  tc(360, 450, "$8", size: 20)
  tc(655, 100, "$14", size: 20)
  tc(655, 330, "$10", size: 20)
  tc(655, 560, "$6", size: 20)
  // 边标签
  tc(215, 248, "上升", size: 20)
  tc(220, 386, "下降", size: 20)
  tc(492, 128, "上升", size: 20)
  tc(500, 260, "下降", size: 20)
  tc(492, 366, "上升", size: 20)
  tc(500, 512, "下降", size: 20)
})
