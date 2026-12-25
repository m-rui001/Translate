// 图 7.3：海牛发声时鼻孔背侧区域连续变化的示意
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 505
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 三个并排头部侧面示意：Central Nasal Area / Swelling / Depression
  let heads = ("Central Nasal Area", "Central Nasal Swelling", "Central Nasal Depression")
  for (k, lab) in heads.enumerate() {
    let x0 = 60 + k * 370
    let x1 = x0 + 280
    // 头部轮廓
    curve(P, ((x0 + 20, 330), (x0 + 50, 220), (x0 + 120, 120), (x0 + 190, 70), (x0 + 245, 75), (x0 + 270, 130), (x0 + 265, 230), (x0 + 230, 320), (x0 + 180, 395), (x0 + 100, 430), (x0 + 50, 430), (x0 + 25, 390)), n: 12, paint: ink, thick: 1pt)
    // 口鼻部
    curve(P, ((x0 + 25, 390), (x0 + 70, 360), (x0 + 120, 370), (x0 + 140, 420), (x0 + 110, 455), (x0 + 55, 445)), n: 10, paint: ink, thick: 0.9pt)
    // 圆框指示背侧区域
    circ(P, x0 + 190, 185, 82, fill: none, stroke: luma(120), sw: 0.8pt)
    circ(P, x0 + 70, 470, 22, fill: none, stroke: luma(150), sw: 0.6pt)
    // 鼻孔
    ell(P, x0 + 60, 360, 8, 5, fill: ink, stroke: none)
    if k == 0 {
      ell(P, x0 + 185, 185, 55, 42, fill: rgb("#e8e8e8").transparentize(45%), stroke: luma(100), sw: 0.7pt)
    } else if k == 1 {
      ell(P, x0 + 185, 185, 62, 54, fill: rgb("#d0d0d0").transparentize(45%), stroke: luma(80), sw: 0.9pt)
    } else {
      ell(P, x0 + 185, 185, 58, 30, fill: rgb("#c0c0c0").transparentize(45%), stroke: luma(80), sw: 0.9pt)
      curve(P, ((x0 + 130, 190), (x0 + 185, 160), (x0 + 240, 190)), n: 8, paint: ink, thick: 0.9pt)
    }
    tx(P, x0 + 130, 30, lab, size: 9pt)
  }
})
