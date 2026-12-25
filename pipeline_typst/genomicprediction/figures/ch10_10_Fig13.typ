// 图 10.13：单变量输出的简单两层循环人工神经网络（含 Z^-1 延迟）
#import "../fig_common.typ": *
#let W = 1381
#let H = 1772
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 层标题
  for (x, t) in ((300, "输入层"), (730, "隐藏层"), (1220, "输出层")) {
    draw.content(P(x, 45), text(font: ("Times New Roman",), size: 22pt, weight: "bold", t), anchor: "center", padding: 0pt)
  }
  // 输入层 6 节点
  let ix = 300
  let iys = (190, 440, 690, 940, 1190, 1410)
  for (i, y) in iys.enumerate() { draw.circle(P(ix, y), radius: 42 * u, fill: white, stroke: black, w: 1.6pt) }
  // 隐藏层 4 节点
  let hx = 730
  let hys = (420, 700, 980, 1260)
  for y in hys { draw.circle(P(hx, y), radius: 42 * u, fill: white, stroke: black, w: 1.6pt) }
  // 输出节点
  let ox = 1230
  let oy = 820
  draw.circle(P(ox, oy), radius: 42 * u, fill: white, stroke: black, w: 1.6pt)
  // 输入标签与箭头
  draw.line(P(160, 190), P(250, 190), stroke: (paint: black, thickness: 1.6pt))
  poly(P, ((238, 180), (256, 190), (238, 200)), fill: black, stroke: none, close: true)
  draw.content(P(95, 190), [x#sub[1] = 1], anchor: "center", padding: 0pt)
  draw.line(P(160, 440), P(250, 440), stroke: (paint: black, thickness: 1.6pt))
  poly(P, ((238, 430), (256, 440), (238, 450)), fill: black, stroke: none, close: true)
  draw.content(P(65, 380), text(size: 16pt, weight: "bold", "输入"), anchor: "center", padding: 0pt)
  draw.content(P(75, 440), [u#sub[n]], anchor: "center", padding: 0pt)
  // 输入层到隐藏层全连接
  for y1 in iys {
    for y2 in hys {
      draw.line(P(ix + 44, y1), P(hx - 44, y2), stroke: (paint: black, thickness: 0.8pt))
    }
  }
  // 隐藏层到输出
  for y in hys {
    draw.line(P(hx + 44, y), P(ox - 44, oy), stroke: (paint: black, thickness: 1.2pt))
  }
  draw.line(P(ox + 44, oy), P(1310, oy), stroke: (paint: black, thickness: 1.6pt))
  poly(P, ((1296, oy - 10), (1314, oy), (1296, oy + 10)), fill: black, stroke: none, close: true)
  draw.content(P(1340, 760), text(size: 16pt, weight: "bold", "输出"), anchor: "center", padding: 0pt)
  draw.content(P(1340, 810), [y#sub[n+1]], anchor: "center", padding: 0pt)
  // 蓝色偏置节点 1（送入隐藏层和输出层）
  for (bx, by, tx, ty) in ((560, 120, hx, 376), (980, 120, ox - 30, 786)) {
    draw.circle(P(bx, by), radius: (34 * u, 24 * u), fill: white, stroke: rgb("#1f3f9a"), w: 1.8pt)
    draw.content(P(bx, by - 2), text(size: 17pt, fill: rgb("#1f3f9a"), "1"), anchor: "center", padding: 0pt)
    draw.line(P(bx, by + 25), P(tx, ty), stroke: (paint: rgb("#1f3f9a"), thickness: 1.6pt))
    poly(P, ((tx - 8, ty - 14), (tx, ty + 2), (tx + 8, ty - 14)), fill: rgb("#1f3f9a"), stroke: none, close: true)
  }
  // 底部四个 Z^-1 延迟块 + 蓝色反馈回路
  let zy = (1530, 1610, 1690, 1755)
  for (k, y) in zy.enumerate() {
    rect(P, 430, y - 22, 570, y + 22, fill: white, stroke: black, w: 1.6pt)
    draw.content(P(500, y - 4), [Z#super[−1]], anchor: "center", padding: 0pt)
    // 右侧：来自隐藏/输出的蓝线向下
    let sx = 1010 - k * 70
    draw.line(P(sx, 1300), P(sx, y + 55), P(580, y + 55), P(580, y + 22), stroke: (paint: rgb("#2e5aa8"), thickness: 1.6pt))
    // 左侧：回到输入节点
    let target-y = iys.at(5 - k)
    draw.line(P(430, y), P(120 - k * 20, y), P(120 - k * 20, target-y), stroke: (paint: rgb("#2e5aa8"), thickness: 1.6pt))
    poly(P, ((112 - k * 20, target-y + 14), (120 - k * 20, target-y - 2), (128 - k * 20, target-y + 14)), fill: rgb("#2e5aa8"), stroke: none, close: true)
  }
})
