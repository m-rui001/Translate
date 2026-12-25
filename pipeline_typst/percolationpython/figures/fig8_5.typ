// 图 8.5：Sierpiński 垫片的两个版本
// 第 1 行：标准 Sierpiński 垫片（b = 1, 2, 4, 8, 16；M = 1, 3, 9, 27, 81）；
// 第 2 行：版本 2（b = 1, 4, 16；M = 1, 9, 81）。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 6.61cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let W = 1130
#let H = 515
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)

// 每行中正三角形的顶点坐标函数：底边 [x0,x1]，顶点 y0，底边 y1
#let tri_pts(x0, x1, y0, y1, i0, j0, n) = { /* 保留占位 */ }
// 在三角形内按 n 等分网格绘制第 (row j, 第 i 个朝上) 小三角形
#let up_tri(x0, x1, y0, y1, n, i, j, fill) = {
  let w = x1 - x0
  let h = y1 - y0
  let pt(i, j) = (x0 + ((n - j) / 2 + i) * w / n, y0 + j * h / n)
  let a = pt(i, j)
  let b = pt(i, j + 1)
  let c = pt(i + 1, j + 1)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), close: true, fill: fill, stroke: none)
}
// 朝下小三角形
#let down_tri(x0, x1, y0, y1, n, i, j, fill) = {
  let w = x1 - x0
  let h = y1 - y0
  let pt(i, j) = (x0 + ((n - j) / 2 + i) * w / n, y0 + j * h / n)
  let a = pt(i, j)
  let b = pt(i + 1, j)
  let c = pt(i + 1, j + 1)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), close: true, fill: fill, stroke: none)
}

// 标准 Sierpiński 垫片：level 级（3^level 个黑色小三角形），递归使用 n=2 等分
#let sierp(x0, x1, y0, y1, level) = {
  if level == 0 {
    draw.line(P(x0, y1), P((x0 + x1) / 2, y0), P(x1, y1), close: true, fill: black, stroke: none)
  } else {
    let mx = (x0 + x1) / 2
    let my = (y0 + y1) / 2
    // 左下、右下、上方三个子三角
    sierp(x0, mx, my, y1, level - 1)
    sierp(mx, x1, my, y1, level - 1)
    sierp((x0 + mx) / 2, (mx + x1) / 2, y0, my, level - 1)
  }
}

// 版本 2 第 2 代（b=16, M=81）的小三角形占据表（按行记录，由原图采样）
#let v2u = (
  (1,),
  (0,0),
  (0,0,0),
  (1,0,0,1),
  (0,1,1,1,0),
  (0,0,1,1,0,0),
  (0,0,0,1,0,0,0),
  (0,0,0,0,0,0,0,0),
  (0,1,1,1,0,1,1,1,0),
  (0,0,1,1,0,0,1,1,0,0),
  (0,0,0,1,0,0,0,1,0,0,0),
  (0,0,0,0,0,0,0,0,0,0,0,0),
  (1,1,1,1,0,1,1,1,0,1,1,1,1),
  (0,0,1,1,0,0,1,1,0,0,1,1,0,0),
  (0,0,0,1,0,0,0,1,0,0,0,1,0,0,0),
  (1,0,0,1,0,0,0,0,0,0,0,0,1,0,0,1),
)
#let v2d = (
  (),
  (1,),
  (1,1),
  (1,1,1),
  (1,0,0,1),
  (0,0,0,0,0),
  (0,0,0,0,0,0),
  (0,0,0,1,0,0,0),
  (1,0,0,1,1,0,0,1),
  (0,0,0,0,0,0,0,0,0),
  (0,0,0,0,0,0,0,0,0,0),
  (0,0,0,1,0,0,0,1,0,0,0),
  (1,0,0,1,1,0,0,1,1,0,0,1),
  (1,0,0,0,0,0,0,0,0,0,0,0,1),
  (1,1,0,0,0,0,0,0,0,0,0,0,1,1),
  (1,1,1,1,0,0,0,1,0,0,0,1,1,1,1),
)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 第 1 行：标准 Sierpiński 垫片 5 个面板 ----
  let xs1 = ((14, 238), (263, 458), (482, 677), (702, 897), (921, 1116))
  let labels1 = ("b=1", "b=2", "b=4", "b=8", "b=16")
  let labelsm = ("M=1", "M=3", "M=9", "M=27", "M=81")
  for k in range(5) {
    let (xa, xb) = xs1.at(k)
    sierp(xa, xb, 12, 183, k)
    // 细边框（白色三角边界）
    draw.line(P(xa, 183), P((xa + xb) / 2, 12), P(xb, 183), close: true, stroke: (thickness: 0.6pt, paint: luma(80)))
    draw.content(P((xa + xb) / 2, 467), text(size: 9pt)[#labels1.at(k)])
    draw.content(P((xa + xb) / 2, 505), text(size: 9pt)[#labelsm.at(k)])
  }
  draw.content(P(42, 168), text(size: 10pt)[1:])

  // ---- 第 2 行：版本 2 的 3 个面板（b=1, 4, 16）----
  // b=1：整块黑色三角形
  draw.line(P(14, 378), P(126, 207), P(238, 378), close: true, fill: black, stroke: none)
  // b=4：4 等分，全部朝下三角 + 顶角与底角朝上三角为黑
  let (xa, xb) = (482, 677)
  let (ya, yb) = (207, 378)
  for j in range(4) {
    for i in range(j + 1) {
      let isblack = (j == 0) or (j == 3 and (i == 0 or i == 3))
      up_tri(xa, xb, ya, yb, 4, i, j, if isblack { black } else { white })
    }
    for i in range(j) {
      down_tri(xa, xb, ya, yb, 4, i, j, black)
    }
  }
  // b=16：按采样表绘制 81 个黑色小三角形
  let (xc, xd) = (921, 1116)
  for j in range(16) {
    for (i, val) in v2u.at(j).enumerate() {
      if val == 1 { up_tri(xc, xd, ya, yb, 16, i, j, black) }
    }
    for (i, val) in v2d.at(j).enumerate() {
      if val == 1 { down_tri(xc, xd, ya, yb, 16, i, j, black) }
    }
  }
  draw.content(P(42, 368), text(size: 10pt)[2:])
})
