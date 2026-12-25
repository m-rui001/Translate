// ============================================================
// 图 35-2：四个 blobby 的包围球与等值面（849×401 像素）
// 细灰圆为包围球，黄色虚线圈出内部 blobby 形态。
// ============================================================
#set page(width: 849pt, height: 401pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let yellow = rgb(225, 170, 40)
#let grayc = rgb(205, 205, 205)

// 用点列近似椭圆（虚线轮廓）
#let dash-ellipse(cx, cy, rx, ry, col, th: 1.4pt) = {
  let pts = ()
  for i in range(48) {
    let a = i * 7.5deg
    pts.push((cx + calc.cos(a) * rx, -(cy + calc.sin(a) * ry)))
  }
  for i in range(48) {
    draw.line(pts.at(i), pts.at(calc.rem(i + 1, 48)), stroke: (paint: col, thickness: th, dash: "dashed"))
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 401), fill: white, stroke: none)
  // 包围球（4 个大灰圆）
  draw.circle(P(285, 160), radius: 118, fill: none, stroke: 1pt + grayc)
  draw.circle(P(430, 205), radius: 130, fill: none, stroke: 1pt + grayc)
  draw.circle(P(505, 130), radius: 96, fill: none, stroke: 1pt + grayc)
  draw.circle(P(370, 230), radius: 78, fill: none, stroke: 1pt + grayc)
  // 内部黄色 blobby
  dash-ellipse(300, 150, 46, 32, yellow)
  dash-ellipse(410, 205, 54, 38, yellow)
  dash-ellipse(475, 125, 34, 26, yellow)
  dash-ellipse(355, 200, 42, 36, yellow)
  draw.line(P(14, 384), P(836, 384), stroke: 4pt + rgb(0, 71, 49))
})
