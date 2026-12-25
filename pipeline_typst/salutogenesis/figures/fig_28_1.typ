// =====================================================================
// 图 28.1 —— 健康决定因素的分析框架（CeTZ 手工重绘）
// 原图 1500×1132 px。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 1132
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 7pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let blue = rgb("#2E6DA4")
  let lblue = rgb("#DCEAF5")
  let lbl(x, y, body, sz: 7.5pt, fill: black, bold: true) = draw.content(P(x, y), text(size: sz, fill: fill, weight: if bold {"bold"} else {"regular"}, body), anchor: "center")
  draw.rect(P(20, 20), P(1180, 1105), fill: lblue, stroke: stroke(paint: rgb("#9CC3E0"), thickness: 0.8pt), radius: 12pt)
  // 左侧柱与右侧柱
  draw.rect(P(10, 330), P(70, 850), fill: rgb("#3D6E9E"), stroke: none)
  draw.content(P(40, 590), rotate(90deg, reflow: false, text(size: 8.5pt, fill: white, weight: "bold")[健康促进]), anchor: "center")
  draw.rect(P(85, 985), P(1120, 1080), fill: rgb("#B9D6EA"), stroke: none)
  lbl(340, 1032, [健康生成], sz: 9pt, fill: blue)
  lbl(900, 1032, [病理发生], sz: 9pt, fill: blue)
  lbl(630, 1040, [健康发展的\ 分析视角], sz: 7pt, fill: black)
  lbl(260, 40, [资源], sz: 8pt, fill: rgb("#3F7EA6"))
  lbl(960, 40, [风险因素], sz: 8pt, fill: rgb("#3F7EA6"))
  draw.rect(P(1210, 100), P(1270, 720), fill: rgb("#7FB0D4"), stroke: none)
  draw.content(P(1240, 250), rotate(90deg, reflow: false, text(size: 7.5pt, fill: white, weight: "bold")[健康保护]), anchor: "center")
  draw.content(P(1240, 470), rotate(90deg, reflow: false, text(size: 7.5pt, fill: white, weight: "bold")[预防]), anchor: "center")
  draw.content(P(1240, 660), rotate(90deg, reflow: false, text(size: 7.5pt, fill: white, weight: "bold")[医疗保健]), anchor: "center")
  // 外椭圆：环境决定因素
  draw.circle(P(625, 555), radius: (510 * U, 380 * U), fill: rgb("#F4FAFE"), stroke: stroke(paint: rgb("#6FA3CC"), thickness: 1pt))
  lbl(625, 195, [社会生态环境], sz: 8pt, fill: rgb("#555"), bold: false)
  lbl(625, 275, [环境\ 健康决定因素], sz: 8.5pt, fill: blue)
  // 内椭圆：个体决定因素
  draw.circle(P(625, 610), radius: (310 * U, 225 * U), fill: white, stroke: stroke(paint: rgb("#6FA3CC"), thickness: 1pt))
  lbl(625, 445, [个人], sz: 8pt, fill: rgb("#555"), bold: false)
  lbl(625, 545, [个人\ 健康决定因素], sz: 8.5pt, fill: blue)
  lbl(415, 620, [心理的], sz: 8pt); lbl(835, 620, [社会的], sz: 8pt); lbl(625, 785, [身体的], sz: 8pt)
  lbl(625, 690, [健康状况], sz: 8.5pt, fill: blue)
  // 双向箭头
  let darr(a, b) = draw.line(a, b, stroke: stroke(paint: blue, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: blue, size: 3pt))
  darr(P(625, 322), P(625, 430)); darr(P(520, 740), P(430, 640)); darr(P(730, 740), P(820, 640))
  draw.line(P(625, 790), P(625, 870), stroke: stroke(paint: blue, thickness: 0.9pt), mark: (end: "stealth", fill: blue, size: 3pt))
  lbl(260, 920, [积极健康], sz: 7.5pt, fill: blue)
  lbl(990, 920, [不良健康], sz: 7.5pt, fill: blue)
})
