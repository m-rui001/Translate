#import "../_vec_common.typ": *
// 放大镜图形：绿色背景上的蓝色镜片与棕色手柄
#fig(379, 216, 8 / 379, P => {
  draw.rect(P(0, 0), P(379, 216), fill: rgb("#4a6741"), stroke: none)
  // 手柄（斜向右下）
  draw.line(P(205, 118), P(350, 185), stroke: (paint: rgb("#5a4632"), thickness: 13pt, cap: "round"))
  draw.line(P(210, 115), P(348, 180), stroke: (paint: rgb("#7a5c40"), thickness: 5pt, cap: "round"))
  // 镜框
  draw.circle(P(120, 88), radius: 1.35cm, fill: rgb("#6b4a2f"), stroke: none)
  draw.circle(P(120, 88), radius: 1.34cm, fill: none, stroke: (paint: white, thickness: 1.4pt))
  // 镜片（蓝色椭圆，用一个圆近似）
  draw.circle(P(115, 88), radius: 1.08cm, fill: rgb("#2f8fc4"), stroke: (paint: rgb("#1d5f86"), thickness: 2pt))
  // 镜片反光与绿色倒影
  draw.line(P(68, 60), P(105, 42), stroke: (paint: rgb("#7ec8e8"), thickness: 3pt, cap: "round"))
  draw.line(P(125, 75), P(140, 70), stroke: (paint: rgb("#3f7a35"), thickness: 4pt, cap: "round"))
})
