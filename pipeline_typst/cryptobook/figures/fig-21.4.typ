// 图 21.4：两方 DH + 签名协议（各自发送公钥与证书，最终共享密钥 H(u,v,v^α) = H(u,v,u^β)）
#set page(width: 15.5cm, height: 2.75cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.5
#let u = W / 1030.0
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
  draw.rect(P(0, 0), P(1030, 183), fill: white, stroke: none)
  draw.content(P(130, 40), text(size: 13pt)[$P$], anchor: "west")
  draw.content(P(852, 40), text(size: 13pt)[$Q$], anchor: "west")
  oarr(280, 88, 720, 88)
  draw.content(P(500, 70), text(size: 10pt)[$u := g^alpha, sigma_1 := italic("Sig")_P (u), italic("Cert")_P$], anchor: "center")
  oarr(700, 125, 290, 125)
  draw.content(P(500, 107), text(size: 10pt)[$v := g^beta, sigma_2 := italic("Sig")_Q (u, v, italic("id")_P), italic("Cert")_Q$], anchor: "center")
  bubble(242, 107, $Q$)
  draw.rect(P(22, 125), P(226, 158), fill: white, stroke: (paint: black, thickness: 0.9pt))
  draw.content(P(124, 141), text(size: 10pt)[$k := H(u, v, v^alpha, italic("id")_Q)$], anchor: "center")
  bubble(900, 102, $P$)
  draw.rect(P(735, 120), P(945, 153), fill: white, stroke: (paint: black, thickness: 0.9pt))
  draw.content(P(840, 136), text(size: 10pt)[$k := H(u, v, u^beta, italic("id")_Q)$], anchor: "center")
})
