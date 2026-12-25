// =====================================================================
// 图 10.1 —— 金属锂表面 SEI 层的理想特性（CeTZ 手工重绘）
// 原图：figures/fig10.1.png（800×631 px）
// 三层绿色嵌套三角形：外层为理想特性（离子电导、机械强度、化学稳定性），
// 中层为无机/有机 SEI 层，内层为无机/有机混合 SEI 层，中心为 SEI 改性。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 800
#let H = 631
#let u = 14.58 / W
#set page(width: 14.58cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 颜色取自原图
#let c-dark = rgb("#5bc13a")   // 外层深绿
#let c-mid = rgb("#abe28e")    // 中层浅绿
#let c-light = rgb("#e1f4d6")  // 内层淡绿
#let c-red = rgb("#d62b1f")    // 中心红字

// 嵌套三角形：顶点 + 底边左右端点
#let tri(ax, ay, bx, by, cx, cy, fill) = draw.line(P(ax, ay), P(bx, by), P(cx, cy), close: true, fill: fill, stroke: 1.6pt + white)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三层三角形（自外向内）
  tri(400, 4, 5, 625, 795, 625, c-dark)
  tri(400, 112, 132, 548, 668, 548, c-mid)
  tri(400, 240, 236, 495, 564, 495, c-light)

  // 外层左斜边文字：沿边自左下向右上排布
  draw.content(P(226, 362), text(size: 13pt, weight: "bold", fill: white, rotate(-59deg)[高锂离子电导率]), anchor: "center")
  // 外层右斜边文字
  draw.content(P(580, 360), text(size: 13pt, weight: "bold", fill: white, rotate(59deg)[优异的机械强度]), anchor: "center")

  // 中层左侧文字（无机 SEI 层）
  draw.content(P(313, 372), text(size: 12.5pt, weight: "bold", fill: rgb("#1a1a1a"), rotate(-59deg)[无机 SEI 层]), anchor: "center")
  // 中层右侧文字（有机 SEI 层）
  draw.content(P(495, 372), text(size: 12.5pt, weight: "bold", fill: rgb("#1a1a1a"), rotate(59deg)[有机 SEI 层]), anchor: "center")

  // 内层中心：SEI 改性（红字两行）
  draw.content(P(400, 370), text(size: 14pt, weight: "bold", fill: c-red)[SEI], anchor: "center")
  draw.content(P(400, 404), text(size: 14pt, weight: "bold", fill: c-red)[改性], anchor: "center")

  // 内层底部：无机/有机混合 SEI 层
  draw.content(P(400, 526), text(size: 12pt, weight: "bold", fill: rgb("#1a1a1a"))[无机/有机混合 SEI 层], anchor: "center")
  // 外层底部：良好化学稳定性
  draw.content(P(400, 598), text(size: 12.5pt, weight: "bold", fill: white)[良好的化学稳定性], anchor: "center")
})
