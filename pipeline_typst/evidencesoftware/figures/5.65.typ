// 图 5.65　软件质量属性（完善性、适应性、纠错性）的实际值与估计值分布
// 原图：figures/5.65.png（724×735）
// 说明：三角形三个顶点为质量属性；红色空心圆为实际值、青色空心圆为估计值，
// 角部红/青弧线示意该属性的分布范围；右上角为图例。
#import "kit_es.typ": *

// 屏幕坐标系（y 向下）下按角度生成圆弧点列，角度单位为度
#let arcpts(cx, cy, r, a1, a2, n: 40) = {
  let pts = ()
  for i in range(n + 1) {
    let a = (a1 + (a2 - a1) * i / n) * 1deg
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  pts
}

#let W = 724
#let H = 735
#escanvas(W, H, 10cm, (P, u) => {
  let red = rgb("#e00000")
  let cy = rgb("#00d8d8")
  // 三角形骨架
  line(P, ((75, 644), (358, 162), (636, 644), (75, 644)), color: black, width: 1.3)

  // 顶点标签
  T(P, 358, 118, "完善性", size: 11)
  T(P, 60, 675, "适应性", size: 11, anchor: "west")
  T(P, 610, 675, "纠错性", size: 11, anchor: "west")

  // 角部弧线（红=实际，青=估计，略微错开）
  line(P, arcpts(380, 160, 138, 230, -45), color: red, width: 1.2)
  line(P, arcpts(388, 155, 146, 228, -43), color: cy, width: 1.1)
  line(P, arcpts(45, 625, 100, -95, 5), color: red, width: 1.2)
  line(P, arcpts(52, 620, 108, -93, 4), color: cy, width: 1.1)
  line(P, arcpts(640, 650, 70, 180, 270), color: red, width: 1.2)
  line(P, arcpts(648, 646, 78, 178, 272), color: cy, width: 1.1)

  // 估计值（青色空心圆）
  let est = (
    (192, 604), (194, 630), (470, 326), (410, 256), (490, 356), (522, 412),
    (214, 402), (244, 364),
  )
  for p in est {
    draw.circle(P(..p), radius: 16 * u, fill: none, stroke: (paint: cy, thickness: 1.5pt))
  }
  // 实际值（红色空心圆）
  let act = (
    (102, 602), (130, 548), (186, 456), (214, 400), (244, 362), (288, 296),
    (300, 208), (374, 208), (288, 258), (410, 258), (404, 294), (296, 362),
    (266, 450), (404, 406), (208, 500), (490, 354), (522, 410), (548, 462),
    (575, 512), (600, 552), (468, 326), (134, 626), (190, 626), (246, 626), (364, 626),
  )
  for p in act {
    draw.circle(P(..p), radius: 16 * u, fill: none, stroke: (paint: red, thickness: 1.5pt))
  }

  // 右上角图例
  draw.rect(P(470, 88), P(490, 108), fill: red, stroke: (paint: black, thickness: 0.9pt))
  T(P, 505, 98, "实际值", size: 8.5, anchor: "west")
  draw.rect(P(470, 128), P(490, 148), fill: cy, stroke: (paint: black, thickness: 0.9pt))
  T(P, 505, 138, "估计值", size: 8.5, anchor: "west")
})
