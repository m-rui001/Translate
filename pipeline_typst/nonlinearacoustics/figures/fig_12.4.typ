// =====================================================================
// 图 12.4 —— 传播路径几何：源高度 z=-h、参考高度 z=0、测量高度 z=ζ
// 原图：figures/fig_12.4.png（692×221 px）
//   三条水平参考线；两条平行斜射线由源点发出，与参考/测量线交于 A、B
//   坐标 z 竖直向上（右侧箭头）
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 692
#let H = 221
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三条水平参考线
  draw.line(P(362, 42), P(680, 42), stroke: 1.4pt)
  draw.line(P(352, 128), P(650, 128), stroke: 1.4pt)
  draw.line(P(318, 202), P(470, 202), stroke: 1.4pt)

  // 左侧文字与对应高度
  draw.content(P(10, 42), text(size: 11.5pt)[测量高度], anchor: "west")
  draw.content(P(245, 42), text(size: 11.5pt)[z = ζ], anchor: "west")
  draw.content(P(10, 128), text(size: 11.5pt)[参考高度], anchor: "west")
  draw.content(P(245, 128), text(size: 11.5pt)[z = 0], anchor: "west")
  draw.content(P(10, 202), text(size: 11.5pt)[源高度], anchor: "west")
  draw.content(P(245, 202), text(size: 11.5pt)[z = -h], anchor: "west")

  // 两条射线：从源点 (445,202) 向右上方发出
  // 射线 1 经过参考线 x≈510、测量线 x≈590；射线 2 经过参考线 x≈540、测量线 x≈630
  draw.line(P(445, 202), P(590, 42), stroke: 1.7pt)
  draw.line(P(445, 202), P(630, 42), stroke: 1.7pt)

  // 参考线交点 A
  draw.circle(P(505, 128), radius: 2.8 * u, fill: black, stroke: none)
  draw.content(P(478, 112), text(size: 11.5pt)[A], anchor: "center")
  // 测量线交点 B
  draw.content(P(520, 42), text(size: 11.5pt)[B], anchor: "center")

  // 参考线右侧水平虚线 + 竖直 z 箭头
  draw.line(P(550, 128), P(625, 128), stroke: (paint: black, thickness: 1.1pt, dash: (7pt, 5pt)))
  draw.line(P(625, 128), P(625, 88), stroke: 1.2pt)
  draw.line(P(625, 88), P(620, 100), stroke: 1.2pt)
  draw.line(P(625, 88), P(630, 100), stroke: 1.2pt)
  draw.content(P(640, 98), text(size: 11.5pt)[z], anchor: "west")
})
