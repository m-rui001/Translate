// 图 1.7：典型深水声速剖面
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 886
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 坐标轴：横轴声速 1490–1560 m/s，纵轴深度 0–5000 m（向下增大）
  ln(P, ((103, 44), (1105, 44)), thick: 0.8pt)
  ln(P, ((103, 44), (103, 805)), thick: 0.8pt)
  ln(P, ((103, 805), (1105, 805)), thick: 0.8pt)
  for c in rstep(1490, 1561, 10) {
    let x = 103 + (c - 1490) / 70 * 1002
    ln(P, ((x, 805), (x, 814)), thick: 0.8pt)
    tx(P, x, 832, str(c), size: 8pt)
  }
  for d in rstep(0, 5001, 500) {
    let y = 44 + d / 5000 * 761
    ln(P, ((103, y), (94, y)), thick: 0.8pt)
    tx(P, 86, y, str(d), size: 8pt, anchor: "east")
  }
  tx(P, 604, 873, "声速 (m/s)", size: 9pt)
  tx(P, 35, 424, "深度 (m)", size: 9pt, rot: -90deg)
  // 典型深海 Munk 型声速曲线（蓝线，控制点按原图量取）
  let sp = ((921, 20), (860, 28), (793, 36), (735, 44), (699, 48), (647, 56), (594, 64), (531, 76), (428, 100), (365, 124), (299, 150), (250, 200), (245, 224), (247, 255), (267, 284), (292, 314), (320, 344), (355, 374), (391, 404), (430, 434), (472, 464), (514, 494), (558, 524), (602, 554), (647, 584), (692, 614), (738, 644), (782, 674), (828, 704), (876, 734), (920, 764), (955, 785), (985, 806))
  curve(P, sp, n: 6, paint: rgb("#2448b0"), thick: 1.7pt)
  // 深度采样圆圈（白底蓝边）
  for k in (0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30) {
    let pt = sp.at(k)
    circ(P, pt.at(0), pt.at(1), 5.5, fill: white, stroke: rgb("#2448b0"), sw: 0.9pt)
  }
  // 源深度、共轭深度与临界深度辅助线
  ln(P, ((936, 19), (936, 776)), thick: 0.8pt)
  ln(P, ((103, 642), (736, 642)), thick: 0.8pt)
  ln(P, ((736, 643), (736, 44)), thick: 0.8pt)
  ln(P, ((103, 774), (938, 774)), thick: 0.8pt)
  circ(P, 936, 19, 6, fill: white, stroke: rgb("#2448b0"), sw: 1pt)
  tx(P, 135, 23, "声源深度", size: 9pt, anchor: "west")
  tx(P, 145, 622, "共轭深度：c(z)=c(zₛ)", size: 8.5pt, anchor: "west")
  tx(P, 145, 752, "临界深度：声速等于 c(0)", size: 8.5pt, anchor: "west")
})
