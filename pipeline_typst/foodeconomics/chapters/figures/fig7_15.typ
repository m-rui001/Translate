// 图 7.15 能量平衡的生理与心理社会决定因素（人体矢量示意）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 744
#let wcm = 14.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let blue = rgb("#4a7ab0")
#let brown = rgb("#9a5a2a")
#let soft = rgb("#888888")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(24, 18, [经济与心理社会因素：], size: fs(28), weight: "bold", fill: blue, anchor: "north-west")
  txt(24, 54, [知觉、认知与 \ 有意努力], size: fs(24), fill: blue, anchor: "north-west")
  txt(510, 154, [生物与生理过程：], size: fs(28), weight: "bold", fill: brown, anchor: "north-west")
  txt(510, 190, [激素、神经递质与 \ 自主调节], size: fs(24), fill: brown, anchor: "north-west")
  // 人体轮廓（站立、双臂略张开）
  let body = ((380,100),(402,104),(422,120),(428,148),(424,170),(416,182),(428,196),(446,204),(458,220),(476,280),(494,322),(520,350),(536,360),(536,382),(520,394),(498,390),(474,372),(452,350),(462,430),(454,500),(442,570),(436,606),(418,622),(404,616),(398,580),(392,548),(386,520),(380,548),(372,590),(360,622),(342,618),(322,602),(322,570),(334,500),(332,430),(338,350),(300,378),(276,392),(254,388),(240,374),(244,354),(268,340),(292,318),(306,278),(322,220),(338,202),(350,190),(342,176),(336,152),(342,124),(358,106))
  // 多层彩色外发光
  for (col, t) in ((rgb("#e05a9a"), 16pt), (rgb("#7a5ae0"), 13pt), (rgb("#3aa0d8"), 10pt), (rgb("#4ab07a"), 8pt), (rgb("#d8c03a"), 6pt), (rgb("#e08a3a"), 4pt)) {
    draw.catmull(..body.map(p => P(p.at(0), p.at(1))), close: true, fill: none, stroke: (paint: col, thickness: t), )
  }
  draw.catmull(..body.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#fbfbfb"), stroke: (paint: ink, thickness: 2.6pt))
  // 左上蓝色弯箭头（心理社会因素 → 头部）
  curve(((292, 122), (300, 92), (330, 108), (360, 150)), col: rgb("#7a8ab0"), t: 7pt)
  arr((352, 142), (362, 152), col: rgb("#7a8ab0"), t: 7pt, scale: 0.55)
  // 右侧橙色弯箭头（生理过程 → 身体）
  curve(((405, 302), (460, 312), (492, 280), (476, 236), (448, 200)), col: brown, t: 8pt)
  arr((448, 200), (438, 184), col: brown, t: 8pt, scale: 0.55)
  // 底部能量平衡
  ln((195, 646), (566, 646), col: soft, t: 1.6pt)
  pl(((378, 648), (394, 648), (386, 676)), fill: rgb("#888888"), stroke: (paint: rgb("#888888"), thickness: 1pt), close: true)
  txt(385, 700, [能量平衡], size: fs(30), weight: "bold", fill: soft)
})
