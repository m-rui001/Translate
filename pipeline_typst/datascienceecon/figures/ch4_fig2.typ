// 图 4.2 递归划分：二维特征空间中用轴平行分裂构造叶节点
// 原图 921×638；圆圈、三角形为两类样本，方块为两个叶节点代表；实线为分裂边界。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 921
#let H = 638
#let wcm = 12.0
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let ink = luma(25)
#let blue = rgb("#3e70a0")

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 三类标记的中心坐标（原图像素）
#let circles = ((678, 97), (473, 122), (90, 194), (837, 204), (304, 222), (704, 275), (785, 276), (122, 294), (167, 345), (542, 369), (265, 395), (365, 418), (169, 428), (726, 458), (455, 484), (234, 488), (330, 518), (581, 539), (678, 543), (145, 563))
#let triangles = ((139, 61), (595, 72), (781, 88), (194, 96), (354, 134), (826, 143), (623, 181), (456, 208), (522, 208), (150, 213), (217, 282), (452, 299), (373, 330), (664, 330), (304, 336), (837, 379), (132, 512), (247, 552))
#let squares = ((726, 181), (741, 344))

#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)

  // 坐标轴（带箭头）
  draw.line(P(50, 610), P(50, 16), stroke: 1.05pt + ink, mark: (end: "stealth", scale: 0.75, fill: ink))
  draw.line(P(50, 600), P(892, 600), stroke: 1.05pt + ink, mark: (end: "stealth", scale: 0.75, fill: ink))

  // 递归分裂线：x1* 竖直，x2* 与 x2** 水平
  draw.line(P(401, 20), P(401, 600), stroke: 1.05pt + ink)
  draw.line(P(50, 170.5), P(401, 170.5), stroke: 1.05pt + ink)
  draw.line(P(401, 401.5), P(865, 401.5), stroke: 1.05pt + ink)

  // 样本点：圆圈（一类）
  for (x, y) in circles {
    draw.circle(P(x, y), radius: 11 * u * 1cm, fill: ink, stroke: 0.9pt + blue)
  }
  // 样本点：三角形（另一类）
  for (x, y) in triangles {
    draw.line(P(x, y - 12), P(x - 12, y + 9), P(x + 12, y + 9), P(x, y - 12),
      fill: ink, stroke: 0.9pt + blue)
  }
  // 两个方形叶节点
  for (x, y) in squares {
    draw.rect(P(x - 9, y + 9), P(x + 9, y - 9), fill: ink, stroke: 0.9pt + blue)
  }

  // 轴与分裂点标注
  draw.content(P(17, 20), text(size: 11pt, $x_2$), anchor: "center")
  draw.content(P(16, 173), text(size: 11pt, $x_2^*$), anchor: "center")
  draw.content(P(12, 407), text(size: 11pt, $x_2^(**)$), anchor: "center")
  draw.content(P(902, 619), text(size: 11pt, $x_1$), anchor: "center")
  draw.content(P(403, 619), text(size: 11pt, $x_1^*$), anchor: "center")
})
