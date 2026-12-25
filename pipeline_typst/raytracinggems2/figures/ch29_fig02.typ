// ============================================================
// 图 29-2：茶壶轮廓上的两点 P1、P2 及法向/切向与射线 T1
//（849×415 像素）。浅灰茶壶剪影为背景，黑色曲线为轮廓。
// ============================================================
#set page(width: 849pt, height: 415pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(215, 215, 215)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 415), fill: white, stroke: none)
  // 茶壶剪影（浅灰）：壶身 + 盖 + 壶嘴 + 把手
  draw.circle(P(430, 200), radius: 128, fill: gray, stroke: none)
  // 壶盖
  draw.line(..(P(360, 84), P(420, 46), P(470, 50), P(512, 90)), close: true, fill: gray, stroke: none)
  draw.circle(P(446, 36), radius: 10, fill: gray, stroke: none)
  // 壶嘴
  draw.line(..(P(304, 150), P(210, 116), P(180, 140), P(286, 236)), close: true, fill: gray, stroke: none)
  // 把手
  draw.circle(P(560, 168), radius: 64, fill: none, stroke: 20pt + gray)
  // 壶底
  draw.rect(P(330, 310), P(530, 334), fill: gray, stroke: none)
  // 黑色壶身轮廓（左半圆弧）
  let pts = ()
  for k in range(0, 41) {
    let a = 140deg + k * 3.2deg
    pts.push(P(430 + calc.cos(a) * 126, 200 + calc.sin(a) * 118))
  }
  draw.line(..pts, stroke: 1.5pt + black)
  // 射线 T1：P2 -> P1
  draw.line(P(246, 262), P(632, 92), stroke: 1.5pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  draw.content(P(430, 188), anchor: "center", text(size: 15pt, style: "italic")[$T_1$])
  // P1 及其法向/切向
  draw.circle(P(632, 92), radius: 4, fill: black, stroke: none)
  draw.content(P(636, 78), anchor: "west", text(size: 15pt, style: "italic")[$P_1$])
  draw.line(P(632, 92), P(710, 62), stroke: 1.3pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.content(P(716, 54), anchor: "west", text(size: 15pt, style: "italic")[$n_1$])
  draw.line(P(632, 92), P(690, 110), stroke: 1.3pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.content(P(698, 116), anchor: "west", text(size: 15pt, style: "italic")[$v$])
  // P2 及其法向/切向
  draw.circle(P(246, 262), radius: 4, fill: black, stroke: none)
  draw.content(P(240, 252), anchor: "east", text(size: 15pt, style: "italic")[$P_2$])
  draw.line(P(246, 262), P(180, 300), stroke: 1.3pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.content(P(176, 318), anchor: "east", text(size: 15pt, style: "italic")[$n_2$])
  draw.line(P(246, 262), P(150, 238), stroke: 1.3pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.content(P(140, 232), anchor: "east", text(size: 15pt, style: "italic")[$t_2$])
  // 虚线延长线
  draw.line(P(180, 300), P(60, 372), stroke: (paint: rgb(100, 100, 100), thickness: 1pt, dash: "dashed"))
  draw.line(P(632, 92), P(760, 42), stroke: (paint: rgb(100, 100, 100), thickness: 1pt, dash: "dashed"))

  draw.line(P(14, 396), P(836, 396), stroke: 4pt + rgb(0, 71, 49))
})
