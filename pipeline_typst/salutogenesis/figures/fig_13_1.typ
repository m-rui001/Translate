// =====================================================================
// 图 13.1 —— 健康体验与生活世界的健康生成过程（CeTZ 手工重绘）
// 原图 1500×821 px：奔跑的人、弹簧、健康决定因素与生活体验。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 821
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 7.5pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let blue = rgb("#2E5C9A")
  let orange = rgb("#F0A03A")
  draw.content(P(60, 25), text(size: 8pt, weight: "bold")[健康\\ 决定因素], anchor: "north-west")
  draw.content(P(750, 25), text(size: 8pt, weight: "bold")[背景、背景], anchor: "center")
  // 左侧 7 个圆
  for i in range(0, 7) {
    let y = 110 + i * 78
    draw.circle(P(60, y), radius: 11 * U, stroke: stroke(paint: orange, thickness: 1.4pt), fill: white)
  }
  // 橙色圆角方框（场景）
  draw.rect(P(410, 100), P(980, 640), fill: rgb("#FBF7F0"), stroke: stroke(paint: orange, thickness: 1.6pt), radius: 14pt)
  // 奔跑的人（简化）
  draw.circle(P(755, 250), radius: 38 * U, fill: rgb("#F2B46B"), stroke: none)
  draw.line(P(755, 290), P(720, 430), stroke: stroke(paint: rgb("#2F6FB0"), thickness: 16pt))
  draw.line(P(735, 330), P(660, 300), stroke: stroke(paint: rgb("#2F6FB0"), thickness: 7pt))
  draw.line(P(750, 330), P(850, 310), stroke: stroke(paint: rgb("#2F6FB0"), thickness: 7pt))
  draw.line(P(725, 430), P(690, 560), stroke: stroke(paint: orange, thickness: 10pt))
  draw.line(P(725, 430), P(760, 540), stroke: stroke(paint: orange, thickness: 10pt))
  draw.rect(P(690, 280), P(750, 360), fill: rgb("#2F6FB0"), stroke: none, radius: 4pt)
  draw.content(P(720, 320), text(size: 7.5pt, fill: white, weight: "bold")[HB], anchor: "center")
  // 弹簧（红色连续弧线）
  let spring = ()
  for k in range(0, 26) {
    let x = 300 + k * 30
    spring.push((x, 480 + (if calc.even(k) { 45 } else { -45 })))
  }
  draw.line(..spring.map(((p)) => P(p.at(0), p.at(1))), stroke: stroke(paint: rgb("#D95F5B"), thickness: 1.4pt))
  draw.content(P(520, 575), text(size: 7.5pt, fill: rgb("#D95F5B"))[一生的过程], anchor: "center")
  // 右侧结果
  draw.content(P(1090, 430), block(width: 300 * U * 1cm, align(center, text(size: 9pt, weight: "bold")[积极且富有成效\\ 生活（美好生活，\\ 生活质量）])), anchor: "center")
  // 虚线连接
  for i in range(0, 7) {
    draw.line(P(72, 110 + i * 78), P(410, 260 + i * 20), stroke: stroke(paint: rgb("#AAA"), thickness: 0.6pt, dash: "dashed"))
  }
  for x in (460, 530, 600) {
    draw.line(P(x, 640), P(x, 745), stroke: stroke(paint: rgb("#AAA"), thickness: 0.7pt))
    draw.circle(P(x, 760), radius: 11 * U, stroke: stroke(paint: orange, thickness: 1.4pt), fill: white)
  }
  draw.content(P(750, 765), text(size: 9pt, weight: "bold")[生活经历], anchor: "center")
  draw.content(P(1170, 790), text(size: 5.5pt)[© Bengt Lindstrom、Monica Eriksson、Peter Wikstrom], anchor: "east")
})
