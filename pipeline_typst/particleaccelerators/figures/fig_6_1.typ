// 图 6.2  跑道型微加速器（RTM）原理示意图：两台 180° 偏转磁铁 + 直线加速器 + 循环轨道
// 原图 1063×757 px，手工绘制磁铁框、嵌套跑道轨道、束团点与标注
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 10.68cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt)
#let W = 1063
#let H = 757
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let ell(cx, cy, rx, ry, n: 40) = range(n + 1).map(i => {
  let t = 2 * calc.pi * i / n
  P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
})

// 跑道轨道参数：第 k 圈（k=0 最内圈）上下水平段与左右椭圆弧
#let ytop(k) = 235 - k * 21
#let ybot(k) = 252 + k * 29
#let rx(k) = 28 + k * 22
#let arc-k(k, side) = {
  let cy = (ytop(k) + ybot(k)) / 2
  let ry = (ybot(k) - ytop(k)) / 2
  let cx = if side == "L" { 280 } else { 790 }
  let pts = (
    P(280, ytop(k)),
  )
  // 顶部水平段 (280 -> 790)
  for i in range(1, 9) {
    pts.push(P(280 + i / 8 * 510, ytop(k)))
  }
  // 右侧半椭圆（-90° -> 90°）
  for i in range(1, 25) {
    let t = -calc.pi / 2 + i / 24 * calc.pi
    pts.push(P(790 + rx(k) * calc.cos(t), cy + ry * calc.sin(t)))
  }
  // 底部水平段 (790 -> 280)
  for i in range(1, 9) {
    pts.push(P(790 - i / 8 * 510, ybot(k)))
  }
  // 左侧半椭圆（90° -> 270°）
  for i in range(1, 25) {
    let t = calc.pi / 2 + i / 24 * calc.pi
    pts.push(P(280 + rx(k) * calc.cos(t), cy + ry * calc.sin(t)))
  }
  pts
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左右磁铁外框
  draw.rect(P(2, 5), P(278, 576), fill: none, stroke: 1pt)
  draw.rect(P(792, 5), P(1060, 576), fill: none, stroke: 1pt)
  draw.content(P(56, 38), anchor: "north-west", text(size: 11pt)[磁铁])
  draw.content(P(938, 38), anchor: "north-west", text(size: 11pt)[磁铁])

  // 嵌套循环轨道（11 圈）
  for k in range(0, 11) {
    draw.line(..arc-k(k, "L"), stroke: (paint: blk, thickness: 0.85pt))
  }

  // 轨道上的束团（黑点）：沿各圈水平段与两端弧等距分布
  for k in range(0, 11) {
    // 顶部与底部水平段
    for j in range(0, 12) {
      let x = 300 + j * 43
      draw.circle(P(x, ytop(k)), radius: 2.4 * u, fill: blk, stroke: none)
      draw.circle(P(x, ybot(k)), radius: 2.4 * u, fill: blk, stroke: none)
    }
    // 左右半椭圆弧
    let cy = (ytop(k) + ybot(k)) / 2
    let ry = (ybot(k) - ytop(k)) / 2
    for j in range(0, 9) {
      let t = -calc.pi / 2 + (j + 0.5) / 9 * calc.pi
      draw.circle(P(790 + rx(k) * calc.cos(t), cy + ry * calc.sin(t)), radius: 2.4 * u, fill: blk, stroke: none)
      let t2 = calc.pi / 2 + (j + 0.5) / 9 * calc.pi
      draw.circle(P(280 + rx(k) * calc.cos(t2), cy + ry * calc.sin(t2)), radius: 2.4 * u, fill: blk, stroke: none)
    }
  }

  // 底部直线加速器（6 个谐振腔）
  draw.rect(P(385, 520), P(688, 574), fill: white, stroke: 1.5pt)
  for j in range(0, 6) {
    let x0 = 392 + j * 49
    draw.line(..ell(x0 + 21, 547, 21, 25), stroke: 1pt)
    draw.line(P(x0 + 21, 522), P(x0 + 21, 508), stroke: 1pt)
    draw.line(P(x0 + 21, 574), P(x0 + 21, 588), stroke: 1pt)
  }
  draw.content(P(537, 606), anchor: "center", text(size: 11pt)[直线加速器])

  // 顶部引出束流标注
  draw.line(P(470, 24), P(560, 24), stroke: 0.8pt, mark: (start: "stealth", fill: blk, scale: 0.45))
  draw.content(P(690, 26), anchor: "center", text(size: 11pt)[加速束流])

  // 左下：电子束团标注与引线
  draw.content(P(160, 640), anchor: "center", text(size: 11pt)[电子束团])
  draw.line(P(155, 604), P(182, 540), stroke: 0.7pt)
  draw.line(P(150, 596), P(168, 524), stroke: 0.7pt)

  // 底部磁铁间距标注 l
  draw.line(P(280, 576), P(280, 740), stroke: (paint: blk, thickness: 0.7pt, dash: "dashed"))
  draw.line(P(792, 576), P(792, 740), stroke: (paint: blk, thickness: 0.7pt, dash: "dashed"))
  draw.line(P(280, 722), P(792, 722), stroke: 0.8pt, mark: (start: "stealth", end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(536, 700), anchor: "center", text(size: 12pt)[magnet distance = #emph[$l$]])
})
