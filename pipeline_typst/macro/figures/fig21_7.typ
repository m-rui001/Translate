// =====================================================================
// 图 21.7 —— 通胀变动 Δ_t 的相图：Δ̇_t = 0（红）与 Δ̇′_t = 0（棕）
// 原图：pipeline_typst/macro/figures/fig21_7.png（1334×624 px）
// 水平轴上的四个左向箭头表示向 Δ̄ 的收敛。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 624 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 25, 25)
#let brown = rgb(150, 85, 20)

#context canvas({
  draw.rect(P(0, 0), P(1334, 624), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(461, 555), P(461, 30), stroke: 0.7pt)
  draw.line(P(455, 42), P(461, 28), P(467, 42), close: true, fill: black, stroke: none)
  draw.line(P(460, 416), P(932, 416), stroke: 0.7pt)
  draw.line(P(920, 411), P(933, 416), P(920, 421), close: true, fill: black, stroke: none)
  draw.content(P(432, 42), text(size: 13pt)[#text(style: "italic")[Δ̇]#sub[#text(style: "italic")[t]]], anchor: "center")
  draw.content(P(922, 440), text(size: 13pt)[#text(style: "italic")[Δ]#sub[#text(style: "italic")[t]]], anchor: "center")

  // 两条零值线
  draw.line(P(515, 518), P(688, 180), stroke: 1pt + red)
  draw.line(P(705, 518), P(852, 180), stroke: 1pt + brown)
  draw.content(P(708, 160), text(size: 13pt)[#text(style: "italic")[Δ̇]#sub[#text(style: "italic")[t]] = 0], anchor: "center")
  draw.content(P(870, 165), text(size: 13pt)[#text(style: "italic")[Δ̇]′#sub[#text(style: "italic")[t]] = 0], anchor: "center")

  // 水平轴上的左向箭头
  for x in (604, 622, 642, 664) {
    draw.line(P(x + 8, 416), P(x, 416), stroke: 1pt)
    draw.line(P(x, 411), P(x - 9, 416), P(x, 421), close: true, fill: black, stroke: none)
  }

  // 轴下标注
  draw.content(P(572, 440), text(size: 13pt)[#text(style: "italic")[Δ̄]], anchor: "center")
  draw.content(P(700, 443), text(size: 13pt)[#text(style: "italic")[Δ]#sub[0+]], anchor: "center")
  draw.content(P(760, 440), text(size: 13pt)[#text(style: "italic")[Δ̄]′], anchor: "center")
})
