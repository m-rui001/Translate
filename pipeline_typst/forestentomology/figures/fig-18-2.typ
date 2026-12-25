// 图 18.2 群落内物种相互作用网络示意（5 个节点、虚线边界与双向箭头）
// 原图 905×820 px；灰色节点为受关注物种，虚线椭圆为功能群/边界
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 905
#let PH = 820
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

// 椭圆路径点（屏幕坐标）
#let ellipse-pts(cx, cy, rx, ry, rot: 0deg, n: 72) = {
  let pts = ()
  for k in range(n) {
    let t = 360deg * k / n
    let x0 = rx * calc.cos(t)
    let y0 = ry * calc.sin(t)
    let x = cx + x0 * calc.cos(rot) - y0 * calc.sin(rot)
    let y = cy + x0 * calc.sin(rot) + y0 * calc.cos(rot)
    pts.push(P(x, y))
  }
  pts
}

// 双向粗箭头
#let bi-arrow(a, b, th: 4.5pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
  stroke: (paint: rgb("#111111"), thickness: th),
  mark: (start: "stealth", end: "stealth", fill: rgb("#111111"), scale: 0.8))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 节点位置（虚线外圈、灰心、旋转）
  let nodes = (
    (160, 200, 120, 165, -8deg, false),  // 左上：虚线空心
    (548, 190, 145, 95, 0deg, true),     // 上中：灰心 + 虚线外圈
    (735, 510, 150, 105, 0deg, true),    // 右侧：灰心 + 虚线外圈
    (165, 585, 118, 82, 0deg, true),     // 左下：灰心 + 虚线外圈
    (492, 688, 78, 72, 0deg, false),     // 下中：虚线空心
  )

  // 先画虚线外圈
  for (cx, cy, rx, ry, rot, filled) in nodes {
    let outer = if cx == 160 and cy == 200 { (rx, ry) } else { (rx, ry) }
    if filled {
      // 外层虚线椭圆比灰色实心略大
      let p = ellipse-pts(cx, cy, rx, ry, rot: rot)
      draw.line(..p, close: true, fill: white,
        stroke: (paint: rgb("#111111"), thickness: 5pt, dash: "dashed", join: "round"))
    } else {
      let p = ellipse-pts(cx, cy, rx, ry, rot: rot)
      draw.line(..p, close: true,
        stroke: (paint: rgb("#111111"), thickness: 5pt, dash: "dashed", join: "round"))
    }
  }
  // 灰色实心椭圆（受关注物种）
  for (cx, cy, rx, ry, rot, filled) in nodes {
    if filled {
      let p = ellipse-pts(cx, cy, rx * 0.78, ry * 0.62, rot: rot)
      draw.line(..p, close: true, fill: rgb("#808080"), stroke: none)
    }
  }

  // 双向箭头网络（覆盖几乎所有节点对的相互作用）
  // 左上 ↔ 上中
  bi-arrow((228, 198), (485, 185), th: 5pt)
  // 左上 ↔ 右侧
  bi-arrow((275, 235), (660, 465), th: 5pt)
  // 左上 ↔ 左下
  bi-arrow((165, 375), (165, 505), th: 5pt)
  // 左上 ↔ 下中
  bi-arrow((235, 270), (455, 645), th: 5pt)
  // 上中 ↔ 右侧
  bi-arrow((600, 270), (705, 430), th: 5pt)
  // 上中 ↔ 左下
  bi-arrow((490, 235), (195, 540), th: 5pt)
  // 上中 ↔ 下中
  bi-arrow((548, 300), (500, 630), th: 5pt)
  // 右侧 ↔ 左下
  bi-arrow((625, 535), (255, 565), th: 5pt)
  // 右侧 ↔ 下中
  bi-arrow((660, 580), (540, 660), th: 4pt)
  // 左下 ↔ 下中
  bi-arrow((270, 625), (440, 680), th: 4pt)
})
