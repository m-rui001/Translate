// =====================================================================
// 图 26.4 —— 健康生成生态图景（CeTZ 手工重绘）
// 原图 1500×1054 px：房屋、绿树、太阳、土壤与水流/能量流。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 1054
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 7pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: rgb("#FBF8F1"), stroke: none)
  // 土地
  draw.rect(P(0, 780), P(PW, PH), fill: rgb("#7B4B32"), stroke: none)
  for y in range(810, 1050, step: 30) { draw.line(P(20, y), P(PW - 20, y + 4), stroke: stroke(paint: rgb("#A06A4C"), thickness: 1pt)) }
  // 太阳
  draw.circle(P(1010, 140), radius: 55 * U, fill: rgb("#F5C542"), stroke: stroke(paint: rgb("#D9A400"), thickness: 1pt))
  for a in range(0, 360, step: 45) {
    let rad = a * 1deg
    draw.line(P(1010 + calc.cos(rad) * 65, 140 + calc.sin(rad) * 65), P(1010 + calc.cos(rad) * 85, 140 + calc.sin(rad) * 85), stroke: stroke(paint: rgb("#E59B2A"), thickness: 1.5pt))
  }
  // 树（右侧与中部）
  let tree(x, y, r, col) = {
    draw.rect(P(x - 10, y), P(x + 10, y + 90), fill: rgb("#7A5230"), stroke: none)
    draw.circle(P(x - r * 0.5, y - r * 0.2), radius: r * 0.65 * U, fill: col, stroke: none)
    draw.circle(P(x + r * 0.5, y - r * 0.3), radius: r * 0.65 * U, fill: col, stroke: none)
    draw.circle(P(x, y - r * 0.75), radius: r * 0.7 * U, fill: col, stroke: none)
    draw.circle(P(x, y - r * 0.1), radius: r * 0.7 * U, fill: col, stroke: none)
  }
  tree(1210, 650, 105, rgb("#4E9B45"))
  tree(850, 560, 90, rgb("#5CA84F"))
  // 房屋
  draw.line(P(210, 780), P(210, 480), P(430, 480), P(430, 780), stroke: stroke(paint: rgb("#6B4226"), thickness: 2.2pt))
  draw.line(P(150, 500), P(320, 350), P(490, 500), stroke: stroke(paint: rgb("#B83227"), thickness: 3.2pt))
  draw.line(P(320, 350), P(320, 250), stroke: stroke(paint: rgb("#6B4226"), thickness: 2.6pt))
  draw.rect(P(270, 600), P(340, 700), fill: rgb("#F6E6D0"), stroke: stroke(thickness: 1.4pt))
  // 烟与热气
  draw.line(P(320, 250), P(300, 210), P(340, 170), P(310, 120), stroke: stroke(paint: rgb("#C8553D"), thickness: 2pt))
  // 太阳到各处的橙色虚线箭头
  let dasharr(pts) = draw.line(..pts.map(((p)) => P(p.at(0), p.at(1))), stroke: stroke(paint: rgb("#E58A1F"), thickness: 2.4pt, dash: "dashed"), mark: (end: "stealth", fill: rgb("#E58A1F"), size: 4pt))
  dasharr(((980, 190), (430, 480)))
  dasharr(((980, 210), (700, 600)))
  dasharr(((1020, 220), (1260, 620)))
  dasharr(((960, 250), (740, 760)))
  // 地下水流与能量线
  let flow(pts, col) = draw.line(..pts.map(((p)) => P(p.at(0), p.at(1))), stroke: stroke(paint: col, thickness: 2pt))
  flow(((260, 720), (260, 900), (650, 900), (650, 820)), rgb("#2FB5B0"))
  flow(((360, 700), (360, 930), (900, 930), (900, 820)), rgb("#4CAF50"))
  flow(((460, 730), (460, 960), (1250, 960), (1250, 820)), rgb("#F2B544"))
  flow(((1100, 840), (1100, 910), (900, 910)), rgb("#F27C38"))
  // 水洼
  draw.circle(P(780, 800), radius: (90 * U, 28 * U), fill: rgb("#5AA9D6"), stroke: stroke(paint: rgb("#2C6E9B"), thickness: 1pt))
})
