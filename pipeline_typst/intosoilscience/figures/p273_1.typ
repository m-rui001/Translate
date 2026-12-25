// 图：干旱条件与排水不良共同促进土壤盐分积累的概念示意
// 原图：figures/p273_1.jpg（835×376 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15
#let PW = 835
#let PH = 376
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "en")
#let ink = rgb(35, 35, 35)
#let olive = rgb(115, 112, 90)
// 椭圆辅助（CeTZ 用 draw.circle 的椭圆半径）
#let oval(cx, cy, rx, ry, fill, edge, lab) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: 0.9pt + edge)
  draw.content(P(cx, cy), text(size: 9pt, fill: ink)[#lab], anchor: "center")
}
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 左侧：干旱路径
  oval(190, 42, 135, 32, rgb(160, 158, 135), olive, [降水量少])
  oval(152, 118, 147, 30, rgb(160, 158, 135), olive, [热→高蒸发])
  // 两条弧线汇入 dry
  draw.line(P(325, 42), P(365, 55), P(383, 72), stroke: 1.2pt + ink)
  draw.line(P(299, 118), P(350, 115), P(378, 95), stroke: 1.2pt + ink)
  draw.circle(P(441, 82), radius: (61 * u, 30 * u), fill: rgb(125, 92, 42), stroke: none)
  draw.content(P(441, 82), text(size: 9.5pt, fill: white)[干燥], anchor: "center")
  // dry → leaching 向下粗箭头
  draw.line(P(441, 112), P(441, 150), stroke: 8pt + rgb(125, 92, 42))
  draw.line(P(441, 157), P(421, 132), P(461, 132), close: true, fill: rgb(125, 92, 42), stroke: none)

  // 右侧：排水不良路径
  oval(176, 270, 143, 25, rgb(181, 215, 232), rgb(110, 155, 185), [防渗层])
  oval(192, 344, 137, 24, rgb(181, 215, 232), rgb(110, 155, 185), [高地下水位])
  // 两条弧线汇入 poor drainage
  draw.line(P(318, 272), P(342, 290), P(348, 298), stroke: 1.2pt + ink)
  draw.line(P(300, 344), P(334, 335), P(350, 320), stroke: 1.2pt + ink)
  oval(431, 310, 94, 26, rgb(58, 156, 192), rgb(40, 120, 155), [排水不畅])
  // poor drainage → leaching 向上粗箭头
  draw.line(P(431, 284), P(431, 247), stroke: 7pt + rgb(58, 156, 192))
  draw.line(P(431, 240), P(412, 264), P(450, 264), close: true, fill: rgb(58, 156, 192), stroke: none)

  // 中部：淋溶圆角框
  draw.rect(P(355, 155), P(515, 245), radius: 16pt, fill: rgb(47, 143, 134), stroke: none)
  draw.content(P(435, 200), text(size: 10.5pt, fill: white)[↓ 浸出], anchor: "center")

  // 右侧：盐输出箭头块与结果框
  draw.line(P(528, 160), P(620, 160), P(620, 128), P(662, 181), P(620, 234), P(620, 202), P(528, 202), close: true, fill: rgb(45, 125, 75), stroke: none)
  draw.content(P(580, 181), text(size: 8.5pt, fill: white)[↓盐#linebreak()输出], anchor: "center")
  draw.rect(P(666, 155), P(825, 248), fill: rgb(75, 145, 60), stroke: none)
  draw.content(P(745, 200), text(size: 9pt, fill: white)[↑ #emph[盐分残留] #linebreak() #emph[在土壤中]], anchor: "center")
})
