// =====================================================================
// 图 5.42 —— 石雕人形雕像（正面与背面）
// 原图：figures/fig_5.42.jpg（220×382）
// 说明：左右两尊立柱式人像，左为正面、右为背面；底部附 0–5 cm 比例尺。
//       轮廓按原图像素坐标量取，灰色密点为石材纹理示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 220
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let stone = rgb("#dddddd")
#let ln = (paint: ink, thickness: 0.7pt)
#let ln2 = (paint: ink, thickness: 0.5pt)

// 石材纹理：在给定矩形内撒布短小点线（固定伪随机序列，保证可复现）
#let grain(x0, y0, x1, y1, n: 60) = {
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + 0.13)
    let fy = calc.fract(i * 0.7548776 + 0.37)
    let x = x0 + (x1 - x0) * fx
    let y = y0 + (y1 - y0) * fy
    draw.line(P(x, y), P(x + 1.2, y + 1.2), stroke: (paint: ink, thickness: 0.25pt))
  }
}

// 一尊人像：dx 为水平位移；front 区分正/背面细节
#let figure(dx, front: true) = {
  // 头部（圆顶）
  let head = ((dx + 42, 74), (dx + 40, 40), (dx + 46, 16), (dx + 58, 5), (dx + 72, 3),
    (dx + 86, 8), (dx + 95, 22), (dx + 97, 42), (dx + 96, 70))
  draw.line(..head.map(p => P(p.at(0), p.at(1))), stroke: ln)
  // 肩颈带（三道横线）
  draw.line(P(dx + 24, 76), P(dx + 112, 74), stroke: ln)
  draw.line(P(dx + 20, 84), P(dx + 116, 82), stroke: ln)
  draw.line(P(dx + 22, 92), P(dx + 114, 90), stroke: ln)
  // 躯干与双腿外形
  let body = ((dx + 22, 90), (dx + 20, 150), (dx + 16, 220), (dx + 18, 300),
    (dx + 22, 338), (dx + 40, 348), (dx + 62, 348), (dx + 66, 300),
    (dx + 72, 300), (dx + 76, 348), (dx + 98, 348), (dx + 116, 336),
    (dx + 120, 290), (dx + 122, 220), (dx + 118, 150), (dx + 116, 90))
  draw.line(..body.map(p => P(p.at(0), p.at(1))), close: true, fill: stone, stroke: ln)
  // 双臂竖槽
  draw.line(P(dx + 40, 100), P(dx + 38, 170), P(dx + 42, 220), stroke: ln)
  draw.line(P(dx + 100, 100), P(dx + 102, 170), P(dx + 98, 220), stroke: ln)
  draw.line(P(dx + 46, 100), P(dx + 45, 215), stroke: ln2)
  draw.line(P(dx + 94, 100), P(dx + 95, 215), stroke: ln2)
  // 腰带（横带 + 中央方扣）
  draw.line(P(dx + 22, 224), P(dx + 118, 222), stroke: ln)
  draw.line(P(dx + 22, 244), P(dx + 118, 242), stroke: ln)
  draw.line(P(dx + 56, 216), P(dx + 78, 216), P(dx + 80, 252), P(dx + 54, 252), close: true, stroke: ln)
  if front {
    // 正面：眼（黑点）、鼻梁、嘴、扣上三点
    draw.circle(P(dx + 56, 34), radius: 2.6, fill: ink, stroke: none)
    draw.circle(P(dx + 82, 34), radius: 2.6, fill: ink, stroke: none)
    draw.line(P(dx + 68, 26), P(dx + 71, 56), P(dx + 69, 62), stroke: ln)
    draw.line(P(dx + 58, 64), P(dx + 80, 64), stroke: ln)
    for k in range(3) { draw.circle(P(dx + 67, 226 + k * 8), radius: 1.5, fill: ink, stroke: none) }
  } else {
    // 背面：后脑、背部凹槽与肩线
    draw.line(P(dx + 68, 8), P(dx + 70, 40), P(dx + 67, 66), stroke: ln)
    draw.line(P(dx + 62, 46), P(dx + 76, 44), P(dx + 72, 66), P(dx + 60, 64), close: true, stroke: ln2)
    draw.line(P(dx + 50, 96), P(dx + 88, 96), stroke: ln2)
    draw.line(P(dx + 60, 100), P(dx + 62, 180), P(dx + 74, 200), P(dx + 82, 160), P(dx + 84, 100), stroke: ln)
  }
  // 腿部横刻纹
  draw.line(P(dx + 22, 290), P(dx + 62, 290), stroke: ln2)
  draw.line(P(dx + 76, 290), P(dx + 116, 290), stroke: ln2)
  draw.line(P(dx + 24, 326), P(dx + 61, 326), stroke: ln2)
  draw.line(P(dx + 77, 326), P(dx + 114, 326), stroke: ln2)
  // 足趾
  for k in range(4) {
    draw.line(P(dx + 28 + k * 8, 340), P(dx + 29 + k * 8, 348), stroke: ln2)
    draw.line(P(dx + 82 + k * 8, 340), P(dx + 83 + k * 8, 348), stroke: ln2)
  }
  // 纹理
  grain(dx + 22, 96, dx + 116, 336, n: 70)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左：正面；右：背面（向右平移 106 px）
  figure(0, front: true)
  figure(106, front: false)

  // 比例尺：0–5 cm，黑白相间五段
  let sx0 = 75
  let sy = 364
  let seg = 14
  for k in range(5) {
    draw.rect(P(sx0 + k * seg, sy), P(sx0 + (k + 1) * seg, sy + 5),
      fill: if calc.even(k) { ink } else { white }, stroke: ln2)
  }
  draw.content(P(sx0 - 3, sy + 12), text(size: 6pt)[0], anchor: "center")
  draw.content(P(sx0 + 5 * seg + 4, sy + 12), text(size: 6pt)[5 cm], anchor: "center")
})
