// 图：将土壤 pH 提高到 6.5 所需磨碎石灰岩量与土壤质地的关系
// 原图：figures/p263_1.jpg（993×527 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15
#let PW = 993
#let PH = 527
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "en")
#let X0 = 68
#let X1 = 955
#let Y0 = 455
#let Y8 = 20
#let xof(v) = X0 + v / 25 * (X1 - X0)
#let yof(v) = Y0 - v / 8 * (Y0 - Y8)
#let series = (
  (4.5, rgb(40, 45, 170), "砂土，CEC ≈ 5 cmol_c/kg 土", -72deg, 205),
  (6.9, rgb(70, 170, 230), "砂壤土，CEC ≈ 10 cmol_c/kg 土", -62deg, 300),
  (9.5, rgb(150, 210, 80), "壤土，CEC ≈ 15 cmol_c/kg 土", -50deg, 398),
  (14.5, rgb(60, 180, 160), "粉砂壤土，CEC ≈ 20 cmol_c/kg 土", -38deg, 535),
  (20.2, rgb(230, 140, 70), "黏壤土，CEC ≈ 25 cmol_c/kg 土", -27deg, 640),
)
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // 网格
  for k in range(0, 26) {
    let x = xof(k)
    draw.line(P(x, Y8), P(x, Y0), stroke: (if calc.rem(k, 5) == 0 { 0.7pt } else { 0.35pt }) + rgb(215, 215, 215))
  }
  for k in range(0, 9) {
    let y = yof(k)
    draw.line(P(X0, y), P(X1, y), stroke: 0.7pt + rgb(215, 215, 215))
    draw.content(P(X0 - 10, y), text(size: 8.5pt, fill: rgb(40, 40, 40))[#k], anchor: "east")
  }
  // 各质地的虚线
  for (xe, col, lab, rot, lx) in series {
    let y7 = yof(7)
    let y0 = yof(0)
    draw.line(P(xof(0), y7), P(xof(xe), y0), stroke: (paint: col, thickness: 1.3pt, dash: (1.6pt, 1.4pt)))
    draw.circle(P(xof(0), y7), radius: 4 * u, fill: col, stroke: none)
    draw.circle(P(xof(xe), y0), radius: 4 * u, fill: col, stroke: none)
    // 沿线旋转的标签
    let xm = xof(xe * 0.64)
    let ym = y7 + (y0 - y7) * 0.64 - 26
    draw.content(P(xm, ym), rotate(rot, reflow: true, text(size: 9pt, fill: col)[#lab]), anchor: "center")
  }
  // 轴刻度文字
  for k in range(0, 6) {
    let x = xof(k * 5)
    draw.content(P(x, Y0 + 24), text(size: 8.5pt, fill: rgb(40, 40, 40))[#(k * 5)], anchor: "center")
  }
  draw.line(P(X0, Y0), P(X1, Y0), stroke: 1pt + rgb(130, 130, 130))
  // 读数示例：pH 4 时砂土需石灰约 2 Mg/ha（红色箭头）
  let y4 = yof(4)
  let x2 = xof(4.5 * (7 - 4) / 7)
  draw.line(P(xof(0), y4), P(x2, y4), stroke: 1.6pt + rgb(190, 20, 20))
  draw.line(P(x2, y4), P(x2 - 12, y4 - 6), stroke: 1.6pt + rgb(190, 20, 20))
  draw.line(P(x2, y4), P(x2 - 12, y4 + 6), stroke: 1.6pt + rgb(190, 20, 20))
  draw.line(P(x2, y4), P(x2, Y0), stroke: 1.6pt + rgb(190, 20, 20))
  draw.line(P(x2, Y0), P(x2 - 5, Y0 - 13), stroke: 1.6pt + rgb(190, 20, 20))
  draw.line(P(x2, Y0), P(x2 + 5, Y0 - 13), stroke: 1.6pt + rgb(190, 20, 20))
  draw.content(P(x2 + 18, Y0 + 24), text(size: 10pt, fill: rgb(190, 20, 20), weight: "bold")[2], anchor: "center")
  // 轴标题
  draw.content(P(20, (Y0 + Y8) / 2), rotate(-90deg, reflow: true, text(size: 9.5pt, fill: black)[土壤初始pH值]), anchor: "center")
  draw.content(P((X0 + X1) / 2, 505), text(size: 9.5pt, fill: black)[*添加研磨石灰石*以将 pH 值提高至 6.5（Mg/ha）], anchor: "center")
})
