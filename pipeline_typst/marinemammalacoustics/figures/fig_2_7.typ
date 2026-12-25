// 图 2.7：不同的记录仪部署构型
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 410
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 四个示意面板：(a) 直线上系泊 (b) 船体/拍浪 (c) 远离主锚 (d) 自由漂移
  for (i, tag) in enumerate(("(a)", "(b)", "(c)", "(d)")) {
    let x0 = 35 + i * 200
    let x1 = x0 + 180
    box(P, x0, 45, x1, 355, fill: white, stroke: luma(90), sw: 0.6pt)
    // 水面波浪
    let w = ()
    for k in range(0, 20) {
      w = w + ((x0 + 5 + k * 9, 120 + 5 * calc.sin(k * 0.9 + i)),)
    }
    ln(P, w, paint: rgb("#2a6a9a"), thick: 1pt)
    tx(P, x0 + 5, 30, tag, size: 9pt, anchor: "west")
    if i == 0 {
      // 浮标 + 直线系泊 + 记录仪
      circ(P, x0 + 40, 105, 9, fill: gold, stroke: ink, sw: 0.6pt)
      ln(P, ((x0 + 40, 110), (x0 + 40, 320)), paint: ink, thick: 0.9pt)
      box(P, x0 + 32, 205, x0 + 48, 255, fill: luma(150), stroke: ink, sw: 0.6pt)
      tx(P, x0 + 95, 90, "浮标", size: 6.5pt, anchor: "west")
      tx(P, x0 + 95, 230, "记录仪", size: 6.5pt, anchor: "west")
      tx(P, x0 + 95, 300, "锚", size: 6.5pt, anchor: "west")
      tx(P, x0 + 90, 335, "弦振动", size: 6pt, fill: red)
    } else if i == 1 {
      // 船体
      poly(P, ((x0 + 30, 100), (x0 + 140, 100), (x0 + 125, 130), (x0 + 45, 130)), fill: luma(200), stroke: ink, sw: 0.7pt)
      ln(P, ((x0 + 60, 105), (x0 + 60, 300)), paint: ink, thick: 0.9pt)
      box(P, x0 + 52, 190, x0 + 68, 240, fill: luma(150), stroke: ink, sw: 0.6pt)
      tx(P, x0 + 10, 330, "船体噪声", size: 6.5pt, fill: red)
      tx(P, x0 + 95, 200, "记录仪", size: 6.5pt, anchor: "west")
    } else if i == 2 {
      // 主锚在远处
      circ(P, x0 + 25, 105, 8, fill: gold, stroke: ink, sw: 0.6pt)
      ln(P, ((x0 + 25, 110), (x0 + 25, 330)), paint: ink, thick: 0.9pt)
      ln(P, ((x0 + 25, 320), (x0 + 150, 250)), paint: ink, thick: 0.8pt)
      box(P, x0 + 140, 175, x0 + 156, 225, fill: luma(150), stroke: ink, sw: 0.6pt)
      tx(P, x0 + 165, 200, "记录仪", size: 6.5pt, anchor: "west")
      tx(P, x0 + 15, 340, "主锚", size: 6.5pt)
    } else {
      // 自由漂移
      ln(P, ((x0 + 20, 300), (x0 + 150, 260)), paint: ink, thick: 0.9pt)
      box(P, x0 + 70, 245, x0 + 88, 295, fill: luma(150), stroke: ink, sw: 0.6pt)
      arr(P, x0 + 110, 170, x0 + 155, 170, paint: blu, thick: 0.8pt)
      tx(P, x0 + 80, 330, "自由漂移", size: 6.5pt)
    }
  }
})
