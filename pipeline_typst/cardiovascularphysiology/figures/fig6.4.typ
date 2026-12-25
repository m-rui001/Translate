// 图 6.4 法洛四联症：1）肺动脉狭窄，2）右心室肥厚，3）室间隔缺损（VSD），4）骑跨主动脉
#import "@preview/cetz:0.5.3"
#import "_heart.typ": heart-base, dashed-ring
#set page(width: 16.000cm, height: 19.964cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC", "Noto Sans SC"), lang: "zh", region: "cn")
#cetz.canvas({
  import cetz.draw: *
  let Ux = 16.0cm / 870
  let Uy = 19.964cm / 1036
  let P(x, y) = (x * Ux, -y * Uy)
  let lw(px) = px * Ux
  // 满幅白色底板
  rect(P(0, 0), P(870, 1036), fill: white, stroke: none)

  heart-base(P, lw: lw)

  // 虚线椭圆圈出室间隔缺损与骑跨主动脉所在区域
  dashed-ring(P, 469, 660, 106, 165, lw: lw(3.0))

  // 图内编号（1–4）：白底黑字圆徽，保证在浅色心肌上清晰可读
  let num(x, y, s) = {
    circle(P(x, y), radius: lw(15), fill: white, stroke: (paint: black, thickness: 1.0pt))
    content(P(x, y), anchor: "center",
      text(size: 11pt, fill: black, weight: "bold", s))
  }
  num(382, 591, "1")
  num(522, 823, "2")
  num(618, 690, "3")
  num(539, 618, "4")

  // 中央粗黑箭头：表示心室水平的异常分流/血流方向
  let thick(pts) = line(..pts.map(q => P(q.at(0), q.at(1))),
    stroke: (paint: black, thickness: lw(6.5)), mark: (end: (symbol: ">", fill: black)))
  thick(((368, 563), (378, 602), (398, 636)))
  thick(((515, 668), (478, 680), (454, 656), (466, 632)))

  // 图外侧血流方向箭头
  let arr(a, b) = line(P(..a), P(..b), stroke: (paint: black, thickness: lw(2.0)),
    mark: (end: (symbol: ">", fill: black)))
  arr((130, 275), (77, 275))
  arr((53, 406), (109, 406))
  arr((551, 300), (662, 300))
  arr((662, 411), (604, 411))
})
