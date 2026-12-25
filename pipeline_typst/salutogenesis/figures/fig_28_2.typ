// =====================================================================
// 图 28.2 —— 组织与个体能力、工作资源/需求及健康路径（CeTZ 手工重绘）
// 原图 1500×895 px。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 895
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 7.5pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let lbl(x, y, body, sz: 8pt, fill: black, bold: false) = draw.content(P(x, y), text(size: sz, fill: fill, weight: if bold {"bold"} else {"regular"}, body), anchor: "center")
  lbl(750, 35, [组织环境], sz: 8.5pt)
  draw.rect(P(60, 55), P(1170, 160), fill: rgb("#BDD7EE"), stroke: none, radius: 5pt)
  lbl(615, 95, [组织能力], sz: 11pt, bold: true)
  lbl(615, 132, [结构|战略|文化], sz: 9.5pt)
  draw.rect(P(60, 800), P(1170, 880), fill: rgb("#BDD7EE"), stroke: none, radius: 5pt)
  lbl(615, 828, [个人能力], sz: 11pt, bold: true)
  lbl(615, 856, [能力|动机|身份], sz: 9.5pt)
  lbl(615, 890, [个人环境], sz: 8.5pt)
  let box(x0, y0, x1, y1, body, fill, tc: white, sz: 8.5pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: none, radius: 5pt)
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: sz, fill: tc, weight: "bold", body))
  }
  draw.rect(P(20, 330), P(175, 560), fill: rgb("#BFBFBF"), stroke: none)
  lbl(98, 430, [干预措施], sz: 8.5pt); lbl(98, 462, [优化|更新], sz: 7pt)
  let green = rgb("#5B9BD5")
  box(280, 300, 500, 405, [工作资源], rgb("#70AD47"))
  box(280, 470, 500, 575, [岗位需求], rgb("#ED7D31"))
  box(660, 300, 880, 405, [积极\\ 健康], rgb("#70AD47"))
  box(660, 470, 880, 575, [阴性\\ 健康], rgb("#ED7D31"))
  lbl(380, 365, [连贯的工作], sz: 8pt, fill: white, bold: true)
  draw.rect(P(1120, 230), P(1185, 640), fill: rgb("#8EA9DB"), stroke: none)
  draw.content(P(1152, 435), rotate(90deg, reflow: false, text(size: 8pt, fill: white, weight: "bold")[性能]), anchor: "center")
  draw.rect(P(1210, 230), P(1275, 640), fill: rgb("#A9C4E8"), stroke: none)
  draw.content(P(1242, 435), rotate(90deg, reflow: false, text(size: 8pt, fill: white, weight: "bold")[可持续发展]), anchor: "center")
  let arr(pts) = draw.line(..pts.map(((p)) => P(p.at(0), p.at(1))), stroke: stroke(thickness: 1pt), mark: (end: "stealth", fill: black, size: 3.5pt))
  arr(((280, 350), (175, 350)))
  arr(((280, 520), (175, 520)))
  arr(((175, 300), (175, 230), (280, 230), (280, 320)))
  arr(((500, 350), (620, 350), (620, 330), (658, 330)))
  arr(((500, 520), (620, 520), (620, 500), (658, 500)))
  lbl(565, 105, [有益路径], sz: 7pt, fill: rgb("#3A7D2C"))
  lbl(565, 705, [致病途径], sz: 7pt, fill: rgb("#C55A11"))
  arr(((880, 380), (1170, 330)))
  arr(((880, 520), (1170, 470)))
})
