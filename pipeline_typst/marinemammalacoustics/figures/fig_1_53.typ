// 图 1.53：墨西哥湾石油钻井平台位置（示意分布）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1131
#let H = 663
#let u = 0.01079
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 墨西哥湾地图与平台分布圆圈
  box(P, 95, 30, 1100, 630, fill: white, stroke: luma(40), sw: 0.8pt)
  // 陆地轮廓
  poly(P, ((95, 30), (1100, 30), (1100, 330), (1080, 330), (1050, 300), (1020, 320), (980, 290), (930, 280), (880, 300), (840, 270), (790, 285), (740, 255), (690, 260), (620, 240), (580, 245), (540, 270), (500, 250), (460, 270), (430, 300), (395, 300), (360, 270), (330, 255), (290, 265), (250, 285), (220, 300), (190, 330), (160, 360), (140, 400), (120, 450), (105, 500), (98, 540)), fill: rgb("#e4e4e4"), stroke: ink, sw: 1.5pt)
  for (k, v) in enumerate(("96°W", "94°W", "92°W", "90°W", "88°W")) {
    let xx = 95 + (k * 2 + 6) / 12 * 1005
    ln(P, ((xx, 30), (xx, 630)), paint: luma(180), thick: 0.5pt, dash: "dashed")
    tx(P, xx, 650, v, size: 8pt)
  }
  for (k, v) in enumerate(("26°N", "27°N", "28°N", "29°N", "30°N", "31°N")) {
    let yy = 630 - (k + 1) / 7 * 590
    ln(P, ((95, yy), (1100, yy)), paint: luma(180), thick: 0.5pt, dash: "dashed")
    tx(P, 85, yy, v, size: 8pt, anchor: "east")
  }
  // 平台圆圈（蓝色空心，密集带）
  let clusters = ((240, 500, 14), (330, 470, 20), (430, 420, 34), (520, 400, 40), (610, 390, 46), (700, 400, 42), (790, 420, 40), (880, 440, 34), (960, 460, 28), (1030, 420, 26), (560, 480, 26), (650, 470, 28), (760, 500, 20), (860, 500, 16), (940, 380, 14), (410, 520, 14))
  for item in clusters {
    let (cx, cy, n) = item
    for k in range(0, n) {
      let ang = k * 2.39996
      let rad = 5 + 3.0 * calc.sqrt(k) * 6
      let xx = cx + calc.cos(ang) * rad * 0.8
      let yy = cy + calc.sin(ang) * rad * 0.62
      if xx > 100 and xx < 1095 and yy > 35 and yy < 625 {
        circ(P, xx, yy, 4.2, fill: white, stroke: rgb("#2c3f9a"), sw: 0.7pt)
      }
    }
  }
  tx(P, 600, 16, "墨西哥湾", size: 10pt)
})
