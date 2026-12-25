// 图 21.6：两方 DH + 签名协议（显式携带签名索引字段 1、2）
#set page(width: 14.5cm, height: 3.38cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 977.0
#let P(x, y) = (x * u, -y * u)
#let oarr(x1, y1, x2, y2, hl: 10, hw: 5) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(x2 - ux * hl - uy * hw, y2 - uy * hl + ux * hw), P(x2, y2), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(x2 - ux * hl + uy * hw, y2 - uy * hl - ux * hw), P(x2, y2), stroke: (paint: black, thickness: 0.8pt))
}
#let bubble(cx, cy, letter) = {
  draw.circle(P(cx, cy), radius: 18 * u, fill: white, stroke: (paint: black, thickness: 0.9pt))
  draw.content(P(cx, cy), text(size: 12pt)[$#letter$], anchor: "center")
  draw.circle(P(cx - 15, cy + 15), radius: 6 * u, fill: white, stroke: (paint: black, thickness: 0.9pt))
}

#canvas({
  draw.rect(P(0, 0), P(977, 228), fill: white, stroke: none)
  draw.content(P(130, 50), text(size: 13pt)[$P$], anchor: "west")
  draw.content(P(838, 50), text(size: 13pt)[$Q$], anchor: "west")
  oarr(260, 102, 700, 102)
  draw.content(P(480, 85), text(size: 10pt)[$u := g^alpha, italic("Cert")_P$], anchor: "center")
  oarr(710, 146, 260, 146)
  draw.content(P(480, 127), text(size: 10pt)[$v := g^beta, sigma_1 := italic("Sig")_Q (1, u, v, italic("id")_P), italic("Cert")_Q$], anchor: "center")
  oarr(260, 190, 700, 190)
  draw.content(P(480, 173), text(size: 10pt)[$sigma_2 := italic("Sig")_P (2, u, v, italic("id")_Q)$], anchor: "center")
  bubble(226, 160, $Q$)
  draw.rect(P(20, 175), P(195, 207), fill: white, stroke: (paint: black, thickness: 0.9pt))
  draw.content(P(108, 191), text(size: 10pt)[$k := H(u, v, v^alpha)$], anchor: "center")
  bubble(910, 160, $P$)
  draw.rect(P(722, 175), P(902, 207), fill: white, stroke: (paint: black, thickness: 0.9pt))
  draw.content(P(812, 191), text(size: 10pt)[$k := H(u, v, u^beta)$], anchor: "center")
})
