// 图 11.5 Inditex 与快时尚的转型 X 曲线
#import "../cf_common.typ": *

#fig(685, 318, {
  // 浅橙爆发背景
  let cx = 342
  let cy = 168
  let pts = ()
  for i in range(40) {
    let a = i * 9deg
    let r = if calc.rem(i, 2) == 0 { 300 } else { 190 }
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a) * 0.66))
  }
  poly(pts, fill: rgb("#f5c7b8"), stroke: none, close: true)
  // 红色两条粗箭头（旧体系向右下衰亡，新体系向左下向右上兴起）
  let red = rgb("#e03020")
  let old = ((32, 90), (120, 104), (190, 126), (240, 146), (280, 172), (330, 200), (400, 240), (470, 276), (540, 300), (650, 310))
  poly(old, stroke: 20, color: red)
  poly(((640, 304), (686, 306), (648, 332)), fill: red, stroke: none, close: true)
  let new = ((32, 300), (120, 286), (190, 270), (240, 250), (280, 226), (330, 200), (400, 164), (470, 130), (540, 108), (630, 96))
  poly(new, stroke: 20, color: red)
  poly(((620, 90), (680, 96), (632, 120)), fill: red, stroke: none, close: true)
  // 中心白色裂口
  circ(342, 190, 42, fill: white, stroke: none)
  poly(((300, 160), (330, 180), (315, 220), (350, 200), (365, 225), (390, 190), (360, 160)), fill: white, stroke: none, close: true)
  // 阶段圆点
  let dots = ((66, 98), (150, 114), (220, 134), (284, 160), (452, 266), (540, 300))
  for (x, y) in dots { circ(x, y, 4.5, fill: rgb("#1f1f1f"), stroke: none) }
  let dots2 = ((66, 292), (150, 276), (222, 254), (300, 214), (448, 150), (548, 110))
  for (x, y) in dots2 { circ(x, y, 4.5, fill: rgb("#1f1f1f"), stroke: none) }
  // 阶段文字
  tc(70, 76, "优化", size: 10.5)
  tc(160, 96, "失稳", size: 10.5)
  tc(242, 120, "颠覆", size: 10.5)
  tc(440, 116, "制度化", size: 10.5)
  tc(590, 78, "稳定", size: 10.5)
  tc(62, 316, "试验", size: 10.5)
  tc(160, 300, "加速", size: 10.5)
  tc(230, 286, "萌芽", size: 10.5)
  tc(462, 240, "瓦解", size: 10.5)
  tc(560, 282, "退出", size: 10.5)
  // 四个说明框
  let box(x, y, w, h, s) = {
    rect(x, y, w, h, fill: white, stroke: 1.2, color: black)
    tb(x + w / 2, y + h / 2, w - 8, s, size: 10.5, italic: true)
  }
  box(140, 2, 152, 46, [最低价格的大众快时尚])
  box(646, 2, 178, 46, [合理真实价格的负责任循环时尚])
  box(2, 142, 176, 96, [负责任时尚（Patagonia）\ 二手时尚\ 再生服装\ 租赁服装])
  box(454, 158, 230, 90, [焚烧未售出服装\ 取消已生产订单\ 社会与环境方面的取巧])
  // 连接箭头
  line(196, 48, 170, 84, color: black, w: 1)
  line(624, 48, 590, 88, color: black, w: 1)
  line(150, 196, 216, 252, color: black, w: 1)
  line(454, 220, 500, 238, color: black, w: 1)
})
