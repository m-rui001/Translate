// 图 1.28：从上方俯视的楔形问题三维声线轨迹
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1132
#let H = 618
#let u = 0.01078
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 俯视楔形区域与多组声线轨迹（坐标轴示意）
  box(P, 80, 70, 1050, 520, fill: rgb("#f3f6f8"), stroke: luma(120), sw: 0.7pt)
  // 楔形等深线（斜向平行线）
  for i in range(0, 9) {
    let x = 180 + i * 90
    ln(P, ((x, 100), (x + 150, 500)), paint: luma(170), thick: 0.7pt, dash: "dashed")
  }
  // 多条声线在楔形中折返
  let rays = (
    ((140, 180), (330, 330), (520, 200), (720, 380), (930, 250)),
    ((160, 230), (360, 400), (580, 270), (800, 430), (1000, 300)),
    ((130, 300), (300, 140), (500, 310), (650, 160), (850, 340), (990, 200)),
    ((200, 460), (380, 260), (600, 420), (760, 290), (940, 450)),
  )
  for r in rays {
    curve(P, r, n: 12, paint: rgb("#2448b0"), thick: 1pt)
  }
  // 声源标记
  circ(P, 140, 180, 8, fill: red, stroke: none)
  tx(P, 140, 150, "声源", size: 8pt)
  // 坐标标注
  tx(P, 565, 560, "距离 x (km)", size: 9pt)
  tx(P, 50, 295, "横向距离 y (km)", size: 9pt, rot: -90deg)
  tx(P, 1060, 90, "楔形深度", size: 8pt, anchor: "east", fill: gry)
})
