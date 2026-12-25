// ============================================================
//  图：经典恐惧条件反射范式（FearConditioning-1024x202）
//  预条件化、条件化、测试三阶段：铃声/电击与僵直行为的关系。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 202 / 1024 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1024
#let P(x, y) = (x * u, -y * u)
// 铃铛图标（灰色轮廓）
#let bell(cx, cy) = {
  draw.arc(P(cx, cy + 6), start: 180deg, stop: 360deg, radius: 0.20, stroke: 1.4pt + DGRAY)
  draw.line(P(cx - 20, cy + 6), P(cx - 24, cy + 18), stroke: 1.4pt + DGRAY)
  draw.line(P(cx + 20, cy + 6), P(cx + 24, cy + 18), stroke: 1.4pt + DGRAY)
  draw.line(P(cx - 24, cy + 18), P(cx + 24, cy + 18), stroke: 1.4pt + DGRAY)
  draw.circle(P(cx, cy + 26), radius: 0.06, fill: DGRAY, stroke: none)
  draw.circle(P(cx, cy - 20), radius: 0.045, fill: DGRAY, stroke: none)
}
// 闪电图标（黄底黑边）
#let bolt(cx, cy) = {
  draw.line(..(P(cx + 10, cy - 26), P(cx - 8, cy - 2), P(cx + 3, cy - 2), P(cx - 10, cy + 28), P(cx + 14, cy - 6), P(cx + 3, cy - 6)),
            fill: YELLOW, stroke: 1.4pt + black, close: true)
}
// 空心右箭头
#let hollow-arrow(x, y) = {
  draw.line(P(x, y), P(x + 34, y), stroke: 1.2pt + black)
  draw.line(..(P(x + 42, y), P(x + 28, y - 8), P(x + 28, y + 8)), fill: white, stroke: 1.2pt + black, close: true)
}

#context canvas({
draw.line(P(270, 15), P(270, 190), stroke: 1.4pt + black)
draw.line(P(560, 15), P(560, 190), stroke: 1.4pt + black)

// 预条件化
T(P(85, 30), [预条件化], size: 12pt, weight: "bold")
bell(55, 85)
hollow-arrow(95, 82)
T(P(150, 85), [无行为], size: 10pt, anchor: "start")
bolt(58, 130)
hollow-arrow(95, 130)
T(P(150, 130), [僵直], size: 10pt, anchor: "start")

// 条件化
T(P(375, 30), [条件化], size: 12pt, weight: "bold")
bell(340, 85)
T(P(370, 85), [+], size: 12pt)
bolt(405, 82)
hollow-arrow(430, 82)
T(P(490, 85), [僵直], size: 10pt, anchor: "start")

// 测试
T(P(650, 30), [测试], size: 12pt, weight: "bold")
bell(620, 85)
hollow-arrow(655, 82)
T(P(715, 85), [僵直], size: 10pt, anchor: "start")
})
