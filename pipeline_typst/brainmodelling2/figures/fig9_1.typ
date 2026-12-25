// 图 9.1  基于 MRI 的脑类淋巴模型仿真：速度场与压力场（正方形区域，速度按幂律尺度着色）
#set page(width: 13cm, height: 9.17cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let PXW = 1016
#let PXH = 717
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 颜色线性混合工具
#let mixc(a, b, t) = {
  let ca = a.components()
  let cb = b.components()
  rgb(ca.at(0) * (1 - t) + cb.at(0) * t, ca.at(1) * (1 - t) + cb.at(1) * t, ca.at(2) * (1 - t) + cb.at(2) * t, ca.at(3) * (1 - t) + cb.at(3) * t)
}
// 箭头着色：小值灰蓝 → 大值红褐
#let arrow-col(t) = mixc(rgb(120, 120, 130), rgb(190, 70, 35), calc.min(1.0, calc.max(0.0, t)))

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 顶部左：均匀向上的速度场（稀疏小箭头）
  for i in range(0, 28) {
    for j in range(0, 24) {
      let x = 22 + i * 10.2
      let y = 18 + j * 10.2
      draw.line(P(x, y + 3), P(x + 2.2, y - 3), stroke: (paint: rgb(60, 60, 70), thickness: 0.45pt))
    }
  }

  // 顶部中：方形高压斑块（蓝底红心）
  let bx = 352
  let by = 16
  let bs = 280
  rect(P(bx, by), P(bx + bs, by + bs), fill: rgb(47, 63, 152), stroke: none)
  // 方形斑块：自外向内多层圆角方框模拟扩散界面
  for k in range(0, 14) {
    let t = k / 13
    let inset = 82 - t * 38
    let c = mixc(rgb(205, 205, 200), rgb(165, 45, 30), t)
    rect(P(bx + inset, by + inset), P(bx + bs - inset, by + bs - inset), fill: c, stroke: none)
  }
  rect(P(bx + 105, by + 105), P(bx + bs - 105, by + bs - 105), fill: rgb(160, 40, 28), stroke: none)

  // 顶部右：圆形扩散斑块
  let cxr = 862
  let cyr = 128
  for k in range(0, 24) {
    let t = k / 23
    let rr = 118 * (1 - t * 0.90)
    let c = mixc(rgb(47, 63, 152), rgb(200, 60, 35), t)
    draw.circle(P(cxr, cyr), radius: rr * u, fill: c, stroke: none)
  }

  // 底部左：复杂回流速度场（D），带高值红箭头
  let cx = 165
  let cy = 535
  for i in range(0, 28) {
    for j in range(0, 28) {
      let x = 18 + i * 10.6
      let y = 405 + j * 10.6
      let dx = x - cx
      let dy = y - cy
      let r = calc.sqrt(dx * dx + dy * dy) + 1
      // 以旋涡 + 指向中心的径向分量为主
      let vx = -dy / r * 1.8 + dx / r * 0.6 + calc.sin(x * 0.12 + y * 0.08) * 0.9
      let vy = dx / r * 1.8 + dy / r * 0.6 + calc.cos(y * 0.11 - x * 0.07) * 0.9
      let mag = calc.sqrt(vx * vx + vy * vy)
      let high1 = calc.exp(-((x - 250) * (x - 250) + (y - 455) * (y - 455)) / 900)
      let high2 = calc.exp(-((x - 95) * (x - 95) + (y - 590) * (y - 590)) / 800)
      let t = calc.max(high1, high2)
      let scale = 2.4 + 4.6 * t
      let nx = vx / mag
      let ny = vy / mag
      draw.line(P(x, y), P(x + nx * scale, y - ny * scale), stroke: (paint: arrow-col(t), thickness: 0.45pt + t * 1.1pt))
    }
  }
  // D 内空白区（压力斑块留下的白色方形）
  rect(P(145, 475), P(215, 565), fill: white, stroke: none)

  // 底部中：E（速度场指向中心偏右上）
  let cxe = 525
  let cye = 525
  for i in range(0, 27) {
    for j in range(0, 27) {
      let x = 370 + i * 10.6
      let y = 405 + j * 10.6
      let dx = x - cxe
      let dy = y - cye
      let r = calc.sqrt(dx * dx + dy * dy) + 1
      let vx = dx / r * 1.2 + 0.7
      let vy = dy / r * 1.2 - 0.8
      let mag = calc.sqrt(vx * vx + vy * vy)
      let t = calc.exp(-r / 150)
      let scale = 1.6 + 2.4 * t
      draw.line(P(x, y), P(x + vx / mag * scale, y - vy / mag * scale), stroke: (paint: arrow-col(t), thickness: 0.4pt + 0.5pt * t))
    }
  }

  // 底部右：F（同 E，幅值更小）
  let cxf = 890
  let cyf = 525
  for i in range(0, 27) {
    for j in range(0, 27) {
      let x = 735 + i * 10.6
      let y = 405 + j * 10.6
      let dx = x - cxf
      let dy = y - cyf
      let r = calc.sqrt(dx * dx + dy * dy) + 1
      let vx = dx / r * 1.2 + 0.5
      let vy = dy / r * 1.2 - 0.6
      let mag = calc.sqrt(vx * vx + vy * vy)
      let t = calc.exp(-r / 170)
      let scale = 1.2 + 1.6 * t
      draw.line(P(x, y), P(x + vx / mag * scale, y - vy / mag * scale), stroke: (paint: mixc(rgb(90, 90, 95), rgb(100, 80, 90), t), thickness: 0.4pt + 0.35pt * t))
    }
  }

  // 面板标签 D、E、F（位于下排左上，紧贴原图底部行）
  content(P(4, 392), anchor: "north-west", text(size: fs(40), weight: "regular")[D])
  content(P(344, 392), anchor: "north-west", text(size: fs(40), weight: "regular")[E])
  content(P(687, 392), anchor: "north-west", text(size: fs(40), weight: "regular")[F])
})
