// ============================================================
// 图 22-3：蓄水池伪代码片段（301×170）：
//   w_s <- w_s + w_i
//   ξ <- rand() ∈ [0...1]
//   if (ξ < w_i/w_s)
//     R <- E_i
// 关键字 rand/if 用紫色/蓝色，数学变量用衬线斜体。
// ============================================================
#set page(width: 301pt, height: 170pt, margin: 0pt)
#set text(font: ("Cambria Math", "Times New Roman", "Noto Sans SC"), lang: "en", size: 25pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let purple = rgb(112, 48, 160)
#let blue = rgb(30, 100, 200)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(301, 170), fill: white, stroke: none)
  draw.content(P(8, 26), anchor: "west", text(size: 25pt, style: "italic")[w#sub[s] ← w#sub[s] + w#sub[i]])
  draw.content(P(8, 66), anchor: "west", text(size: 25pt)[#h(1em)ξ ← #text(fill: purple, style: "italic")[rand()] ∈ [0...1]])
  draw.content(P(8, 106), anchor: "west", text(size: 25pt)[#text(fill: blue)[if] (ξ < w#sub[i]/w#sub[s])])
  draw.content(P(8, 146), anchor: "west", text(size: 25pt)[#h(1em)R ← E#sub[i]])
})
