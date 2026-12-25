// ============================================================
// 图 13-4 的英文图注残段（2 行，原图裁切所得）
// 说明 RGB 渲染与逐通道结果的差异块，引用公式 13.5 与 13.7。
// ============================================================
#set page(width: 1330pt, height: 106pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1330, 106), fill: white, stroke: none)
  let base(body) = text(font: "Arial", size: 21pt, style: "italic", body)
  draw.content(P(8, 26), anchor: "west",
    base[(left boxes) and their difference to the RGB rendering (right boxes). Each block shows RGB, σ#sub[t]])
  draw.content(P(8, 68), anchor: "west",
    base[(#text(fill: rgb(0, 110, 190))[Equation 13.5]), and σ#sub[t] (#text(fill: rgb(0, 110, 190))[Equation 13.7]) from top to bottom.])
})
