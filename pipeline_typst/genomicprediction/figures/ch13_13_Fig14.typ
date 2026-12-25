// 图 13.14：3D 张量图像展平为一维向量后送入全连接神经网络
#import "../fig_common.typ": *
#let W = 1381
#let H = 1246
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部说明框
  rect(P, 40, 12, 770, 92, fill: white, stroke: black, w: 1.4pt)
  draw.content(P(405, 52), text(font: ("Arial",), size: 19pt, "3 × 256 × 256 图像 ⟶ 展平为 196608 × 1"), anchor: "center", padding: 0pt)
  // 左侧玉米图像 3D 块
  poly(P, ((40, 190), (250, 190), (330, 110), (120, 110)), fill: rgb("#e8e8e8"), stroke: black, w: 1.6pt, close: true)
  poly(P, ((40, 190), (250, 190), (250, 800), (40, 800)), fill: rgb("#f5f5f5"), stroke: black, w: 1.6pt, close: true)
  poly(P, ((250, 190), (330, 110), (330, 720), (250, 800)), fill: rgb("#d8d8d8"), stroke: black, w: 1.6pt, close: true)
  // 玉米（矢量示意）
  draw.circle(P(150, 470), radius: (32 * u, 170 * u), fill: rgb("#e8c020"), stroke: rgb("#b09010"), w: 1pt)
  poly(P, ((105, 520), (60, 700), (110, 680), (150, 740), (195, 680), (230, 700), (190, 520)), fill: rgb("#6aaa30"), stroke: rgb("#3a7a20"), w: 1pt, close: true)
  draw.content(P(290, 470), text(font: ("Arial",), size: 18pt, "256"), anchor: "west", padding: 0pt)
  draw.content(P(150, 828), text(font: ("Arial",), size: 18pt, "256"), anchor: "center", padding: 0pt)
  draw.content(P(20, 828), text(font: ("Arial",), size: 18pt, "3"), anchor: "center", padding: 0pt)
  // 灰色粗箭头
  block-arrow(P, 390, 440, 520, 120, fill: rgb("#bdbdbd"))
  // 输入节点 1、2、…、p
  let xs = (560, 760, 1120)
  let nodes = ((760, 170, "x1", "1", "w11", "w1p"), (760, 440, "x2", "2", "w12", "w1p"), (760, 760, "xp", "196608", "w1p", "wkp"))
  for (x, y, lab, idx, _, _) in nodes {
    draw.circle(P(x, y), radius: 68 * u, fill: white, stroke: black, w: 1.6pt)
    draw.content(P(x, y - 4), [x#sub[#lab.slice(1)]], anchor: "center", padding: 0pt)
    draw.content(P(x - 150, y), text(font: ("Arial",), size: 22pt, idx), anchor: "center", padding: 0pt)
  }
  // 省略号
  for dy in (-14, 0, 14) { draw.circle(P(760, 600 + dy), radius: 4 * u, fill: black, stroke: none) }
  // 隐藏层两节点
  let hx = 1060
  let hy = (230, 660)
  for y in hy { draw.circle(P(hx, y), radius: 68 * u, fill: white, stroke: black, w: 1.6pt) }
  // 边（输入到隐藏）
  for (x, y, _, _, _, _) in nodes {
    for yy in hy {
      draw.line(P(x + 68, y), P(hx - 68, yy), stroke: (paint: black, thickness: 1.6pt))
      poly(P, ((hx - 82, yy - 6), (hx - 66, yy), (hx - 82, yy + 6)), fill: black, stroke: none, close: true)
    }
  }
  // 权重标注
  for (x, y, s) in ((890, 190, "w11"), (890, 300, "wk1"), (890, 350, "w12"), (890, 470, "wk2"), (890, 620, "w1p"), (890, 700, "wkp")) {
    draw.content(P(x, y), text(font: ("Arial",), size: 16pt, s), anchor: "center", padding: 0pt)
  }
  // 输出节点
  let ox = 1250
  let oy = 440
  draw.circle(P(ox, oy), radius: 68 * u, fill: white, stroke: black, w: 1.6pt)
  for yy in hy {
    draw.line(P(hx + 68, yy), P(ox - 68, oy), stroke: (paint: black, thickness: 1.6pt))
    poly(P, ((ox - 82, oy - 6), (ox - 66, oy), (ox - 82, oy + 6)), fill: black, stroke: none, close: true)
  }
  draw.line(P(ox + 68, oy), P(1330, oy), stroke: (paint: black, thickness: 1.6pt))
  poly(P, ((1316, oy - 8), (1334, oy), (1316, oy + 8)), fill: black, stroke: none, close: true)
  draw.content(P(1360, oy), [y], anchor: "center", padding: 0pt)
})
