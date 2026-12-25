// fig2_13b（CeTZ 重绘，歌曲标题标签可视化）
// 原图：fig2_13b.jpeg（1274×842 px）；橙色圆形节点按原图位置与半径量取，标签文字对应 OCR 文本块。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 7.93093cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.6pt, lang: "en")
#let W = 1274
#let H = 842
#let u = 12/1274
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let nodes = (
  (x: 854.5, y: 509.5, r: 21.3),
  (x: 654.5, y: 455.5, r: 21.1),
  (x: 676.5, y: 181.5, r: 21.0),
  (x: 1057.5, y: 300.5, r: 21.3),
  (x: 619.5, y: 420.5, r: 21.0),
  (x: 1035.5, y: 417.5, r: 21.2),
  (x: 632.5, y: 237.5, r: 21.3),
  (x: 1094.5, y: 274.5, r: 21.3),
  (x: 736.5, y: 617.5, r: 21.0),
  (x: 862.5, y: 135.5, r: 21.3),
  (x: 553.5, y: 150.5, r: 21.0),
  (x: 908.5, y: 596.5, r: 21.3),
  (x: 601.5, y: 275.5, r: 21.3),
  (x: 894.5, y: 166.5, r: 21.1),
  (x: 710.5, y: 83.5, r: 21.3),
  (x: 698.5, y: 480.5, r: 21.3),
  (x: 603.5, y: 96.5, r: 22.4),
  (x: 503.5, y: 347.5, r: 21.2),
  (x: 612.5, y: 319.5, r: 21.8),
  (x: 882.5, y: 90.5, r: 21.3),
  (x: 788.5, y: 84.5, r: 21.3),
  (x: 1098.5, y: 315.5, r: 21.3),
  (x: 528.5, y: 189.5, r: 21.2),
  (x: 723.5, y: 147.5, r: 21.1),
  (x: 755.5, y: 513.5, r: 21.3),
  (x: 1025.5, y: 376.5, r: 21.1),
  (x: 1097.5, y: 361.5, r: 21.2),
  (x: 785.5, y: 132.5, r: 21.1),
  (x: 1058.5, y: 347.5, r: 20.2),
  (x: 1064.5, y: 458.5, r: 21.0),
  (x: 591.5, y: 228.5, r: 21.3),
  (x: 982.5, y: 450.5, r: 21.1),
  (x: 635.5, y: 517.5, r: 21.3),
  (x: 677.5, y: 141.5, r: 21.3),
  (x: 962.5, y: 235.5, r: 21.3),
  (x: 1056.5, y: 251.5, r: 21.3),
  (x: 619.5, y: 373.5, r: 21.2),
  (x: 893.5, y: 547.5, r: 21.2),
  (x: 1007.5, y: 111.5, r: 21.2),
  (x: 588.5, y: 174.5, r: 20.2),
  (x: 626.5, y: 123.5, r: 22.4),
  (x: 754.5, y: 73.5, r: 21.3),
  (x: 823.5, y: 124.5, r: 21.3),
  (x: 829.5, y: 21.5, r: 21.3),
  (x: 538.5, y: 378.5, r: 21.2),
  (x: 909.5, y: 53.5, r: 22.4),
  (x: 975.5, y: 383.5, r: 22.4),
  (x: 1042.5, y: 498.5, r: 21.3),
  (x: 942.5, y: 201.5, r: 21.2),
  (x: 992.5, y: 494.5, r: 21.2),
  (x: 820.5, y: 624.5, r: 20.2),
  (x: 937.5, y: 164.5, r: 22.4),
  (x: 720.5, y: 525.5, r: 20.2),
  (x: 978.5, y: 297.5, r: 20.2),
  (x: 740.5, y: 114.5, r: 21.3),
  (x: 1023.5, y: 319.5, r: 21.3),
  (x: 557.5, y: 484.5, r: 21.2),
  (x: 574.5, y: 344.5, r: 20.2),
  (x: 834.5, y: 89.5, r: 21.3),
  (x: 703.5, y: 40.5, r: 21.3),
  (x: 988.5, y: 554.5, r: 21.3),
  (x: 915.5, y: 517.5, r: 21.2),
  (x: 1087.5, y: 230.5, r: 20.2),
  (x: 996.5, y: 346.5, r: 22.4),
  (x: 935.5, y: 443.5, r: 22.3),
  (x: 557.5, y: 205.5, r: 21.3),
  (x: 517.5, y: 409.5, r: 21.2),
  (x: 781.5, y: 620.5, r: 21.3),
  (x: 946.5, y: 60.5, r: 21.2),
  (x: 501.5, y: 299.5, r: 21.3),
  (x: 633.5, y: 158.5, r: 21.3),
  (x: 668.5, y: 54.5, r: 21.3),
  (x: 669.5, y: 503.5, r: 21.3),
  (x: 948.5, y: 588.5, r: 21.3),
  (x: 1034.5, y: 138.5, r: 21.0),
  (x: 908.5, y: 121.5, r: 22.4),
  (x: 679.5, y: 546.5, r: 21.3),
  (x: 809.5, y: 569.5, r: 21.3),
  (x: 893.5, y: 486.5, r: 22.4),
  (x: 584.5, y: 130.5, r: 21.3),
  (x: 773.5, y: 21.5, r: 21.2),
  (x: 996.5, y: 417.5, r: 20.2),
  (x: 879.5, y: 30.5, r: 21.3),
  (x: 948.5, y: 481.5, r: 21.3),
  (x: 537.5, y: 331.5, r: 21.2),
  (x: 640.5, y: 76.5, r: 20.2),
  (x: 1083.5, y: 422.5, r: 21.3),
  (x: 1069.5, y: 388.5, r: 21.3),
  (x: 963.5, y: 130.5, r: 21.2),
  (x: 864.5, y: 566.5, r: 21.3),
  (x: 583.5, y: 388.5, r: 21.2),
  (x: 979.5, y: 87.5, r: 21.2),
  (x: 627.5, y: 195.5, r: 22.4),
  (x: 874.5, y: 612.5, r: 22.4),
  (x: 794.5, y: 508.5, r: 21.2),
  (x: 513.5, y: 234.5, r: 20.2),
  (x: 688.5, y: 602.5, r: 20.2),
  (x: 998.5, y: 246.5, r: 22.4),
  (x: 1021.5, y: 272.5, r: 22.3),
  (x: 550.5, y: 249.5, r: 20.2),
  (x: 1022.5, y: 212.5, r: 20.2),
  (x: 615.5, y: 477.5, r: 20.1),
  (x: 978.5, y: 165.5, r: 20.2),
  (x: 674.5, y: 103.5, r: 20.2),
  (x: 1025.5, y: 461.5, r: 21.3),
  (x: 774.5, y: 585.5, r: 20.2),
  (x: 565.5, y: 292.5, r: 20.2),
  (x: 535.5, y: 451.5, r: 19.1),
  (x: 739.5, y: 39.5, r: 19.1),
  (x: 745.5, y: 563.5, r: 19.1),
  (x: 1051.5, y: 171.5, r: 21.3),
  (x: 1060.5, y: 204.5, r: 19.1),
)
#let reds = (
  (x: 795.5, y: 323.5, r: 10.5),
  (x: 331.4, y: 511.9, r: 10.5),
)
#let blues = (
  (x: 296.0, y: 383.8, r: 22.0),
)
#let labels = (
  (x: 722, y: 184, t: "Song:"),
  (x: 895, y: 200, t: "Sosgng"),
  (x: 683, y: 215, t: "ng\"Randang"),
  (x: 914, y: 238, t: "Song:"),
  (x: 963, y: 238, t: "odan"),
  (x: 649, y: 271, t: "'Ratok.."),
  (x: 488, y: 272, t: "Song"),
  (x: 604, y: 271, t: "Song"),
  (x: 928, y: 270, t: "song"),
  (x: 977, y: 271, t: "Lawau"),
  (x: 956, y: 332, t: "Song:"),
  (x: 796, y: 358, t: "Repertoirefrom2015-2016"),
  (x: 1130, y: 350, t: "ak"),
  (x: 485, y: 382, t: "Song:\"Ta"),
  (x: 795, y: 392, t: "View"),
  (x: 1117, y: 396, t: "\"Bola\""),
  (x: 295, y: 418, t: "Tracking the..."),
  (x: 484, y: 446, t: "Song:T"),
  (x: 1084, y: 454, t: "Sunigakkabau.."),
  (x: 516, y: 488, t: "Rendi"),
  (x: 1090, y: 492, t: "Riduak..."),
  (x: 1064, y: 532, t: "Bayu..."),
  (x: 332, y: 545, t: "ComparisonofRepertoire"),
  (x: 59, y: 550, t: "Repertoirefrom...."),
  (x: 554, y: 542, t: "Song:\""),
  (x: 586, y: 574, t: "Song:\"Sun"),
  (x: 1042, y: 566, t: "Fariaman..."),
  (x: 332, y: 579, t: "View >"),
  (x: 621, y: 595, t: "Song:\"Bujang"),
  (x: 990, y: 590, t: "SonegMuaro..."),
  (x: 652, y: 616, t: "Song.."),
  (x: 950, y: 622, t: "ong：\"Katungga."),
  (x: 678, y: 635, t: "Song:\"Koto To"),
  (x: 920, y: 830, t: "About this visualization|Legend"),
  (x: 1146, y: 830, t: "InspectorFFullsc"),
  (x: 854, y: 510, t: "Song: ..."),
  (x: 654, y: 456, t: "Song: ..."),
  (x: 1058, y: 300, t: "Song: ..."),
  (x: 620, y: 420, t: "Song: ..."),
  (x: 1036, y: 418, t: "Song: ..."),
  (x: 1094, y: 274, t: "Song: ..."),
  (x: 736, y: 618, t: "Song: ..."),
  (x: 862, y: 136, t: "Song: ..."),
  (x: 554, y: 150, t: "Song: ..."),
  (x: 908, y: 596, t: "Song: ..."),
  (x: 710, y: 84, t: "Song: ..."),
  (x: 698, y: 480, t: "Song: ..."),
  (x: 604, y: 96, t: "Song: ..."),
  (x: 612, y: 320, t: "Song: ..."),
  (x: 882, y: 90, t: "Song: ..."),
  (x: 788, y: 84, t: "Song: ..."),
  (x: 528, y: 190, t: "Song: ..."),
  (x: 756, y: 514, t: "Song: ..."),
  (x: 1026, y: 376, t: "Song: ..."),
  (x: 786, y: 132, t: "Song: ..."),
  (x: 1058, y: 348, t: "Song: ..."),
  (x: 592, y: 228, t: "Song: ..."),
  (x: 982, y: 450, t: "Song: ..."),
  (x: 636, y: 518, t: "Song: ..."),
  (x: 678, y: 142, t: "Song: ..."),
  (x: 1056, y: 252, t: "Song: ..."),
  (x: 620, y: 374, t: "Song: ..."),
  (x: 894, y: 548, t: "Song: ..."),
  (x: 1008, y: 112, t: "Song: ..."),
  (x: 588, y: 174, t: "Song: ..."),
  (x: 830, y: 22, t: "Song: ..."),
  (x: 538, y: 378, t: "Song: ..."),
  (x: 910, y: 54, t: "Song: ..."),
  (x: 976, y: 384, t: "Song: ..."),
  (x: 992, y: 494, t: "Song: ..."),
  (x: 820, y: 624, t: "Song: ..."),
  (x: 938, y: 164, t: "Song: ..."),
  (x: 740, y: 114, t: "Song: ..."),
  (x: 574, y: 344, t: "Song: ..."),
  (x: 834, y: 90, t: "Song: ..."),
  (x: 704, y: 40, t: "Song: ..."),
  (x: 936, y: 444, t: "Song: ..."),
  (x: 634, y: 158, t: "Song: ..."),
  (x: 680, y: 546, t: "Song: ..."),
  (x: 810, y: 570, t: "Song: ..."),
  (x: 894, y: 486, t: "Song: ..."),
  (x: 774, y: 22, t: "Song: ..."),
  (x: 1070, y: 388, t: "Song: ..."),
  (x: 964, y: 130, t: "Song: ..."),
  (x: 514, y: 234, t: "Song: ..."),
  (x: 1022, y: 212, t: "Song: ..."),
  (x: 616, y: 478, t: "Song: ..."),
  (x: 1026, y: 462, t: "Song: ..."),
  (x: 566, y: 292, t: "Song: ..."),
  (x: 746, y: 564, t: "Song: ..."),
  (x: 1052, y: 172, t: "Song: ..."),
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
