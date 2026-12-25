// =====================================================================
// 图 8.9 —— 伪外围顶点搜索示意（CeTZ 手工重绘）
// 原图：pipeline_typst/sparselinearsystems/figures/fig8.9.png（352×172 px）
//
// 内容：一个 2×4 网格图，顶点 5,6,7,8 在上行，1,2,3,4 在下行。
// 边只连接相邻的同行顶点以及竖直方向 5–1、7–3、8–4（6–2 之间无边），
// 对应算法 8.4 进行层次搜索时的图结构。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 352
#let H = 172
#let u = 11 / W
#set page(width: 11cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#151515")
#let r = 29

// 1 到 8 号顶点的原图像素坐标（下标 0 对应顶点 1）
#let pos = (
  (46, 128), (132, 128), (220, 128), (306, 128),
  (46, 42), (132, 42), (218, 42), (306, 42),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平边：上行 5-6-7-8，下行 1-2-3-4
  draw.line(P(..pos.at(4)), P(..pos.at(5)), P(..pos.at(6)), P(..pos.at(7)), stroke: 1.2pt + ink)
  draw.line(P(..pos.at(0)), P(..pos.at(1)), P(..pos.at(2)), P(..pos.at(3)), stroke: 1.2pt + ink)
  // 竖直边：5-1、7-3、8-4（注意 6 与 2 之间没有边）
  for (a, b) in ((4, 0), (6, 2), (7, 3)) {
    draw.line(P(..pos.at(a)), P(..pos.at(b)), stroke: 1.2pt + ink)
  }

  // 顶点与编号
  for (i, p) in pos.enumerate() {
    draw.circle(P(..p), radius: r * u, fill: white, stroke: 1.2pt + ink)
    draw.content(P(..p), anchor: "center", text(size: 17pt, fill: ink, font: "Times New Roman")[#(i + 1)])
  }
})
