// 图 1.15：北极情景的声速剖面
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 417
#let H = 753
#let u = 0.01391
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 坐标轴：横轴声速 1440–1500 m/s，纵轴深度 0–4000 m
  ln(P, ((72, 18), (72, 706)), thick: 0.8pt)
  ln(P, ((72, 706), (402, 706)), thick: 0.8pt)
  for c in (1440, 1460, 1480, 1500) {
    let x = 72 + (c - 1440) / 60 * 330
    ln(P, ((x, 706), (x, 715)), thick: 0.8pt)
    tx(P, x, 735, str(c), size: 9pt)
  }
  for d in rstep(0, 4001, 500) {
    let y = 18 + d / 4000 * 688
    if y <= 706 {
      ln(P, ((72, y), (63, y)), thick: 0.8pt)
      tx(P, 56, y, str(d), size: 9pt, anchor: "east")
    }
  }
  tx(P, 250, 785, "声速 (m/s)", size: 9pt)
  tx(P, 30, 362, "深度 (m)", size: 9pt, rot: -90deg)
  // 北极半声道型声速剖面
  let sp = ((75, 18), (105, 56), (160, 79), (170, 100), (180, 130), (200, 200), (222, 287), (255, 366), (290, 445), (325, 525), (360, 605), (390, 680), (400, 706))
  curve(P, sp, n: 8, paint: rgb("#2448b0"), thick: 2pt)
  for d in (0, 250, 350, 1000, 2000, 2500, 3750) {
    let y = 18 + d / 4000 * 688
    let x = 72 + (if d == 0 { 1438 } else if d == 250 { 1457 } else if d == 350 { 1459 } else if d == 1000 { 1464 } else if d == 2000 { 1477 } else if d == 2500 { 1482 } else { 1498 } - 1440) / 60 * 330
    circ(P, x, y, 7, fill: white, stroke: ink, sw: 0.8pt)
  }
})
