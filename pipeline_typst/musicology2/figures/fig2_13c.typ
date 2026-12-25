// fig2_13c（CeTZ 重绘，歌曲标题标签可视化）
// 原图：fig2_13c.jpeg（1117×656 px）；橙色圆形节点按原图位置与半径量取，标签文字对应 OCR 文本块。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 7.04745cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.6pt, lang: "en")
#let W = 1117
#let H = 656
#let u = 12/1117
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let nodes = (
  (x: 1026.5, y: 279.5, r: 17.4),
  (x: 392.5, y: 77.5, r: 18.0),
  (x: 481.5, y: 443.5, r: 18.0),
  (x: 156.5, y: 276.5, r: 18.1),
  (x: 128.5, y: 346.5, r: 18.0),
  (x: 348.5, y: 79.5, r: 18.0),
  (x: 274.5, y: 18.5, r: 18.0),
  (x: 93.5, y: 425.5, r: 18.0),
  (x: 312.5, y: 26.5, r: 18.0),
  (x: 158.5, y: 323.5, r: 18.0),
  (x: 221.5, y: 411.5, r: 18.0),
  (x: 575.5, y: 205.5, r: 18.0),
  (x: 613.5, y: 278.5, r: 18.0),
  (x: 878.5, y: 141.5, r: 18.0),
  (x: 286.5, y: 116.5, r: 17.9),
  (x: 1003.5, y: 475.5, r: 18.0),
  (x: 255.5, y: 120.5, r: 17.9),
  (x: 988.5, y: 417.5, r: 17.9),
  (x: 837.5, y: 586.5, r: 18.0),
  (x: 123.5, y: 308.5, r: 17.4),
  (x: 743.5, y: 552.5, r: 17.4),
  (x: 105.5, y: 162.5, r: 18.0),
  (x: 985.5, y: 210.5, r: 17.9),
  (x: 849.5, y: 511.5, r: 18.0),
  (x: 963.5, y: 311.5, r: 18.0),
  (x: 167.5, y: 147.5, r: 17.9),
  (x: 189.5, y: 119.5, r: 17.9),
  (x: 513.5, y: 261.5, r: 17.7),
  (x: 834.5, y: 141.5, r: 17.7),
  (x: 131.5, y: 133.5, r: 18.0),
  (x: 946.5, y: 171.5, r: 18.0),
  (x: 987.5, y: 345.5, r: 18.0),
  (x: 151.5, y: 61.5, r: 17.4),
  (x: 528.5, y: 379.5, r: 18.0),
  (x: 815.5, y: 519.5, r: 18.0),
  (x: 855.5, y: 193.5, r: 18.0),
  (x: 276.5, y: 45.5, r: 17.7),
  (x: 369.5, y: 110.5, r: 18.0),
  (x: 401.5, y: 112.5, r: 18.0),
  (x: 598.5, y: 384.5, r: 18.0),
  (x: 275.5, y: 444.5, r: 17.2),
  (x: 69.5, y: 154.5, r: 18.0),
  (x: 59.5, y: 357.5, r: 17.9),
  (x: 145.5, y: 411.5, r: 17.7),
  (x: 910.5, y: 243.5, r: 17.7),
  (x: 239.5, y: 507.5, r: 19.0),
  (x: 190.5, y: 172.5, r: 18.8),
  (x: 918.5, y: 445.5, r: 17.4),
  (x: 238.5, y: 439.5, r: 18.0),
  (x: 315.5, y: 60.5, r: 18.0),
  (x: 487.5, y: 481.5, r: 18.0),
  (x: 538.5, y: 459.5, r: 18.0),
  (x: 48.5, y: 324.5, r: 17.9),
  (x: 319.5, y: 482.5, r: 17.9),
  (x: 581.5, y: 121.5, r: 17.4),
  (x: 949.5, y: 343.5, r: 18.0),
  (x: 627.5, y: 148.5, r: 17.9),
  (x: 187.5, y: 382.5, r: 17.7),
  (x: 39.5, y: 289.5, r: 16.9),
  (x: 334.5, y: 118.5, r: 16.9),
  (x: 900.5, y: 481.5, r: 18.0),
  (x: 225.5, y: 148.5, r: 17.7),
  (x: 599.5, y: 348.5, r: 17.7),
  (x: 101.5, y: 206.5, r: 18.0),
  (x: 931.5, y: 550.5, r: 18.0),
  (x: 576.5, y: 459.5, r: 16.9),
  (x: 533.5, y: 347.5, r: 20.2),
  (x: 609.5, y: 318.5, r: 18.2),
  (x: 141.5, y: 473.5, r: 18.0),
  (x: 541.5, y: 504.5, r: 18.0),
  (x: 90.5, y: 242.5, r: 18.0),
  (x: 954.5, y: 527.5, r: 16.9),
  (x: 503.5, y: 350.5, r: 21.3),
  (x: 774.5, y: 575.5, r: 20.2),
  (x: 205.5, y: 501.5, r: 18.0),
  (x: 185.5, y: 39.5, r: 17.4),
  (x: 1028.5, y: 426.5, r: 16.9),
  (x: 791.5, y: 548.5, r: 21.3),
  (x: 570.5, y: 364.5, r: 20.2),
  (x: 522.5, y: 223.5, r: 18.0),
  (x: 1008.5, y: 238.5, r: 17.9),
  (x: 803.5, y: 577.5, r: 19.1),
  (x: 542.5, y: 258.5, r: 18.0),
  (x: 344.5, y: 36.5, r: 16.9),
  (x: 950.5, y: 239.5, r: 16.9),
  (x: 572.5, y: 171.5, r: 19.1),
  (x: 105.5, y: 107.5, r: 19.0),
  (x: 126.5, y: 86.5, r: 17.7),
  (x: 171.5, y: 197.5, r: 17.7),
  (x: 276.5, y: 73.5, r: 17.4),
  (x: 153.5, y: 227.5, r: 17.1),
  (x: 631.5, y: 183.5, r: 18.0),
  (x: 820.5, y: 169.5, r: 17.1),
  (x: 42.5, y: 243.5, r: 16.6),
  (x: 140.5, y: 383.5, r: 19.1),
  (x: 600.5, y: 139.5, r: 19.1),
  (x: 886.5, y: 203.5, r: 19.1),
  (x: 620.5, y: 246.5, r: 19.1),
  (x: 984.5, y: 504.5, r: 19.1),
  (x: 1037.5, y: 371.5, r: 17.2),
  (x: 1033.5, y: 317.5, r: 16.9),
  (x: 285.5, y: 502.5, r: 15.5),
  (x: 261.5, y: 482.5, r: 14.7),
  (x: 242.5, y: 32.5, r: 19.9),
  (x: 586.5, y: 416.5, r: 19.1),
  (x: 868.5, y: 577.5, r: 19.1),
  (x: 910.5, y: 151.5, r: 19.1),
  (x: 512.5, y: 320.5, r: 20.2),
  (x: 1017.5, y: 395.5, r: 20.2),
  (x: 955.5, y: 378.5, r: 19.1),
  (x: 484.5, y: 405.5, r: 16.6),
  (x: 914.5, y: 181.5, r: 20.2),
  (x: 883.5, y: 503.5, r: 19.1),
  (x: 171.5, y: 490.5, r: 14.5),
  (x: 993.5, y: 285.5, r: 20.2),
  (x: 124.5, y: 278.5, r: 19.1),
  (x: 983.5, y: 252.5, r: 18.0),
  (x: 217.5, y: 38.5, r: 16.6),
  (x: 93.5, y: 133.5, r: 16.9),
  (x: 125.5, y: 243.5, r: 16.9),
  (x: 890.5, y: 539.5, r: 16.9),
  (x: 81.5, y: 311.5, r: 18.0),
  (x: 48.5, y: 198.5, r: 15.8),
  (x: 928.5, y: 483.5, r: 20.2),
  (x: 117.5, y: 447.5, r: 14.5),
  (x: 956.5, y: 202.5, r: 15.8),
  (x: 946.5, y: 408.5, r: 16.9),
  (x: 763.5, y: 524.5, r: 19.1),
  (x: 565.5, y: 488.5, r: 15.2),
  (x: 297.5, y: 467.5, r: 15.5),
  (x: 130.5, y: 197.5, r: 17.9),
)
#let reds = (
  (x: 663.1, y: 222.5, r: 8.8),
  (x: 312.8, y: 276.7, r: 8.8),
  (x: 789.4, y: 352.3, r: 8.8),
)
#let blues = (
  (x: 620.0, y: 452.9, r: 18.0),
)
#let labels = (
  (x: 298, y: 146, t: "FRobudiabong"),
  (x: 396, y: 140, t: "SBagig:\"Bonjo..."),
  (x: 223, y: 149, t: "oong:"),
  (x: 226, y: 178, t: "ong.."),
  (x: 603, y: 178, t: "ong."),
  (x: 648, y: 177, t: "Xuang.."),
  (x: 209, y: 200, t: "Ratok."),
  (x: 804, y: 196, t: "Song:\"KaR!"),
  (x: 554, y: 223, t: "aima"),
  (x: 195, y: 227, t: "awang..."),
  (x: 21, y: 228, t: "Son"),
  (x: 848, y: 222, t: "Song.Sora"),
  (x: 870, y: 234, t: "Song\"A"),
  (x: 982, y: 231, t: "naier"),
  (x: 664, y: 252, t: "ComparisonofRepertoire"),
  (x: 16, y: 273, t: "Song"),
  (x: 664, y: 278, t: "View "),
  (x: 900, y: 270, t: "Song:\"Mays"),
  (x: 163, y: 305, t: "CupaBuayan.."),
  (x: 314, y: 306, t: "Repertoirefrom2015-2016"),
  (x: 22, y: 317, t: "Song"),
  (x: 641, y: 308, t: "tang.."),
  (x: 485, y: 320, t: "Sor"),
  (x: 933, y: 318, t: "Song"),
  (x: 314, y: 333, t: "View \""),
  (x: 634, y: 346, t: "buru.."),
  (x: 503, y: 348, t: "song"),
  (x: 18, y: 353, t: "Song:\""),
  (x: 1054, y: 345, t: "Solok..."),
  (x: 925, y: 373, t: "Song."),
  (x: 482, y: 376, t: "SongStn"),
  (x: 983, y: 374, t: "\"SanghArauk."),
  (x: 631, y: 378, t: "man.."),
  (x: 790, y: 381, t: "Repertoirefrom2003-2004"),
  (x: 51, y: 387, t: "Song: \"Fatim."),
  (x: 1066, y: 376, t: "0..."),
  (x: 458, y: 405, t: "Song"),
  (x: 938, y: 406, t: "Songidt"),
  (x: 790, y: 409, t: "View \""),
  (x: 1058, y: 402, t: ".ndang..."),
  (x: 52, y: 416, t: "Song:\"S"),
  (x: 238, y: 441, t: "ato"),
  (x: 90, y: 454, t: "Song:\"Bayua."),
  (x: 1004, y: 446, t: "Indang"),
  (x: 133, y: 472, t: "SongSungtgegRat"),
  (x: 602, y: 485, t: "oealfking the."),
  (x: 874, y: 474, t: "Sol"),
  (x: 175, y: 488, t: "Song."),
  (x: 138, y: 503, t: "Song:\"Suayan."),
  (x: 482, y: 508, t: "Song:\"Lubuak"),
  (x: 987, y: 506, t: "omg!"),
  (x: 314, y: 510, t: "agafig:\"Lubuak..."),
  (x: 1024, y: 506, t: "Tigo..."),
  (x: 167, y: 514, t: "Rendition"),
  (x: 582, y: 516, t: "\"Tig..."),
  (x: 544, y: 532, t: "Song.Pariaman..."),
  (x: 999, y: 535, t: "g.\"Ense..."),
  (x: 924, y: 556, t: "ong"),
  (x: 975, y: 555, t: "Balam jo..."),
  (x: 803, y: 573, t: "Jambatar"),
  (x: 948, y: 579, t: "\"Lawang..."),
  (x: 832, y: 648, t: "Aboutthisvisualization"),
  (x: 1026, y: 280, t: "Song: ..."),
  (x: 392, y: 78, t: "Song: ..."),
  (x: 482, y: 444, t: "Song: ..."),
  (x: 128, y: 346, t: "Song: ..."),
  (x: 348, y: 80, t: "Song: ..."),
  (x: 274, y: 18, t: "Song: ..."),
  (x: 878, y: 142, t: "Song: ..."),
  (x: 256, y: 120, t: "Song: ..."),
  (x: 744, y: 552, t: "Song: ..."),
  (x: 106, y: 162, t: "Song: ..."),
  (x: 850, y: 512, t: "Song: ..."),
  (x: 168, y: 148, t: "Song: ..."),
  (x: 514, y: 262, t: "Song: ..."),
  (x: 834, y: 142, t: "Song: ..."),
  (x: 946, y: 172, t: "Song: ..."),
  (x: 152, y: 62, t: "Song: ..."),
  (x: 146, y: 412, t: "Song: ..."),
  (x: 240, y: 508, t: "Song: ..."),
  (x: 918, y: 446, t: "Song: ..."),
  (x: 538, y: 460, t: "Song: ..."),
  (x: 582, y: 122, t: "Song: ..."),
  (x: 188, y: 382, t: "Song: ..."),
  (x: 102, y: 206, t: "Song: ..."),
  (x: 570, y: 364, t: "Song: ..."),
  (x: 344, y: 36, t: "Song: ..."),
  (x: 106, y: 108, t: "Song: ..."),
  (x: 276, y: 74, t: "Song: ..."),
  (x: 620, y: 246, t: "Song: ..."),
  (x: 586, y: 416, t: "Song: ..."),
  (x: 868, y: 578, t: "Song: ..."),
  (x: 124, y: 278, t: "Song: ..."),
  (x: 218, y: 38, t: "Song: ..."),
  (x: 82, y: 312, t: "Song: ..."),
  (x: 298, y: 468, t: "Song: ..."),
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
  .replace("oealfking the.", "追踪中……")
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
