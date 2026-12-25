// =====================================================================
// 图 22.6 —— 节点边际电价（LMP）与竞价区（Bidding zone）概念示意
// 原图：fig_22_22_6.png（754×440 px）
// 说明：灰色椭圆表示竞价区/区域，灰带表示竞价区之间的输电容量；
//       黑色粗线网络上的节点具有各自的 LMP，同一竞价区采用统一 MCP。
//       本图为概念示意，网络线条按原图走向重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 754
#let H0 = 440
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

// 箭头（细线+实心三角）
#let arrow(xa, ya, xb, yb) = {
  draw.line(P(xa, ya), P(xb, yb), stroke: (paint: black, thickness: 0.9pt))
  let dx = xb - xa
  let dy = yb - ya
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(
    P(xb, yb), P(xb - ux * 9 - uy * 4, yb - uy * 9 + ux * 4),
    P(xb - ux * 9 + uy * 4, yb - uy * 9 - ux * 4), close: true, fill: black, stroke: none)
}

#let c-zone = rgb("#BDBDBD")
#let c-bar = rgb("#D0D0D0")

// 椭圆填充辅助（CeTZ 无内置 ellipse，用多边形逼近）
#let oval(cx, cy, rx, ry, fill) = {
  let pts = ()
  for k in range(48) {
    let a = k * 360 / 48 * 1deg
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: none)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 三个竞价区椭圆（浅灰）
  oval(155, 150, 76, 66, c-zone)
  oval(395, 135, 78, 68, c-zone)
  oval(370, 320, 215, 62, c-zone)

  // 区域之间的容量带
  draw.rect(P(230, 130), P(322, 155), fill: c-bar, stroke: none)
  draw.rect(P(145, 210), P(172, 288), fill: c-bar, stroke: none)
  draw.rect(P(352, 195), P(382, 275), fill: c-bar, stroke: none)

  // 黑色输电网架（粗线）
  let lw = 2.2pt
  let seg(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: black, thickness: lw))
  seg((55, 98), (125, 132))
  seg((125, 132), (165, 92))
  seg((125, 132), (100, 180))
  seg((100, 180), (170, 160))
  seg((170, 160), (150, 225))
  seg((150, 225), (215, 155))
  seg((165, 92), (250, 150))
  seg((250, 150), (350, 105))
  seg((250, 150), (230, 200))
  seg((230, 200), (150, 225))
  seg((350, 105), (390, 82))
  seg((390, 82), (490, 118))
  seg((350, 105), (330, 155))
  seg((330, 155), (230, 200))
  seg((230, 200), (270, 310))
  seg((270, 310), (180, 302))
  seg((270, 310), (350, 290))
  seg((350, 290), (490, 118))
  seg((350, 290), (420, 335))
  seg((420, 335), (485, 300))
  seg((485, 300), (640, 358))
  seg((490, 118), (585, 110))
  seg((490, 118), (575, 145))

  // 左侧与底部外接支线
  seg((15, 128), (100, 180))
  seg((15, 210), (150, 225))
  seg((30, 425), (180, 302))
  seg((480, 335), (520, 430))
  seg((650, 105), (700, 160))

  // 标注：Nodes with LMPs（顶部）
  txt(355, 14, "节点边际电价节点", size: 9.5pt)
  arrow(320, 30, 300, 115)
  arrow(390, 30, 355, 120)
  arrow(420, 34, 470, 100)

  // 标注：Bidding zone with MCP（右上）
  txt(744, 32, "竞价区", size: 9.5pt, anchor: "east")
  txt(744, 55, "按市场出清价格", size: 9.5pt, anchor: "east")
  arrow(660, 22, 520, 80)

  // 标注：Capacity between bidding zones（右下）
  txt(744, 290, "容量", size: 9.5pt, anchor: "east")
  txt(744, 314, "竞价区", size: 9.5pt, anchor: "east")
  arrow(640, 270, 370, 215)
})
