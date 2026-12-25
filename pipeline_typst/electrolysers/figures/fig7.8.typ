// 图 7.8：膜电极两侧的层状结构（流道—扩散层—催化层—隔膜）与过电位分解
// 蓝色曲线为两侧浓度/过电位分布，L 为膜厚，η_c0、η_a0 为阴极/阳极侧过电位特征值。原图 767 × 775 px
#set page(width: 11cm, height: 11 * 775 / 767 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 20pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 767
#let H = 775
#let CW = 11
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-blue = rgb("#bcd6ed")
#let c-gray = rgb("#e6e6e6")
#let c-line = rgb("#1a5d8e")

#let _arrow(a, b, thickness: 2.4pt, scale: 1.3) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}
#let _darrow(a, b, thickness: 2.6pt, scale: 1.35) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: scale),
           end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 水平层状截面（x: 110..650）----
  // 顶部流道（白色）
  draw.rect(P(140, 60), P(560, 140), fill: white, stroke: 2.4pt + c-ink)
  // 顶部扩散层（浅蓝）
  draw.rect(P(140, 140), P(560, 240), fill: c-blue, stroke: 2.4pt + c-ink)
  // 顶部催化层（薄灰）
  draw.rect(P(140, 240), P(560, 285), fill: c-gray, stroke: 2.4pt + c-ink)
  // 隔膜（中部白色）
  draw.rect(P(140, 285), P(560, 490), fill: white, stroke: 2.4pt + c-ink)
  draw.content(P(350, 388), text(size: 18pt)[膜], anchor: "center")
  // 底部催化层
  draw.rect(P(140, 490), P(560, 535), fill: c-gray, stroke: 2.4pt + c-ink)
  // 底部扩散层
  draw.rect(P(140, 535), P(560, 635), fill: c-blue, stroke: 2.4pt + c-ink)
  // 底部流道
  draw.rect(P(140, 635), P(560, 715), fill: white, stroke: 2.4pt + c-ink)

  // 层名（右侧）
  draw.content(P(568, 96), text(size: 12pt)[流道], anchor: "west")
  draw.content(P(568, 190), text(size: 12pt)[扩散层], anchor: "west")
  draw.content(P(568, 262), text(size: 12pt)[催化剂层], anchor: "west")
  draw.content(P(568, 585), text(size: 12pt)[扩散层], anchor: "west")
  draw.content(P(568, 672), text(size: 12pt)[流道], anchor: "west")

  // ---- 蓝色浓度/过电位曲线（左侧竖直方向分布）----
  // 上部：自流道到催化层逐步下降（阴极侧）
  let top = (
    (175, 80), (175, 140), (175, 180), (190, 220), (215, 260), (235, 330), (245, 420), (248, 490),
  )
  draw.line(..top.map(((a, b)) => P(a, b)), stroke: 3.2pt + c-line)
  // 下部：自隔膜经催化层、扩散层到流道（阳极侧）
  let bot = (
    (248, 490), (252, 540), (270, 570), (305, 600), (360, 630), (450, 650), (540, 658), (580, 660),
  )
  draw.line(..bot.map(((a, b)) => P(a, b)), stroke: 3.2pt + c-line)

  // ---- 过电位与膜厚标注 ----
  draw.content(P(110, 210), text(size: 18pt)[$eta_"c0"$], anchor: "east")
  draw.content(P(110, 575), text(size: 18pt)[$eta_"a0"$], anchor: "east")
  _darrow(P(100, 290), P(100, 488), thickness: 2.6pt, scale: 1.35)
  draw.content(P(68, 388), text(size: 20pt, style: "italic")[L], anchor: "center")

  // 入口/出口流动箭头
  _arrow(P(700, 124), P(570, 124), thickness: 2.6pt, scale: 1.35)
  _arrow(P(570, 698), P(700, 698), thickness: 2.6pt, scale: 1.35)
})
