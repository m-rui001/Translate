// fig2_8b（CeTZ 重绘，歌曲关联可视化网络图）
// 原图：fig2_8b.jpeg（1102×924 px）；彩色节点按原图逐一量取，标签位置对应 OCR 文本块。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 10.06171cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, lang: "en")
#let W = 1102
#let H = 924
#let u = 12/1102
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let linec = rgb(170,170,170)
#let nodes = (
  (x: 577.6, y: 119.6, r: 24, fill: rgb(247,178,120)),
  (x: 683.9, y: 133.5, r: 24, fill: rgb(247,178,120)),
  (x: 394.1, y: 141.4, r: 24, fill: rgb(247,178,120)),
  (x: 614.8, y: 210.6, r: 24, fill: rgb(247,178,120)),
  (x: 435.9, y: 211.5, r: 24, fill: rgb(247,178,120)),
  (x: 530.4, y: 263.5, r: 24, fill: rgb(247,178,120)),
  (x: 375.7, y: 326.7, r: 24, fill: rgb(247,178,120)),
  (x: 305.3, y: 456.2, r: 24, fill: rgb(247,178,120)),
  (x: 696.7, y: 480.8, r: 24, fill: rgb(247,178,120)),
  (x: 572.0, y: 565.1, r: 24, fill: rgb(247,178,120)),
  (x: 794.8, y: 564.8, r: 24, fill: rgb(247,178,120)),
  (x: 571.3, y: 752.3, r: 24, fill: rgb(247,178,120)),
  (x: 632.4, y: 153.3, r: 24, fill: rgb(242,112,169)),
  (x: 378.0, y: 222.1, r: 24, fill: rgb(242,112,169)),
  (x: 629.6, y: 245.5, r: 24, fill: rgb(242,112,169)),
  (x: 804.0, y: 259.0, r: 24, fill: rgb(242,112,169)),
  (x: 701.5, y: 268.2, r: 24, fill: rgb(242,112,169)),
  (x: 309.5, y: 288.0, r: 24, fill: rgb(242,112,169)),
  (x: 434.1, y: 334.1, r: 24, fill: rgb(242,112,169)),
  (x: 749.4, y: 404.5, r: 24, fill: rgb(242,112,169)),
  (x: 781.3, y: 445.2, r: 24, fill: rgb(242,112,169)),
  (x: 126.4, y: 490.7, r: 24, fill: rgb(242,112,169)),
  (x: 301.3, y: 510.1, r: 24, fill: rgb(242,112,169)),
  (x: 273.5, y: 635.4, r: 24, fill: rgb(242,112,169)),
  (x: 379.9, y: 661.8, r: 24, fill: rgb(242,112,169)),
  (x: 524.3, y: 96.0, r: 24, fill: rgb(168,240,128)),
  (x: 450.4, y: 156.7, r: 24, fill: rgb(168,240,128)),
  (x: 751.4, y: 265.5, r: 24, fill: rgb(168,240,128)),
  (x: 826.8, y: 377.1, r: 24, fill: rgb(168,240,128)),
  (x: 369.5, y: 508.6, r: 24, fill: rgb(168,240,128)),
  (x: 488.9, y: 575.6, r: 24, fill: rgb(168,240,128)),
  (x: 422.8, y: 633.6, r: 24, fill: rgb(168,240,128)),
  (x: 537.6, y: 412.6, r: 24, fill: rgb(235,30,30)),
)
#let edges = (
  (0, 12),
  (0, 25),
  (0, 32),
  (1, 3),
  (1, 12),
  (1, 32),
  (2, 4),
  (2, 13),
  (2, 26),
  (2, 32),
  (3, 5),
  (3, 12),
  (3, 14),
  (3, 32),
  (4, 13),
  (4, 26),
  (4, 32),
  (5, 14),
  (5, 18),
  (5, 32),
  (6, 17),
  (6, 18),
  (6, 32),
  (7, 21),
  (7, 22),
  (7, 29),
  (7, 32),
  (8, 9),
  (8, 10),
  (8, 19),
  (8, 20),
  (8, 32),
  (9, 11),
  (9, 30),
  (9, 32),
  (10, 20),
  (10, 32),
  (11, 31),
  (11, 32),
  (12, 32),
  (13, 17),
  (13, 32),
  (14, 16),
  (14, 32),
  (15, 16),
  (15, 27),
  (15, 32),
  (16, 27),
  (16, 32),
  (17, 32),
  (18, 32),
  (19, 20),
  (19, 28),
  (19, 32),
  (20, 28),
  (20, 32),
  (21, 22),
  (21, 32),
  (22, 23),
  (22, 29),
  (22, 32),
  (23, 24),
  (23, 32),
  (24, 31),
  (24, 32),
  (25, 26),
  (25, 32),
  (26, 32),
  (27, 32),
  (28, 32),
  (29, 32),
  (30, 31),
  (30, 32),
  (31, 32),
)
#let labels = (
  (x: 524, y: 133, t: "Audio..."),
  (x: 569, y: 158, t: "Rendition"),
  (x: 687, y: 173, t: "Rendition..."),
  (x: 590, y: 192, t: "Re"),
  (x: 658, y: 194, t: "toire..."),
  (x: 434, y: 252, t: "Rendition..."),
  (x: 586, y: 249, t: "Rend"),
  (x: 374, y: 262, t: "Repertoire:"),
  (x: 625, y: 248, t: "tio"),
  (x: 623, y: 282, t: "Repertoire:."),
  (x: 529, y: 303, t: "TypeofSong..."),
  (x: 742, y: 304, t: "RepertoirehudRepertoire..."),
  (x: 308, y: 326, t: "Repertoire:"),
  (x: 196, y: 356, t: "Son"),
  (x: 280, y: 357, t: "ter..."),
  (x: 404, y: 370, t: "RenditieBple:Mak."),
  (x: 235, y: 403, t: "Repertoirefrom..."),
  (x: 827, y: 416, t: "Audio..."),
  (x: 537, y: 452, t: "Song:\"SuntiangPatahBatikam\""),
  (x: 726, y: 444, t: "Repert"),
  (x: 538, y: 490, t: "View>"),
  (x: 782, y: 484, t: "Repertoire..."),
  (x: 271, y: 495, t: "Rer"),
  (x: 127, y: 530, t: "Song:\"Jambatan..."),
  (x: 697, y: 520, t: "Rendition..."),
  (x: 344, y: 548, t: "Song,rifigge:Wedding..."),
  (x: 570, y: 604, t: "Rendition..."),
  (x: 795, y: 603, t: "Rendition..."),
  (x: 489, y: 614, t: "Audio..."),
  (x: 273, y: 673, t: "Place: Lake..."),
  (x: 430, y: 672, t: "ideo...."),
  (x: 608, y: 686, t: "ReperRoipertoire:.."),
  (x: 380, y: 702, t: "Repertoire..."),
  (x: 571, y: 791, t: "Rendition..."),
  (x: 841, y: 904, t: "About this visualization| Legend| Inspector|EFull screen"),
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
      draw.content(P(l.x, l.y), anchor: "center", text(size: 5.4pt, fill: ink, s))
    }
  }
  draw.rect(P(555, 268), P(595, 288), radius: 0.05, fill: rgb(30, 80, 200), stroke: none)
  draw.content(P(575, 278), anchor: "center", text(size: 6.4pt, fill: white, weight: "bold")[查看 »])
  draw.content(P(W - 10, H - 18), anchor: "east", text(size: 5.6pt, fill: rgb(60, 60, 60))[关于此可视化 | 图例 | 检查器 | 全屏])
})
