// 图 1.52：2009 年活跃的地震勘探（墨西哥湾）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1071
#let H = 651
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 墨西哥湾地图：海岸线、经纬网格与地震勘探位置圆圈
  box(P, 90, 45, 1040, 610, fill: rgb("#ffffff"), stroke: luma(40), sw: 0.8pt)
  // 陆地（北侧与东北侧灰带）
  poly(P, ((90, 45), (1040, 45), (1040, 300), (1020, 300), (1000, 280), (960, 300), (900, 270), (820, 260), (770, 300), (700, 270), (640, 280), (560, 250), (500, 250), (460, 270), (420, 290), (380, 280), (340, 250), (300, 240), (260, 260), (220, 300), (180, 330), (150, 380), (130, 430), (110, 480), (95, 520), (90, 540)), fill: rgb("#e2e2e2"), stroke: ink, sw: 1.4pt)
  // 经纬网
  for (k, v) in enumerate(("96°W", "94°W", "92°W", "90°W", "88°W")) {
    let xx = 90 + (k * 2 + 6) / 12 * 950
    ln(P, ((xx, 45), (xx, 610)), paint: luma(180), thick: 0.5pt, dash: "dashed")
    tx(P, xx, 630, v, size: 8pt)
  }
  for (k, v) in enumerate(("26°N", "27°N", "28°N", "29°N", "30°N", "31°N")) {
    let yy = 610 - (k + 1) / 7 * 565
    tx(P, 80, yy, v, size: 8pt, anchor: "east")
    ln(P, ((90, yy), (1040, yy)), paint: luma(180), thick: 0.5pt, dash: "dashed")
  }
  // 勘探位置（蓝色空心圆，成带分布）
  let clusters = ((220, 480, 18), (300, 450, 22), (430, 390, 30), (540, 370, 34), (650, 390, 32), (760, 400, 28), (860, 350, 24), (940, 320, 18), (520, 470, 26), (620, 460, 26), (720, 455, 22), (830, 440, 16), (240, 380, 10), (340, 520, 10), (400, 560, 8))
  for item in clusters {
    let (cx, cy, n) = item
    for k in range(0, n) {
      let ang = k * 2.39996
      let rad = 6 + 3.2 * calc.sqrt(k) * 6
      let xx = cx + calc.cos(ang) * rad * 0.75
      let yy = cy + calc.sin(ang) * rad * 0.75
      if xx > 95 and xx < 1035 and yy > 50 and yy < 605 {
        circ(P, xx, yy, 3.8, fill: white, stroke: rgb("#2c3f9a"), sw: 0.7pt)
      }
    }
  }
  tx(P, 560, 20, "墨西哥湾", size: 10pt)
})
