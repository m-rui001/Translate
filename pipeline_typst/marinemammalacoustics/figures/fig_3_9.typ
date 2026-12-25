// 图 3.9：按 IUCN 海洋区域统计的须鲸发声论文数量
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 817
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 世界地图与 IUCN 海洋区域填色
  box(P, 80, 40, 1080, 700, fill: rgb("#dceaf3"), stroke: luma(40), sw: 0.8pt)
  // 简化大陆轮廓（白色）
  poly(P, ((80, 40), (250, 40), (280, 110), (240, 180), (210, 240), (240, 300), (280, 340), (250, 420), (220, 470), (180, 520), (150, 600), (110, 680), (80, 690)), fill: white, stroke: luma(80), sw: 0.8pt)
  poly(P, ((300, 90), (420, 70), (470, 120), (440, 200), (390, 260), (350, 300), (420, 330), (460, 400), (500, 460), (460, 520), (410, 520), (390, 450), (340, 390), (320, 310), (280, 250), (300, 150)), fill: white, stroke: luma(80), sw: 0.8pt)
  poly(P, ((560, 80), (800, 60), (900, 120), (860, 190), (760, 210), (700, 180), (640, 220), (580, 190), (540, 140)), fill: white, stroke: luma(80), sw: 0.8pt)
  poly(P, ((620, 380), (760, 360), (840, 420), (800, 500), (700, 510), (630, 470)), fill: white, stroke: luma(80), sw: 0.8pt)
  poly(P, ((780, 180), (1020, 140), (1060, 240), (900, 300), (820, 250)), fill: white, stroke: luma(80), sw: 0.8pt)
  poly(P, ((860, 400), (960, 380), (980, 520), (930, 620), (870, 620), (840, 520)), fill: white, stroke: luma(80), sw: 0.8pt)
  poly(P, ((100, 700), (500, 680), (900, 690), (1080, 700), (1080, 700), (80, 700)), fill: white, stroke: luma(80), sw: 0.8pt)
  // 区域分界与配色（部分高值区深蓝）
  poly(P, ((600, 90), (760, 80), (790, 250), (640, 260)), fill: rgb("#6f8fb8").transparentize(30%), stroke: ink, sw: 0.8pt)
  poly(P, ((770, 225), (900, 195), (1010, 240), (960, 330), (820, 320)), fill: rgb("#8aa8c8").transparentize(30%), stroke: ink, sw: 0.8pt)
  poly(P, ((300, 330), (560, 320), (560, 470), (350, 480)), fill: rgb("#9fc0dc").transparentize(30%), stroke: ink, sw: 0.8pt)
  poly(P, ((560, 470), (850, 460), (820, 650), (560, 670)), fill: rgb("#c5d9e8").transparentize(30%), stroke: ink, sw: 0.8pt)
  // 网格
  for (k, v) in enumerate(("0°", "60°E", "120°E", "180°", "120°W", "60°W")) {
    let xx = 80 + (k + 1) / 7 * 1000
    ln(P, ((xx, 40), (xx, 700)), paint: luma(140), thick: 0.4pt)
    tx(P, xx, 30, v, size: 7pt)
  }
  for (k, v) in enumerate(("60°N", "40°N", "20°N", "0°", "20°S", "40°S", "60°S")) {
    let yy = 40 + (k + 1) / 8 * 660
    ln(P, ((80, yy), (1080, yy)), paint: luma(140), thick: 0.4pt)
    tx(P, 70, yy, v, size: 7pt, anchor: "east")
  }
  // 区域标签
  let labs = (("东北大西洋", 130, 250), ("地中海与黑海", 230, 300), ("西非", 150, 470), ("南大西洋", 150, 540), ("阿拉伯海", 340, 330), ("中印度洋", 420, 250), ("东非", 360, 470), ("东亚海域", 560, 340), ("西北太平洋", 720, 230), ("东北太平洋", 860, 220), ("南北太平洋", 820, 470), ("澳大利亚与新西兰", 560, 560), ("东南太平洋", 950, 470), ("大加勒比", 1010, 300), ("北极", 700, 110), ("南极", 600, 660), ("波罗的海", 290, 210), ("西北大西洋", 1040, 270))
  for (lab, xx, yy) in labs { tx(P, xx, yy, lab, size: 7pt, weight: "bold") }
  // 色标
  let cgrad = (rgb("#f7f9fb"), rgb("#d7e6f0"), rgb("#a9c9df"), rgb("#7fa8c8"), rgb("#5f86ad"))
  for (k, col) in cgrad.enumerate() { box(P, 320 + k * 78, 730, 398 + k * 78, 752, fill: col, stroke: none) }
  for (k, v) in enumerate(("0", "5", "10", "15", "20", "25", "30", "35", "40")) {
    let xx = 320 + k / 8 * 390
    tx(P, xx, 768, v, size: 6.5pt)
  }
  tx(P, 515, 790, "文献数量", size: 8pt)
})
