// =====================================================================
// 图 31.2 —— 健康生成路径与病理生成路径（CeTZ 手工重绘）
// 原图 1500×815 px。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 815
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 7.5pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let box(x0, y0, x1, y1, body, sz: 8.5pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: stroke(thickness: 0.8pt))
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: sz, weight: "bold", body))
  }
  let arr(pts, both: false) = draw.line(..pts.map(((p)) => P(p.at(0), p.at(1))), stroke: stroke(thickness: 1pt), mark: if both { (start: "stealth", end: "stealth", fill: black, size: 3.5pt) } else { (end: "stealth", fill: black, size: 3.5pt) })
  box(30, 70, 285, 220, [职位\\ 资源])
  box(30, 570, 285, 720, [职位\\ 要求])
  box(880, 80, 1210, 230, [积极\\ 健康])
  box(880, 560, 1210, 710, [阴性\\ 健康])
  box(330, 330, 565, 480, [相干\\ 工作\\ 经历])
  box(620, 310, 820, 480, [感觉\\ 的\\ 连贯性])
  draw.content(P(650, 35), text(size: 7.5pt)[有益之道\ \(成长、发展\)])
  draw.content(P(650, 760), text(size: 7.5pt)[致病途径\ \(丢失、恶化\)])
  arr(((285, 120), (650, 120), (650, 80), (878, 120)))
  arr(((285, 640), (1280, 640), (1280, 600), (1212, 630)))
  arr(((285, 180), (300, 180), (300, 380), (328, 380)))
  arr(((285, 650), (300, 650), (300, 450), (328, 450)))
  arr(((565, 380), (618, 380)))
  arr(((700, 310), (700, 232)))
  arr(((700, 480), (700, 555)))
  arr(((820, 340), (980, 210)))
  arr(((820, 440), (980, 590)))
  arr(((700, 232), (700, 200), (870, 180)))
  arr(((700, 555), (700, 585), (870, 620)))
})
