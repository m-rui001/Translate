// fig2_13a（CeTZ 重绘，歌曲标题标签可视化）
// 原图：fig2_13a.jpeg（1152×925 px）；橙色圆形节点按原图位置与半径量取，标签文字对应 OCR 文本块。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 9.63542cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.6pt, lang: "en")
#let W = 1152
#let H = 925
#let u = 12/1152
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let nodes = (
  (x: 243.5, y: 350.5, r: 20.8),
  (x: 560.5, y: 510.5, r: 21.0),
  (x: 446.5, y: 111.5, r: 20.2),
  (x: 600.5, y: 323.5, r: 20.2),
  (x: 540.5, y: 132.5, r: 20.2),
  (x: 603.5, y: 502.5, r: 20.2),
  (x: 594.5, y: 230.5, r: 20.2),
  (x: 270.5, y: 223.5, r: 20.2),
  (x: 187.5, y: 507.5, r: 20.2),
  (x: 461.5, y: 150.5, r: 20.2),
  (x: 679.5, y: 456.5, r: 20.2),
  (x: 194.5, y: 244.5, r: 20.2),
  (x: 593.5, y: 458.5, r: 20.5),
  (x: 174.5, y: 282.5, r: 21.0),
  (x: 594.5, y: 588.5, r: 20.2),
  (x: 357.5, y: 544.5, r: 20.2),
  (x: 507.5, y: 596.5, r: 20.2),
  (x: 395.5, y: 110.5, r: 20.1),
  (x: 305.5, y: 517.5, r: 21.1),
  (x: 208.5, y: 426.5, r: 21.0),
  (x: 502.5, y: 638.5, r: 20.1),
  (x: 266.5, y: 313.5, r: 21.1),
  (x: 359.5, y: 207.5, r: 20.2),
  (x: 562.5, y: 261.5, r: 21.0),
  (x: 546.5, y: 561.5, r: 20.2),
  (x: 280.5, y: 481.5, r: 20.2),
  (x: 488.5, y: 116.5, r: 20.2),
  (x: 443.5, y: 569.5, r: 21.0),
  (x: 303.5, y: 258.5, r: 20.2),
  (x: 161.5, y: 325.5, r: 21.0),
  (x: 635.5, y: 272.5, r: 20.2),
  (x: 636.5, y: 356.5, r: 21.0),
  (x: 353.5, y: 124.5, r: 20.2),
  (x: 692.5, y: 415.5, r: 19.9),
  (x: 406.5, y: 562.5, r: 21.1),
  (x: 261.5, y: 527.5, r: 20.2),
  (x: 699.5, y: 370.5, r: 20.2),
  (x: 513.5, y: 540.5, r: 21.1),
  (x: 551.5, y: 180.5, r: 21.0),
  (x: 231.5, y: 238.5, r: 20.2),
  (x: 379.5, y: 630.5, r: 20.2),
  (x: 606.5, y: 383.5, r: 20.2),
  (x: 586.5, y: 545.5, r: 21.1),
  (x: 209.5, y: 467.5, r: 20.2),
  (x: 241.5, y: 484.5, r: 20.2),
  (x: 668.5, y: 254.5, r: 20.2),
  (x: 339.5, y: 599.5, r: 20.2),
  (x: 459.5, y: 649.5, r: 20.2),
  (x: 577.5, y: 154.5, r: 20.2),
  (x: 636.5, y: 437.5, r: 20.2),
  (x: 666.5, y: 497.5, r: 20.2),
  (x: 510.5, y: 220.5, r: 20.1),
  (x: 550.5, y: 219.5, r: 21.3),
  (x: 421.5, y: 620.5, r: 21.2),
  (x: 158.5, y: 368.5, r: 21.1),
  (x: 253.5, y: 438.5, r: 21.0),
  (x: 684.5, y: 331.5, r: 20.0),
  (x: 245.5, y: 397.5, r: 20.2),
  (x: 683.5, y: 293.5, r: 19.1),
  (x: 308.5, y: 623.5, r: 20.2),
  (x: 541.5, y: 623.5, r: 20.2),
  (x: 256.5, y: 184.5, r: 22.4),
  (x: 479.5, y: 569.5, r: 21.1),
  (x: 280.5, y: 155.5, r: 20.2),
  (x: 499.5, y: 184.5, r: 21.3),
  (x: 641.5, y: 313.5, r: 21.3),
  (x: 382.5, y: 588.5, r: 20.2),
  (x: 643.5, y: 404.5, r: 20.2),
  (x: 381.5, y: 155.5, r: 18.8),
  (x: 624.5, y: 558.5, r: 20.2),
  (x: 598.5, y: 281.5, r: 19.9),
  (x: 224.5, y: 201.5, r: 19.1),
  (x: 314.5, y: 135.5, r: 19.1),
  (x: 264.5, y: 263.5, r: 22.4),
  (x: 638.5, y: 471.5, r: 22.4),
  (x: 299.5, y: 190.5, r: 20.2),
  (x: 337.5, y: 166.5, r: 20.2),
  (x: 462.5, y: 611.5, r: 20.1),
  (x: 286.5, y: 596.5, r: 20.2),
  (x: 174.5, y: 465.5, r: 20.0),
  (x: 643.5, y: 230.5, r: 21.3),
  (x: 409.5, y: 653.5, r: 22.4),
  (x: 195.5, y: 337.5, r: 21.3),
  (x: 598.5, y: 182.5, r: 21.1),
  (x: 160.5, y: 427.5, r: 19.9),
  (x: 285.5, y: 560.5, r: 21.2),
  (x: 230.5, y: 280.5, r: 22.3),
  (x: 222.5, y: 555.5, r: 14.5),
  (x: 211.5, y: 371.5, r: 17.8),
  (x: 211.5, y: 308.5, r: 20.0),
  (x: 459.5, y: 202.5, r: 19.1),
  (x: 560.5, y: 595.5, r: 19.0),
  (x: 425.5, y: 180.5, r: 19.1),
)
#let reds = (
  (x: 431.6, y: 382.5, r: 10.2),
  (x: 847.0, y: 546.6, r: 10.1),
)
#let blues = (
  (x: 781.1, y: 658.6, r: 21.0),
)
#let labels = (
  (x: 499, y: 217, t: "SngArau."),
  (x: 440, y: 233, t: "KanbhiggPasam."),
  (x: 362, y: 241, t: "png:\"Ratok"),
  (x: 350, y: 255, t: "ndang.."),
  (x: 506, y: 253, t: "Song:Soineau"),
  (x: 262, y: 272, t: "ren"),
  (x: 544, y: 294, t: "Song:\"Koto"),
  (x: 565, y: 316, t: "Song"),
  (x: 289, y: 347, t: "Ratok"),
  (x: 124, y: 360, t: "Song"),
  (x: 579, y: 357, t: "Song:Kotd"),
  (x: 733, y: 368, t: "ig."),
  (x: 268, y: 384, t: "Bola"),
  (x: 133, y: 402, t: "Song\"K"),
  (x: 608, y: 390, t: "ong:"),
  (x: 722, y: 403, t: "buak.."),
  (x: 432, y: 416, t: "Repertoirefrom2003-2004"),
  (x: 594, y: 417, t: "Song:\"Rs."),
  (x: 266, y: 431, t: "Muaro."),
  (x: 432, y: 448, t: "View *"),
  (x: 724, y: 450, t: "ncang..."),
  (x: 174, y: 462, t: "Song Sarulub."),
  (x: 280, y: 475, t: "dang."),
  (x: 213, y: 474, t: "Sor"),
  (x: 600, y: 471, t: "Song"),
  (x: 664, y: 491, t: "ne:"),
  (x: 169, y: 498, t: "Song: Kamanyan"),
  (x: 214, y: 518, t: "Song:"),
  (x: 168, y: 540, t: "SongSiron"),
  (x: 675, y: 534, t: "ng..."),
  (x: 186, y: 554, t: "Song"),
  (x: 519, y: 544, t: "Son"),
  (x: 661, y: 559, t: "Indang..."),
  (x: 204, y: 589, t: "Song.\""),
  (x: 848, y: 580, t: "ComparisonofRepertoire"),
  (x: 627, y: 594, t: "ong"),
  (x: 237, y: 616, t: "Song:Suay"),
  (x: 848, y: 612, t: "View\""),
  (x: 256, y: 632, t: "Song:"),
  (x: 299, y: 630, t: "\"Band?"),
  (x: 344, y: 632, t: "Sur"),
  (x: 540, y: 659, t: "song..."),
  (x: 342, y: 674, t: "Song.."),
  (x: 522, y: 672, t: "\"Salawaik.."),
  (x: 430, y: 686, t: "Song:\"Renn Rf"),
  (x: 780, y: 693, t: "Tracking the..."),
  (x: 1020, y: 756, t: "Repertoirefrom.-"),
  (x: 888, y: 905, t: "About this visualization| Legend| Inspector|EFull screen"),
  (x: 560, y: 510, t: "Song: ..."),
  (x: 446, y: 112, t: "Song: ..."),
  (x: 540, y: 132, t: "Song: ..."),
  (x: 594, y: 230, t: "Song: ..."),
  (x: 270, y: 224, t: "Song: ..."),
  (x: 194, y: 244, t: "Song: ..."),
  (x: 174, y: 282, t: "Song: ..."),
  (x: 358, y: 544, t: "Song: ..."),
  (x: 508, y: 596, t: "Song: ..."),
  (x: 396, y: 110, t: "Song: ..."),
  (x: 306, y: 518, t: "Song: ..."),
  (x: 208, y: 426, t: "Song: ..."),
  (x: 488, y: 116, t: "Song: ..."),
  (x: 444, y: 570, t: "Song: ..."),
  (x: 304, y: 258, t: "Song: ..."),
  (x: 162, y: 326, t: "Song: ..."),
  (x: 636, y: 272, t: "Song: ..."),
  (x: 636, y: 356, t: "Song: ..."),
  (x: 354, y: 124, t: "Song: ..."),
  (x: 262, y: 528, t: "Song: ..."),
  (x: 552, y: 180, t: "Song: ..."),
  (x: 586, y: 546, t: "Song: ..."),
  (x: 460, y: 650, t: "Song: ..."),
  (x: 636, y: 438, t: "Song: ..."),
  (x: 422, y: 620, t: "Song: ..."),
  (x: 684, y: 332, t: "Song: ..."),
  (x: 280, y: 156, t: "Song: ..."),
  (x: 382, y: 588, t: "Song: ..."),
  (x: 224, y: 202, t: "Song: ..."),
  (x: 338, y: 166, t: "Song: ..."),
  (x: 644, y: 230, t: "Song: ..."),
  (x: 598, y: 182, t: "Song: ..."),
  (x: 212, y: 372, t: "Song: ..."),
  (x: 212, y: 308, t: "Song: ..."),
  (x: 560, y: 596, t: "Song: ..."),
  (x: 426, y: 180, t: "Song: ..."),
)

#let zh(t) = (
  t
  .replace("About this visualization | Legend | Inspector | ⛶ Full screen", "")
  .replace("About this visualization| Legend| Inspector|EFull screen", "")
  .replace("About this visualization|Legend", "")
  .replace("InspectorFFullsc", "")
  .replace("Aboutthisvisualization", "")
  .replace("ComparisonofRepertoire", "曲目比较")
  .replace("Repertoirefrom", "曲目来自 ")
  .replace("Tracking the...", "追踪中……")
  .replace("Song:\"", "歌曲：\"")
  .replace("Song:", "歌曲：")
  .replace("Song.\"", "歌曲：\"")
  .replace("Song.", "歌曲：")
  .replace("Song\"", "歌曲：\"")
  .replace("Song", "歌曲")
  .replace("Sosgng", "歌曲")
  .replace("SBagig:", "歌曲：")
  .replace("agafig:", "歌曲：")
  .replace("SonegMuaro...", "歌曲：Muaro...")
  .replace("png:\"Ratok", "歌曲：\"Ratok")
  .replace("oong:", "歌曲：")
  .replace("ong:", "歌曲：")
  .replace("ong..", "歌曲..")
  .replace("ong.", "歌曲.")
  .replace("song...", "歌曲……")
  .replace("song", "歌曲")
  .replace("View *", "查看 »")
  .replace("View >", "查看 »")
  .replace("View \"", "查看 »")
  .replace("View\"", "查看 »")
  .replace("View", "查看")
  .replace("Rendition", "演绎版本")
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb(242,242,242), stroke: none)
  // 淡灰色连线（示意环内关联）
  for i in range(nodes.len()) {
    let a = nodes.at(i); let b = nodes.at(calc.rem(i + 1, nodes.len()))
    if calc.abs(a.x - b.x) + calc.abs(a.y - b.y) < 240 { draw.line(P(a.x, a.y), P(b.x, b.y), stroke: 0.45pt + rgb(200,200,200)) }
  }
  for n in nodes { draw.circle(P(n.x, n.y), radius: n.r * u, fill: rgb(247,178,120), stroke: 0.5pt + rgb(215,140,85)) }
  for n in reds { draw.circle(P(n.x, n.y), radius: n.r * u, fill: rgb(220,30,30), stroke: none) }
  for n in blues { draw.circle(P(n.x, n.y), radius: n.r * u, fill: rgb(150,205,230), stroke: none) }
  for l in labels {
    let s = zh(l.t)
    if s != "" {
      let w = calc.min(120, s.len() * 3.1)
      draw.rect(P(l.x - w, l.y - 7), P(l.x + w, l.y + 7), fill: rgb(242,242,242).transparentize(72%), stroke: none)
      draw.content(P(l.x, l.y), anchor: "center", text(size: 4.7pt, fill: ink, s))
    }
  }
  // 页脚说明
  draw.content(P(W - 10, H - 22), anchor: "east", text(size: 6.2pt, fill: rgb(60, 60, 60))[关于此可视化 | 图例 | 检查器 | 全屏])
})
