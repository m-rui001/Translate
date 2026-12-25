// fig2_8c（CeTZ 重绘，歌曲关联可视化网络图）
// 原图：fig2_8c.jpeg（1281×902 px）；彩色节点按原图逐一量取，标签位置对应 OCR 文本块。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 8.44965cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, lang: "en")
#let W = 1281
#let H = 902
#let u = 12/1281
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let linec = rgb(170,170,170)
#let nodes = (
  (x: 622.8, y: 278.0, r: 19, fill: rgb(247,178,120)),
  (x: 581.2, y: 296.6, r: 19, fill: rgb(247,178,120)),
  (x: 808.1, y: 302.8, r: 19, fill: rgb(247,178,120)),
  (x: 502.7, y: 426.7, r: 19, fill: rgb(247,178,120)),
  (x: 856.0, y: 551.0, r: 19, fill: rgb(247,178,120)),
  (x: 541.7, y: 610.7, r: 19, fill: rgb(247,178,120)),
  (x: 770.2, y: 671.1, r: 19, fill: rgb(247,178,120)),
  (x: 799.7, y: 733.4, r: 19, fill: rgb(247,178,120)),
  (x: 248.4, y: 106.3, r: 19, fill: rgb(242,112,169)),
  (x: 204.2, y: 149.4, r: 19, fill: rgb(242,112,169)),
  (x: 1111.4, y: 202.2, r: 19, fill: rgb(242,112,169)),
  (x: 179.3, y: 204.8, r: 19, fill: rgb(242,112,169)),
  (x: 1151.4, y: 237.3, r: 19, fill: rgb(242,112,169)),
  (x: 1178.3, y: 280.9, r: 19, fill: rgb(242,112,169)),
  (x: 721.7, y: 291.1, r: 19, fill: rgb(242,112,169)),
  (x: 659.7, y: 337.5, r: 19, fill: rgb(242,112,169)),
  (x: 751.3, y: 337.9, r: 18, fill: rgb(242,112,169)),
  (x: 1190.9, y: 337.2, r: 18, fill: rgb(242,112,169)),
  (x: 556.3, y: 367.8, r: 19, fill: rgb(242,112,169)),
  (x: 464.9, y: 375.4, r: 19, fill: rgb(242,112,169)),
  (x: 786.7, y: 408.0, r: 19, fill: rgb(242,112,169)),
  (x: 875.8, y: 429.0, r: 19, fill: rgb(242,112,169)),
  (x: 137.9, y: 465.4, r: 19, fill: rgb(242,112,169)),
  (x: 822.3, y: 466.5, r: 19, fill: rgb(242,112,169)),
  (x: 906.8, y: 494.9, r: 19, fill: rgb(242,112,169)),
  (x: 136.8, y: 536.9, r: 19, fill: rgb(242,112,169)),
  (x: 457.7, y: 541.1, r: 18, fill: rgb(242,112,169)),
  (x: 493.6, y: 569.8, r: 19, fill: rgb(242,112,169)),
  (x: 502.4, y: 666.2, r: 19, fill: rgb(242,112,169)),
  (x: 545.2, y: 678.9, r: 19, fill: rgb(242,112,169)),
  (x: 584.1, y: 695.7, r: 19, fill: rgb(242,112,169)),
  (x: 650.5, y: 721.6, r: 19, fill: rgb(242,112,169)),
  (x: 444.7, y: 772.2, r: 19, fill: rgb(242,112,169)),
  (x: 608.1, y: 817.2, r: 18, fill: rgb(242,112,169)),
  (x: 669.7, y: 277.3, r: 19, fill: rgb(168,240,128)),
  (x: 984.9, y: 288.0, r: 19, fill: rgb(168,240,128)),
  (x: 537.9, y: 324.4, r: 19, fill: rgb(168,240,128)),
  (x: 491.2, y: 333.9, r: 19, fill: rgb(168,240,128)),
  (x: 824.5, y: 398.3, r: 19, fill: rgb(168,240,128)),
  (x: 467.5, y: 488.5, r: 18, fill: rgb(168,240,128)),
  (x: 809.5, y: 593.3, r: 19, fill: rgb(168,240,128)),
  (x: 736.6, y: 625.5, r: 19, fill: rgb(168,240,128)),
  (x: 674.0, y: 678.2, r: 19, fill: rgb(168,240,128)),
  (x: 659.5, y: 492.0, r: 19, fill: rgb(235,30,30)),
)
#let edges = (
  (0, 1),
  (0, 15),
  (0, 34),
  (0, 43),
  (1, 36),
  (1, 43),
  (2, 14),
  (2, 16),
  (2, 43),
  (3, 19),
  (3, 39),
  (3, 43),
  (4, 24),
  (4, 40),
  (4, 43),
  (5, 27),
  (5, 28),
  (5, 43),
  (6, 7),
  (6, 41),
  (6, 43),
  (7, 41),
  (7, 43),
  (8, 9),
  (8, 11),
  (8, 43),
  (9, 11),
  (9, 43),
  (10, 12),
  (10, 13),
  (10, 35),
  (10, 43),
  (11, 43),
  (12, 13),
  (12, 17),
  (12, 35),
  (12, 43),
  (13, 17),
  (13, 43),
  (14, 16),
  (14, 34),
  (14, 43),
  (15, 34),
  (15, 43),
  (16, 43),
  (17, 43),
  (18, 36),
  (18, 37),
  (18, 43),
  (19, 37),
  (19, 43),
  (20, 23),
  (20, 38),
  (20, 43),
  (21, 23),
  (21, 24),
  (21, 38),
  (21, 43),
  (22, 25),
  (22, 43),
  (23, 38),
  (23, 43),
  (24, 43),
  (25, 43),
  (26, 27),
  (26, 39),
  (26, 43),
  (27, 43),
  (28, 29),
  (28, 32),
  (28, 43),
  (29, 30),
  (29, 32),
  (29, 43),
  (30, 31),
  (30, 33),
  (30, 43),
  (31, 33),
  (31, 42),
  (31, 43),
  (32, 43),
  (33, 43),
  (34, 43),
  (35, 43),
  (36, 37),
  (36, 43),
  (37, 43),
  (38, 43),
  (39, 43),
  (40, 41),
  (40, 43),
  (41, 42),
  (41, 43),
  (42, 43),
)
#let labels = (
  (x: 256, y: 138, t: "ople:Mar.."),
  (x: 206, y: 180, t: "People:Si Sri"),
  (x: 180, y: 234, t: "People:NPK"),
  (x: 1105, y: 233, t: "People:"),
  (x: 1136, y: 268, t: "People:P"),
  (x: 350, y: 282, t: "Rendition:\"SuntiangPatahBatikam07/15/2016"),
  (x: 350, y: 310, t: "View*"),
  (x: 644, y: 308, t: "enditiocAudios"),
  (x: 983, y: 318, t: "Audio..."),
  (x: 1178, y: 312, t: "People: In..."),
  (x: 582, y: 328, t: "Rendition..."),
  (x: 710, y: 322, t: "Repertoip"),
  (x: 810, y: 334, t: "Rendition..."),
  (x: 500, y: 364, t: "dio.."),
  (x: 525, y: 355, t: "Audp"),
  (x: 698, y: 367, t: "RepertoirefromRepertoire:.."),
  (x: 1190, y: 368, t: "People:Upiak.."),
  (x: 554, y: 398, t: "Repertoire:"),
  (x: 460, y: 404, t: "Repertoire"),
  (x: 1038, y: 404, t: "Rendition:\"SuntiangPatahBatikam'02/06/2004"),
  (x: 822, y: 429, t: "Audio..."),
  (x: 789, y: 440, t: "Repertoires"),
  (x: 1036, y: 432, t: "View*"),
  (x: 426, y: 460, t: "Rendition:\"SuntiangPatahBatilkam04/10/2004"),
  (x: 879, y: 462, t: "epertoire..."),
  (x: 138, y: 496, t: "People..."),
  (x: 426, y: 490, t: "View,"),
  (x: 823, y: 498, t: "Repertoire..."),
  (x: 464, y: 518, t: "Audio..."),
  (x: 660, y: 524, t: "Song:\"SuntiangPatahBatikam\""),
  (x: 312, y: 534, t: "Rendition:\"SuntiangPatahBatikam\"02/09/2004"),
  (x: 907, y: 525, t: "People:Mak..."),
  (x: 310, y: 564, t: "View"),
  (x: 660, y: 554, t: "View"),
  (x: 138, y: 566, t: "People:Fahmi"),
  (x: 444, y: 569, t: "Repertoit"),
  (x: 858, y: 582, t: "Rendition..."),
  (x: 488, y: 600, t: "Repertoire?"),
  (x: 810, y: 623, t: "Audio..."),
  (x: 538, y: 640, t: "Rendition"),
  (x: 722, y: 655, t: "Image:Wed"),
  (x: 496, y: 696, t: "Song Cluster"),
  (x: 770, y: 702, t: "Type of Song..-"),
  (x: 528, y: 711, t: "Repertoiret"),
  (x: 684, y: 710, t: ".co..."),
  (x: 580, y: 726, t: "Place: Lak.."),
  (x: 652, y: 751, t: "Repertoire..."),
  (x: 800, y: 764, t: "Rendition.."),
  (x: 444, y: 802, t: "Song:\"Jambatan.."),
  (x: 609, y: 848, t: "Song:\"Tigo..."),
  (x: 1030, y: 884, t: "About this visualization I Legend I Inspector I EFull screen"),
)

#let zh(t) = (
  t
  .replace("About this visualization| Legend| Inspector|EFull screen", "")
  .replace("About this visualization I Legend I Inspector I EFull screen", "")
  .replace("About this visualization | Legend | Inspector | Full screen", "")
  .replace("Song Cluster", "歌曲聚类")
  .replace("Type of Song", "歌曲类型")
  .replace("TypeofSong", "歌曲类型")
  .replace("Song,rifigge:Wedding", "歌曲：婚礼")
  .replace("Image:Wed", "图像：婚礼")
  .replace("RenditieBple:", "演绎版本：")
  .replace("enditiocAudio", "演绎版本 音频")
  .replace("ReperRoipertoire", "曲目")
  .replace("Rendition:", "演绎版本：")
  .replace("Rendition", "演绎版本")
  .replace("Repertoirefrom", "曲目来自")
  .replace("Repertoirehud", "曲目与")
  .replace("Repertoire:", "曲目：")
  .replace("Repertoire", "曲目")
  .replace("Repertoip", "曲目")
  .replace("Repertoit", "曲目")
  .replace("Repert", "曲目")
  .replace("Rer", "曲目")
  .replace("epertoire", "曲目")
  .replace("toire", "曲目")
  .replace("toir", "曲目")
  .replace("Song:", "歌曲：")
  .replace("Song", "歌曲")
  .replace("People:", "人物：")
  .replace("People", "人物")
  .replace("ople:", "人物：")
  .replace("Place:", "地点：")
  .replace("Place", "地点")
  .replace("Audio", "音频")
  .replace("Audp", "音频")
  .replace("View*", "查看 »")
  .replace("View>", "查看 »")
  .replace("View,", "查看 »")
  .replace("View", "查看")
  .replace("Rend", "演绎")
  .replace("tio", "版本")
  .replace("Son", "歌")
  .replace("ter...", "曲……")
  .replace("ideo....", "音频……")
  .replace("dio..", "音频……")
  .replace(".co...", "……")
  .replace("Re", "演")
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb(242,242,242), stroke: none)
  for (i, j) in edges {
    let a = nodes.at(i); let b = nodes.at(j)
    draw.line(P(a.x, a.y), P(b.x, b.y), stroke: 0.7pt + linec)
  }
  for n in nodes {
    draw.circle(P(n.x, n.y), radius: n.r * u, fill: n.fill, stroke: none)
  }
  for l in labels {
    let s = zh(l.t)
    if s != "" {
      let w = calc.min(90, s.len() * 4.0)
      draw.rect(P(l.x - w, l.y - 8), P(l.x + w, l.y + 8), fill: rgb(242,242,242).transparentize(65%), stroke: none)
      draw.content(P(l.x, l.y), anchor: "center", text(size: 4.9pt, fill: ink, s))
    }
  }
  draw.rect(P(555, 268), P(595, 288), radius: 0.05, fill: rgb(30, 80, 200), stroke: none)
  draw.content(P(575, 278), anchor: "center", text(size: 6.4pt, fill: white, weight: "bold")[查看 »])
  draw.content(P(W - 10, H - 18), anchor: "east", text(size: 5.6pt, fill: rgb(60, 60, 60))[关于此可视化 | 图例 | 检查器 | 全屏])
})
