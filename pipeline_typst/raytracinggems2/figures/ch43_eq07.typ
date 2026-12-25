// ============================================================
// 图 43-7：正文残句（1398×151 像素，三行，含 τ 公式）
// "falls entirely inside a brick. The majorants τ_brick ..."
// ============================================================
#set page(width: 1398pt, height: 151pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 23pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1398, 151), fill: white, stroke: none)
  draw.content(P(2, 28), anchor: "west",
    [falls entirely inside a brick. The majorants τ of each brick are accumulated,])
  draw.content(P(2, 78), anchor: "west",
    [τ = τ + τ + τ, until their sum exceeds τ. Finally, a backward step (t) is taken to the])
  draw.content(P(2, 128), anchor: "west",
    [point where τ matches τ exactly. Right: during traversal, a regular DDA would require five])
})
