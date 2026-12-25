// ============================================================
// 图 2.2：管道与压缩机站的成本构成占比（两个饼图）
// 原图 875×508 px；左：Pipeline，右：Compressor stations
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 9.29cm, margin: 0pt)
#set text(font: font, size: 9pt)
#let W = 875
#let H = 508

#canvas(length: 16cm / 875, {
  rect(0, 0, W, H, fill: white)
  let navy-pie = rgb("#2f3b85")
  let grey-pie = rgb("#a8a9ad")
  let cyan-pie = rgb("#2ea2d3")
  let green-pie = rgb("#177d35")

  // 左侧标题
  txt(200, 28, "管道", size: 12pt, fill: navy-pie, weight: "bold")
  // 左侧饼图：从正上方（-90°）顺时针依次为 Labor 49%、Misc 12%、Materials 33%、ROW 6%
  let cx = 201.0
  let cy = 304.0
  let r = 188.0
  wedge(cx, cy, r, -90, -90 + 360 * 0.49, navy-pie)
  wedge(cx, cy, r, -90 + 360 * 0.49, -90 + 360 * 0.61, cyan-pie)
  wedge(cx, cy, r, -90 + 360 * 0.61, -90 + 360 * 0.94, grey-pie)
  wedge(cx, cy, r, -90 + 360 * 0.94, 270, green-pie)
  // 左图各扇区标签
  txt(330, 282, "人工", size: 11pt, fill: white, weight: "bold")
  txt(330, 306, "49%", size: 11pt, fill: white, weight: "bold")
  txt(90, 288, "材料", size: 11pt, fill: white, weight: "bold")
  txt(90, 312, "33%", size: 11pt, fill: white, weight: "bold")
  txt(160, 384, "其他", size: 11pt, fill: white, weight: "bold")
  txt(160, 408, "12%", size: 11pt, fill: white, weight: "bold")
  txt(170, 148, "其他地区", size: 10.5pt, fill: white, weight: "bold")
  txt(170, 172, "6%", size: 10.5pt, fill: white, weight: "bold")

  // 右侧标题
  txt(673, 28, "压缩机站", size: 12pt, fill: navy-pie, weight: "bold")
  // 右侧饼图：Labor 31%、Misc 17%、Materials 51%、ROW 1%
  let cx2 = 672.0
  let cy2 = 303.0
  let r2 = 189.0
  wedge(cx2, cy2, r2, -90, -90 + 360 * 0.31, navy-pie)
  wedge(cx2, cy2, r2, -90 + 360 * 0.31, -90 + 360 * 0.48, cyan-pie)
  wedge(cx2, cy2, r2, -90 + 360 * 0.48, -90 + 360 * 0.99, grey-pie)
  wedge(cx2, cy2, r2, -90 + 360 * 0.99, 270, green-pie)
  // 右图各扇区标签
  txt(778, 210, "人工", size: 11pt, fill: white, weight: "bold")
  txt(778, 234, "31%", size: 11pt, fill: white, weight: "bold")
  txt(568, 328, "材料", size: 11pt, fill: white, weight: "bold")
  txt(568, 352, "51%", size: 11pt, fill: white, weight: "bold")
  txt(778, 366, "其他", size: 11pt, fill: white, weight: "bold")
  txt(778, 390, "17%", size: 11pt, fill: white, weight: "bold")
  // ROW 1% 位于上方，带引线标注
  txt(580, 100, "其他地区", size: 10pt, fill: navy-pie, weight: "bold")
  txt(568, 124, "1%", size: 10.5pt, fill: navy-pie, weight: "bold")
  seg(618, 112, 640, 112, col: grey-pie, w: 0.8pt)
  seg(640, 112, 662, 104, col: grey-pie, w: 0.8pt)
})
