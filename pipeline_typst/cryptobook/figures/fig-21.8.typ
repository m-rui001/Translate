// 图 21.8：基于签名与密钥派生函数 H 的三步密钥交换协议
#set page(width: 14cm, height: 4.19cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 891.0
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
#let keybox(x1, y1, x2, y2) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 0.9pt))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 10pt)[$k$], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(891, 267), fill: white, stroke: none)
  draw.content(P(45, 48), text(size: 13pt)[$P$], anchor: "west")
  draw.content(P(818, 48), text(size: 13pt)[$Q$], anchor: "west")
  oarr(105, 98, 760, 98)
  draw.content(P(432, 80), text(size: 11pt)[$u := g^alpha$], anchor: "center")
  oarr(765, 143, 105, 143)
  draw.content(P(432, 124), text(size: 10pt)[$v := g^beta, quad c_1 := E_s (k_1, (italic("Sig")_Q (1, u, v), italic("Cert")_Q))$], anchor: "center")
  oarr(105, 193, 765, 193)
  draw.content(P(432, 174), text(size: 10pt)[$c_2 := E_s (k_2, (italic("Sig")_P (2, u, v), italic("Cert")_P))$], anchor: "center")
  bubble(82, 160, $Q$)
  keybox(18, 181, 44, 211)
  bubble(825, 158, $P$)
  keybox(796, 181, 820, 211)
  draw.content(P(440, 235), text(size: 10pt)[$(k, k_1, k_2) := H(g^alpha, g^beta, g^(alpha beta))$], anchor: "center")
})
