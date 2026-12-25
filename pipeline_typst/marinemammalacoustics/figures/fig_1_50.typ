// 图 1.50：圣巴巴拉海峡水深地形与海底类型
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 611
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 两个上下排列的地图面板：上为水深，下为海底类型
  // 上面板：水深色带
  box(P, 120, 35, 870, 250, fill: rgb("#9fd3d8"), stroke: luma(40), sw: 0.7pt)
  for i in range(0, 6) {
    let y = 60 + i * 30
    curve(P, ((130, y + i * 4), (300, y - 10), (500, y + 15), (700, y - 5), (860, y + 10)), n: 8, paint: rgb("#2f7fb5").lighten(40%), thick: 10pt)
    curve(P, ((130, y + 12), (300, y + 4), (500, y + 28), (700, y + 8), (860, y + 22)), n: 8, paint: rgb("#1b4f8a").lighten(40%), thick: 6pt)
  }
  tx(P, 150, 28, "圣巴巴拉海峡水深 (m)", size: 8pt, anchor: "west")
  for (k, v) in enumerate(("-4000", "-3000", "-2000", "-1000", "0")) {
    let xx = 120 + k / 4 * 750
    tx(P, xx, 268, v, size: 7pt)
  }
  // 下面板：海底类型
  box(P, 120, 330, 870, 560, fill: rgb("#f5e7a8"), stroke: luma(40), sw: 0.7pt)
  poly(P, ((140, 350), (330, 330), (360, 410), (160, 430)), fill: rgb("#e6b85c"), stroke: none)
  poly(P, ((420, 340), (650, 335), (690, 420), (450, 440)), fill: rgb("#c98d4b"), stroke: none)
  poly(P, ((720, 360), (850, 350), (850, 470), (740, 460)), fill: rgb("#d9c27a"), stroke: none)
  poly(P, ((200, 480), (450, 460), (520, 550), (240, 555)), fill: rgb("#b5763f"), stroke: none)
  poly(P, ((580, 480), (820, 470), (830, 550), (600, 555)), fill: rgb("#e8cf86"), stroke: none)
  tx(P, 150, 320, "底质类型", size: 8pt, anchor: "west")
  // 图例
  let legs = (("泥", rgb("#b5763f")), ("砂", rgb("#e8cf86")), ("砾石", rgb("#d9c27a")), ("岩石", rgb("#c98d4b")), ("黏土", rgb("#e6b85c")))
  for (i, (lab, col)) in legs.enumerate() {
    let xx = 150 + i * 140
    box(P, xx, 575, xx + 18, 591, fill: col, stroke: luma(60), sw: 0.5pt)
    tx(P, xx + 24, 583, lab, size: 7.5pt, anchor: "west")
  }
  // 坐标轴标签
  for (k, v) in enumerate(("−120.5°", "−120°", "−119.5°", "−119°", "−118.5°")) {
    let xx = 120 + k / 4 * 750
    tx(P, xx, 598, v, size: 7pt)
  }
  tx(P, 495, 610, "经度", size: 8pt)
  tx(P, 55, 300, "纬度", size: 8pt, rot: -90deg)
})
