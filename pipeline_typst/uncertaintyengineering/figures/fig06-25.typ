// =====================================================================
// 图 6.25 —— 意外系统诊断/影响评估与报告流程图
// 原图：figures/fig06-25.png（1000×354）
// 说明：方框 + 箭头；文字为原图中文。方框位置按原图像素量取，
//       多行标签按原图行距（约 29 px）居中排列。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 354
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let arr(a, b, t: 1pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.5),
)
// 方框 + 居中多行文字（行距用像素单位，避免字号换算错位）
#let box(x0, y0, x1, y1, lines, size: 11pt, lh: 29) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(1pt, black))
  let n = lines.len()
  for (i, s) in lines.enumerate() {
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 + (i - (n - 1) / 2) * lh),
      text(size: size, lang: "zh", region: "cn")[#s], anchor: "center", padding: 0pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 方框（坐标取自原图）
  box(10, 69, 154, 162, ([意外], [系统], [诊断]))
  box(201, 9, 350, 55, ([忽略],))
  box(168, 207, 316, 271, ([识别], [可能?]))
  box(381, 207, 517, 271, ([关键], [影响?]))
  box(582, 124, 718, 161, ([报告给 Y],))
  box(666, 220, 803, 260, ([报告给 X],))
  box(582, 306, 718, 344, ([报警],))
  box(851, 221, 988, 260, ([报警],))

  // 箭头（分支点与终点均按原图量取）
  arr((154, 114), (250, 57))
  arr((154, 114), (230, 206))
  arr((316, 239), (381, 239))
  arr((517, 239), (645, 162))
  arr((517, 239), (666, 239))
  arr((517, 239), (645, 306))
  arr((803, 240), (851, 240))
})
