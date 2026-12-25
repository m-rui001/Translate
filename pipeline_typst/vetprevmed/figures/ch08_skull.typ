// =====================================================================
// 图 ch08_skull —— 犬颅骨侧面线描与齿列标注（犬齿、切齿、前臼齿、臼齿）
// 原图：ch08_skull.png（320 × 154 px）
// =====================================================================
#set page(width: 10cm, height: 154 / 320 * 10cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 10 / 320
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#4a4a4a")
#let ln = (paint: ink, thickness: 1.1pt)
#let ln-thin = (paint: ink, thickness: 0.8pt)

// 细箭头（黑）
#let arrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), mark: (end: ">", fill: ink, scale: 1.5), stroke: (paint: rgb("#111111"), thickness: 0.8pt))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(320, 154), fill: white, stroke: none)

  // 原图上下边框线（左右留缺口）
  draw.line(P(0, 3), P(320, 3), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(0, 150), P(90, 150), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(218, 150), P(320, 150), stroke: (paint: ink, thickness: 0.9pt))

  // ============ 颅骨轮廓（线描，朝左） ============
  // 脑颅（右侧大弧）
  draw.catmull(
    P(142, 18), P(196, 8), P(252, 12), P(292, 32), P(306, 62), P(304, 96),
    P(286, 122), P(252, 132), P(210, 128), P(176, 120), P(160, 102),
    P(172, 84), P(162, 62), P(146, 48),
    close: true, fill: white, stroke: ln,
  )
  // 眼眶（大圆）
  draw.circle(P(196, 44), radius: 21 * u, fill: white, stroke: ln)
  // 鼻孔/鼻腔（左侧开口）
  draw.catmull(P(100, 28), P(118, 20), P(140, 24), P(138, 42), P(122, 52), P(104, 46), close: true, fill: white, stroke: ln)
  // 颧弓斜线
  draw.catmull(P(212, 58), P(244, 68), P(270, 76), stroke: ln)
  draw.catmull(P(170, 60), P(206, 68), P(234, 64), stroke: ln)
  // 鼻侧细骨线
  draw.catmull(P(108, 46), P(130, 52), P(150, 48), stroke: ln-thin)
  draw.catmull(P(110, 58), P(134, 60), P(156, 54), stroke: ln-thin)

  // 上颌骨（带齿槽的锯齿线）
  draw.line(
    P(98, 56), P(112, 60), P(126, 66), P(138, 74), P(150, 80), P(162, 82),
    P(170, 88), P(182, 86), P(194, 92), P(206, 88), P(220, 96), P(232, 94),
    stroke: ln,
  )
  // 上齿：切齿（小）、犬齿（长尖）、前臼齿/臼齿（三角锯齿）
  // 切齿 3 枚小三角
  for x in (100, 106, 112) {
    draw.line(P(x, 60), P(x + 2, 72), P(x + 6, 64), close: true, fill: white, stroke: ln-thin)
  }
  // 犬齿（大尖牙，向下）
  draw.line(P(118, 68), P(116, 94), P(124, 82), P(128, 70), close: true, fill: white, stroke: ln)
  // 上颌前臼齿与臼齿（锯齿）
  for (x, h) in ((136, 12), (146, 14), (156, 15), (166, 15), (177, 14), (188, 14), (200, 12), (212, 11)) {
    draw.line(P(x, 80 + (x - 136) * 0.12), P(x + 5, 80 + h + (x - 136) * 0.12), P(x + 10, 80 + (x - 136) * 0.12), close: true, fill: white, stroke: ln-thin)
  }

  // 下颌骨（从左下犬齿后延伸至右侧关节）
  draw.catmull(
    P(98, 108), P(130, 118), P(176, 124), P(226, 126), P(268, 118),
    P(286, 106), P(280, 94), P(262, 100), P(232, 104), P(192, 104),
    P(152, 100), P(122, 96), P(98, 96),
    close: true, fill: white, stroke: ln,
  )
  // 下犬齿（向上尖）
  draw.line(P(98, 100), P(98, 84), P(104, 94), P(108, 100), close: true, fill: white, stroke: ln)
  // 下切齿（小三角朝上）
  for x in (102, 108, 114) {
    draw.line(P(x, 98), P(x + 2, 88), P(x + 5, 98), close: true, fill: white, stroke: ln-thin)
  }
  // 下颌前臼齿/臼齿（向上锯齿）
  for (x, h) in ((122, 11), (132, 13), (143, 14), (154, 14), (166, 13), (178, 12), (190, 11), (202, 10)) {
    let y0 = 102 - (x - 122) * 0.06
    draw.line(P(x, y0), P(x + 5, y0 - h), P(x + 10, y0), close: true, fill: white, stroke: ln-thin)
  }
  // 颞下颌关节（右侧小圆）
  draw.circle(P(282, 102), radius: 7 * u, fill: white, stroke: ln)
  // 颅底骨缝线
  draw.catmull(P(244, 108), P(256, 120), P(270, 128), stroke: ln-thin)

  // ============ 文字与箭头 ============
  draw.content(P(42, 76), anchor: "center", text(size: 10.5pt, weight: "bold")[犬齿])
  arrow(68, 76, 108, 78)

  draw.content(P(42, 104), anchor: "center", text(size: 10.5pt, weight: "bold")[切齿])
  arrow(68, 104, 100, 104)

  draw.content(P(132, 141), anchor: "center", text(size: 10.5pt, weight: "bold")[前臼齿])
  arrow(128, 130, 148, 108)
  arrow(148, 130, 160, 112)

  draw.content(P(196, 141), anchor: "center", text(size: 10.5pt, weight: "bold")[臼齿])
  arrow(196, 130, 194, 102)
})
