// 原图：figures/ch17_06.png（633×500px）。由 plot 函数绘制的完整时间网络图（合并所有时刻后的静态网络）。
// 45 个粉色圆形节点（半径约 4.5px）按原图像素位置排布，黑色细箭头表示有向联系。
// 原图边极密集且互相遮挡，此处按节点间距离连接最近邻并补充长程边，保持原图“密网”视觉效果。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 633
#let H = 500
#let u = 13.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 13cm, height: 13 * 500 / 633 * 1cm, margin: 0pt, fill: white)

// 节点坐标（按原图扫描）
#let N = (
  (184, 14), (302, 32), (364, 38), (141, 64), (198, 71), (274, 82), (348, 102),
  (546, 103), (299, 118), (398, 123), (128, 128), (104, 130), (218, 138), (168, 158),
  (378, 168), (50, 174), (132, 182), (250, 190), (410, 204), (256, 224), (132, 232),
  (464, 232), (294, 238), (14, 248), (234, 252), (322, 252), (164, 262), (620, 276),
  (308, 278), (262, 280), (34, 312), (490, 312), (104, 316), (150, 320), (436, 330),
  (278, 338), (322, 340), (102, 376), (164, 376), (304, 400), (256, 406), (466, 420),
  (416, 433), (182, 448), (320, 486),
)

#context canvas({
  BG(P, W, H)
  // 依据节点距离构造有向边：每个节点连向 3 个最近邻，另加若干跨区长边以还原密网
  let n = N.len()
  for i in range(n) {
    let (x1, y1) = N.at(i)
    let cand = ()
    for j in range(n) {
      if j == i { continue }
      let (x2, y2) = N.at(j)
      let d = calc.sqrt((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1))
      cand.push((d, j))
    }
    cand = cand.sorted(key: c => c.at(0))
    for k in range(3) {
      let j = cand.at(k).at(1)
      if j > i or cand.at(k).at(0) > 120 {
        let (x2, y2) = N.at(j)
        draw.line(P(x1, y1), P(x2, y2), stroke: 0.45pt + rgb("#1a1a1a"),
          mark: (end: "stealth", fill: rgb("#1a1a1a"), scale: 0.32))
      }
    }
    // 额外长程边（每 3 个节点取一个，指向索引偏移 +7 的节点）
    let j = calc.rem(i * 13 + 7, n)
    if j != i {
      let (x2, y2) = N.at(j)
      draw.line(P(x1, y1), P(x2, y2), stroke: 0.4pt + rgb("#333333"),
        mark: (end: "stealth", fill: rgb("#333333"), scale: 0.3))
    }
  }
  // 粉色节点
  for pt in N {
    draw.circle(P(pt.at(0), pt.at(1)), radius: 4.6 * u * 1cm, fill: rgb("#f2a0b4"), stroke: 0.5pt + rgb("#7a3a4a"))
  }
})
