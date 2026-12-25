// 图 1.62：太平洋导弹靶场水深等深线与水听器位置
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 984
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 等深线图 + 水听器 0–5
  let x0 = 95
  let x1 = 770
  let y0 = 50
  let y1 = 760
  box(P, x0, y0, x1, y1, fill: rgb("#f4f8fb"), stroke: luma(40), sw: 0.8pt)
  // 地形等深线（一组斜向弯曲闭合线）
  let depths = ((-1200, 430), (-1000, 400), (-800, 370), (-600, 340), (-400, 300), (-200, 250), (-100, 210))
  for (i, (d, cx)) in depths.enumerate() {
    let cy = 380 + i * 14
    curve(P, ((cx - 170, cy + 40), (cx - 80, cy - 50), (cx + 20, cy - 65), (cx + 120, cy - 15), (cx + 170, cy + 60)), n: 10, paint: luma(120), thick: 0.7pt)
    tx(P, cx + 130, cy - 30, "< " + str(d), size: 7pt, fill: rgb("#2a6a9a"))
  }
  // 右侧岸线
  poly(P, ((720, 50), (770, 50), (770, 760), (700, 760), (730, 600), (700, 420), (740, 250)), fill: rgb("#e5dcc5"), stroke: ink, sw: 1pt)
  // 水听器位置
  let hyd = ((0, 520, 190), (1, 470, 250), (2, 430, 320), (3, 500, 360), (4, 360, 280), (5, 350, 400))
  for (k, xx, yy) in hyd {
    circ(P, xx, yy, 7, fill: white, stroke: red, sw: 1pt)
    tx(P, xx + 12, yy - 10, str(k), size: 9pt, fill: red, anchor: "west")
  }
  tx(P, 150, 300, "PMRF 阵列", size: 9pt)
  // UTM 坐标轴
  for (k, v) in enumerate(("580", "582", "584", "586", "588", "590")) {
    let xx = x0 + k / 5 * (x1 - x0)
    tx(P, xx, y1 + 24, v, size: 8pt)
    ln(P, ((xx, y1), (xx, y1 + 6)), thick: 0.6pt)
  }
  for (k, v) in enumerate(("2450", "2452", "2454", "2456", "2458", "2460")) {
    let yy = y1 - k / 5 * (y1 - y0)
    tx(P, x0 - 12, yy, v, size: 8pt, anchor: "east")
    ln(P, ((x0, yy), (x0 - 6, yy)), thick: 0.6pt)
  }
  tx(P, 430, y1 + 54, "UTM 东向坐标 (km)", size: 9pt)
  tx(P, 40, 405, "UTM 北向坐标 (km)", size: 9pt, rot: -90deg)
})
