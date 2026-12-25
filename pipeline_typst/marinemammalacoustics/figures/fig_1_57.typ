// 图 1.57：SUS 装药的压力历史：初始冲击波与气泡脉冲
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 352
#let H = 369
#let u = 0.01648
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 压力-时间曲线（示意）
  ln(P, ((20, 315), (330, 315)), paint: luma(70), thick: 0.8pt)
  ln(P, ((20, 315), (20, 40)), paint: luma(70), thick: 0.8pt)
  // 初始冲击波：急速上升后指数衰减并过冲
  let pts = ((20, 40), (29, 315), (32, 285), (60, 305), (85, 300), (100, 315))
  for i in range(0, 5) {
    let x0 = 100 + i * 45
    let amp = 105 * calc.pow(0.62, i)
    pts = pts + ((x0, 315), (x0 + 4, 315 - amp), (x0 + 8, 315 - amp * 0.35), (x0 + 18, 315 + amp * 0.12), (x0 + 32, 315), (x0 + 45, 315))
  }
  ln(P, pts, paint: ink, thick: 1.6pt)
  // 标尺
  ln(P, ((52, 340), (52, 352)), thick: 1pt)
  ln(P, ((52, 348), (112, 348)), thick: 1pt)
  ln(P, ((112, 340), (112, 352)), thick: 1pt)
  tx(P, 82, 362, "22.8 ms", size: 9pt)
  tx(P, 190, 70, "(a)  194.5 m SUS", size: 11pt, weight: "bold")
})
