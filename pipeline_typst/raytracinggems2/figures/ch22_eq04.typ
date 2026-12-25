// ============================================================
// 图 22-4：批量蓄水池伪代码片段（365×210）：
//   w_s <- w_s + w_i
//   for (k ∈ 1...K)
//     ξ_k <- rand() ∈ [0...1]
//     if (ξ_k < w_i/w_s)
//       R_k <- E_i
// ============================================================
#set page(width: 365pt, height: 210pt, margin: 0pt)
#set text(font: ("Cambria Math", "Times New Roman", "Noto Sans SC"), lang: "en", size: 23pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let purple = rgb(112, 48, 160)
#let blue = rgb(30, 100, 200)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(365, 210), fill: white, stroke: none)
  draw.content(P(8, 24), anchor: "west", text(size: 23pt, style: "italic")[w#sub[s] ← w#sub[s] + w#sub[i]])
  draw.content(P(8, 62), anchor: "west", text(size: 23pt)[#text(fill: blue)[for] (k ∈ 1...K)])
  draw.content(P(8, 100), anchor: "west", text(size: 23pt)[#h(1em)ξ#sub[k] ← #text(fill: purple, style: "italic")[rand()] ∈ [0...1]])
  draw.content(P(8, 138), anchor: "west", text(size: 23pt)[#h(1em)#text(fill: blue)[if] (ξ#sub[k] < w#sub[i]/w#sub[s])])
  draw.content(P(8, 176), anchor: "west", text(size: 23pt)[#h(2em)R#sub[k] ← E#sub[i]])
})
