// 图 6.3 主动脉缩窄（虚线圆圈出左锁骨下动脉远端的主动脉峡部狭窄处）
#import "@preview/cetz:0.5.3"
#import "_heart.typ": heart-base, dashed-ring
#set page(width: 16.000cm, height: 19.742cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC", "Noto Sans SC"), lang: "zh", region: "cn")
#cetz.canvas({
  import cetz.draw: *
  let Ux = 16.0cm / 870
  let Uy = 19.742cm / 1036
  let P(x, y) = (x * Ux, -y * Uy)
  let lw(px) = px * Ux
  // 满幅白色底板
  rect(P(0, 0), P(870, 1036), fill: white, stroke: none)

  heart-base(P, lw: lw)

  // 虚线圆圈标记缩窄的主动脉峡部（主动脉弓下方）
  dashed-ring(P, 527, 249, 48, 62, lw: lw(3.0))

  // 体循环与肺循环血流方向箭头（图外侧）
  let arr(a, b) = line(P(..a), P(..b), stroke: (paint: black, thickness: lw(2.0)),
    mark: (end: (symbol: ">", fill: black)))
  // 左侧（图左）上支：肺静脉回流向内
  arr((135, 270), (82, 270))
  // 左侧下支：体循环静脉回流向右
  arr((53, 401), (109, 401))
  // 右侧上支：肺动脉向外
  arr((551, 295), (667, 295))
  // 右侧下支：肺静脉回流向左
  arr((662, 401), (604, 401))
})
