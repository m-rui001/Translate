// 图 11.14 状态之间的转换图（三状态带标签有向边）
#set page(width: 400pt, height: 252.78pt, margin: 0pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw
#let S = 400.0 / 576
#let P(x, y) = (x * S * 1pt, -y * S * 1pt)
#let F(n) = n * S * 1pt
#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(576, 364), fill: white, stroke: none)
  draw.circle(P(130, 110), radius: F(55), fill: rgb("#28a41f"), stroke: 1pt + black)
  draw.content(P(130, 110), text(size: F(18), fill: black)[积极型], anchor: "center")
  draw.circle(P(420, 110), radius: F(55), fill: rgb("#FFDF3C"), stroke: 1pt + black)
  draw.content(P(420, 110), text(size: F(18), fill: black)[中等], anchor: "center")
  draw.circle(P(275, 265), radius: F(55), fill: rgb("#e01a4f"), stroke: 1pt + black)
  draw.content(P(275, 265), text(size: F(18), fill: black)[脱离型], anchor: "center")
  draw.line(P(188.0, 110.0), P(275.0, 119.0), stroke: 1.3pt + rgb("#2b2b7a"))
  draw.line(P(275.0, 119.0), P(362.0, 110.0), stroke: 1.3pt + rgb("#2b2b7a"), mark: (end: "triangle", fill: rgb("#2b2b7a"), scale: 0.55))
  draw.content(P(275.0, 114.5), text(size: F(18), fill: black)[0.302], anchor: "center")
  draw.line(P(362.0, 110.0), P(275.0, 104.0), stroke: 1.3pt + rgb("#2b2b7a"))
  draw.line(P(275.0, 104.0), P(188.0, 110.0), stroke: 1.3pt + rgb("#2b2b7a"), mark: (end: "triangle", fill: rgb("#2b2b7a"), scale: 0.55))
  draw.content(P(275.0, 107.0), text(size: F(18), fill: black)[0.106], anchor: "center")
  draw.line(P(169.62311346899298, 152.35574198409594), P(201.185511455666, 188.72968283179634), stroke: 1.3pt + rgb("#2b2b7a"))
  draw.line(P(201.185511455666, 188.72968283179634), P(235.37688653100702, 222.64425801590406), stroke: 1.3pt + rgb("#2b2b7a"), mark: (end: "triangle", fill: rgb("#2b2b7a"), scale: 0.55))
  draw.content(P(201.842755727833, 188.11484141589816), text(size: F(18), fill: black)[0.045], anchor: "center")
  draw.line(P(235.37688653100702, 222.64425801590406), P(203.814488544334, 186.27031716820366), stroke: 1.3pt + rgb("#2b2b7a"))
  draw.line(P(203.814488544334, 186.27031716820366), P(169.62311346899298, 152.35574198409594), stroke: 1.3pt + rgb("#2b2b7a"), mark: (end: "triangle", fill: rgb("#2b2b7a"), scale: 0.55))
  draw.content(P(203.157244272167, 186.88515858410184), text(size: F(18), fill: black)[0.026], anchor: "center")
  draw.line(P(380.376886531007, 152.35574198409594), P(337.6413359174949, 178.2773787615275), stroke: 1.3pt + rgb("#2b2b7a"))
  draw.line(P(337.6413359174949, 178.2773787615275), P(314.623113468993, 222.64425801590406), stroke: 1.3pt + rgb("#2b2b7a"), mark: (end: "triangle", fill: rgb("#2b2b7a"), scale: 0.55))
  draw.content(P(342.57066795874744, 182.88868938076374), text(size: F(18), fill: black)[0.430], anchor: "center")
  draw.line(P(314.623113468993, 222.64425801590406), P(352.9770356013917, 192.62367846581805), stroke: 1.3pt + rgb("#2b2b7a"))
  draw.line(P(352.9770356013917, 192.62367846581805), P(380.376886531007, 152.35574198409594), stroke: 1.3pt + rgb("#2b2b7a"), mark: (end: "triangle", fill: rgb("#2b2b7a"), scale: 0.55))
  draw.content(P(350.23851780069583, 190.06183923290902), text(size: F(18), fill: black)[0.203], anchor: "center")
})
