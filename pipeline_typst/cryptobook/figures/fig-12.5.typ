// 图 12.5：针对 Pre 原像集合判定预言机的应答逻辑
#set page(width: 9cm, height: 3.45cm, margin: 0pt)
#set text(font: "Times New Roman", size: 9.5pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9.0
#let u = W / 503.0
#let P(x, y) = (x * u, -y * u)
#let t(x, y, body) = draw.content(P(x, y), body, anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(503, 193), fill: white, stroke: none)
  t(20, 25)[收到像预言机查询 $hat(y) in cal(Y)$:]
  t(45, 58)[若 $hat(y) in {y} union "Domain"("Pre"):$]
  t(95, 88)[则 $italic("result") arrow.l "“yes”"$]
  t(95, 117)[否则 $italic("result") arrow.l "“no”"$]
  t(40, 150)[将 $italic("result")$ 发送给 $cal(A)$；]
})
