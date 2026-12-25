// =====================================================================
// 图 31.1 —— 工作资源、连贯工作体验与健康连续体（CeTZ 手工重绘）
// 原图 1500×526 px。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 526
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 7.5pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let box(x0, y0, x1, y1, body, sz: 8pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: stroke(thickness: 0.8pt))
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: sz, weight: "bold", body))
  }
  let arr(pts) = draw.line(..pts.map(((p)) => P(p.at(0), p.at(1))), stroke: stroke(thickness: 0.9pt), mark: (end: "stealth", fill: black, size: 3pt))
  draw.content(P(60, 130), text(size: 8pt, weight: "bold")[广义抵抗资源], anchor: "west")
  box(70, 220, 300, 350, [工作资源], sz: 9pt)
  box(410, 240, 700, 360, [相干\\ 工作经历])
  box(760, 240, 935, 360, [感觉\\ 连贯性])
  box(520, 60, 810, 140, [压力源])
  box(660, 160, 970, 225, [岗位需求])
  draw.rect(P(1370, 120), P(1435, 430), fill: white, stroke: stroke(thickness: 0.8pt))
  draw.content(P(1402, 275), rotate(90deg, reflow: false, text(size: 8pt, weight: "bold")[健康连续体]))
  arr(((70, 285), (405, 285)))
  arr(((300, 300), (405, 320)))
  arr(((410, 330), (300, 360)))
  arr(((700, 300), (755, 300)))
  arr(((935, 300), (1370, 260)))
  arr(((810, 100), (860, 160)))
  arr(((660, 100), (70, 190)))
  arr(((660, 190), (830, 240)))
  arr(((970, 195), (1370, 330)))
  arr(((935, 330), (1370, 380)))
  draw.line(P(1435, 200), P(1475, 200), P(1475, 60), P(300, 60), stroke: stroke(thickness: 0.7pt, dash: "dashed"))
  // 归纳括号
  draw.line(P(55, 85), P(55, 190), stroke: stroke(thickness: 0.8pt))
})
