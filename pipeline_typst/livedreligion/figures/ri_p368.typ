// =====================================================================
// 图（第 16 章 图 9）—— 黎巴嫩中部 Niha 地区圣所近景分布图
// 原图：pipeline_typst/livedreligion/figures/ga_p342.jpg（600×610）
// 卫星影像：Jebel Sannine 山脊、Ain Houchbay、Hosn Niha、Temnine el-Fouqa、
// Niha、Temnine el-Tahta、Ferzol、Karak Nouh，比例尺 0–4 km，指北针。
// 矢量重绘：条带状山脊/谷地色块 + 各遗址三角标记 + 道路/田块线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 600
#set page(width: W * 1cm, height: 610 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#let P(x, y) = (x * u, -y * u)
#let tri(x, y) = draw.line(P(x, y), P(x - 5, y + 8), P(x + 5, y + 8), close: true, fill: white, stroke: 1.1pt + rgb("#111111"))

#context canvas({
  draw.rect(P(0, 0), P(600, 610), fill: rgb("#a9a08a"), stroke: none)
  // 斜向条带状地形（自左上到右下）
  let band(x0, y0, x1, y1, w, col) = {
    draw.line(P(x0 - w / 2, y0), P(x1 - w / 2, y1), P(x1 + w / 2, y1), P(x0 + w / 2, y0), close: true, fill: col, stroke: none)
  }
  band(200, 0, 480, 300, 90, rgb("#5d5f43"))   // Jebel Sannine 山脊
  band(60, 160, 310, 420, 70, rgb("#7b7a52"))
  band(360, 90, 600, 360, 80, rgb("#b8ae8e"))  // 谷地/平原
  band(180, 330, 560, 610, 120, rgb("#9b8b5e")) // 南部谷地
  band(430, 0, 600, 180, 60, rgb("#cdbf9f"))
  // 山脊灰白岩线
  for k in range(0, 22) {
    let x = 130 + calc.rem(k * 53, 400)
    let y = 60 + calc.rem(k * 41, 260)
    draw.line(P(x, y), P(x + 34, y + 28), stroke: 3pt + rgb("#c7c2ae"))
  }
  // 田块/道路细线（右半谷地）
  for k in range(0, 16) {
    let x = 330 + calc.rem(k * 31, 240)
    draw.line(P(x, 300 + calc.rem(k * 17, 120)), P(x + 60, 420 + calc.rem(k * 13, 90)), stroke: 0.8pt + rgb("#8f8468"))
  }
  // 左下斜向机场/平坦区（两条平行线）
  draw.line(P(230, 520), P(360, 590), stroke: 2.4pt + rgb("#e4e0d2"))
  draw.line(P(246, 516), P(376, 586), stroke: 1pt + rgb("#7d7a66"))
  draw.line(P(236, 536), P(348, 594), stroke: 1.6pt + rgb("#d8d4c6"))

  // 山名
  draw.content(P(82, 72), text(size: 11pt, fill: rgb("#f2efe4"), weight: "bold", rotate(42deg, reflow: true)[萨宁山]), anchor: "center")

  // 遗址点
  tri(466, 16)
  draw.content(P(458, 28), text(size: 10.5pt, weight: "bold", fill: rgb("#111111"))[艾因胡什贝], anchor: "east")
  tri(112, 204)
  draw.content(P(120, 212), text(size: 10.5pt, weight: "bold", fill: rgb("#111111"))[霍斯恩尼哈], anchor: "west")
  tri(248, 240)
  draw.content(P(256, 252), text(size: 10.5pt, weight: "bold", fill: rgb("#111111"))[上特姆宁], anchor: "west")
  tri(166, 294)
  draw.content(P(160, 304), text(size: 10.5pt, weight: "bold", fill: rgb("#111111"))[尼哈], anchor: "east")
  tri(306, 382)
  draw.content(P(314, 392), text(size: 10.5pt, weight: "bold", fill: rgb("#111111"))[下特姆宁], anchor: "west")
  tri(128, 444)
  draw.content(P(136, 452), text(size: 10.5pt, weight: "bold", fill: rgb("#111111"))[费尔佐尔], anchor: "west")
  tri(30, 520)
  draw.content(P(38, 528), text(size: 10.5pt, weight: "bold", fill: rgb("#111111"))[卡拉肯诺赫], anchor: "west")

  // 指北针
  draw.line(P(566, 504), P(566, 462), stroke: 1.8pt + rgb("#111111"))
  draw.line(P(566, 462), P(558, 480), P(574, 480), close: true, fill: rgb("#111111"), stroke: 1pt + rgb("#111111"))
  draw.content(P(566, 450), text(size: 10pt, weight: "bold")[N], anchor: "center")
  // 比例尺 0–4 km
  let sx = 424
  draw.line(P(sx, 526), P(sx + 140, 526), stroke: 3pt + rgb("#111111"))
  for (k, t) in ((0, "0"), (35, "1"), (70, "2"), (140, "4")) {
    draw.line(P(sx + k, 520), P(sx + k, 534), stroke: 1pt + rgb("#111111"))
    draw.content(P(sx + k, 512), text(size: 9pt, weight: "bold")[#t], anchor: "center")
  }
  draw.content(P(sx + 170, 524), text(size: 9pt, weight: "bold")[km], anchor: "west")
  // 底部署名
  draw.content(P(470, 580), text(size: 5.5pt, fill: rgb("#222222"))[数据来源：Esri、DigitalGlobe、GeoEye、Earthstar Geographics、CNES/Airbus], anchor: "center")
  draw.content(P(470, 590), text(size: 5.5pt, fill: rgb("#222222"))[DS、USDA、USGS、AeroGRID、IGN 及 GIS 用户社区], anchor: "center")
})
