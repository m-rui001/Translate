// 图 21.5：基于签名与证书的三步密钥确认协议（P 发起，Q 应答，P 确认）
#set page(width: 14cm, height: 3.55cm, margin: 0pt)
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
  draw.rect(P(0, 0), P(891, 226), fill: white, stroke: none)
  draw.content(P(55, 58), text(size: 13pt)[$P$], anchor: "west")
  draw.content(P(808, 58), text(size: 13pt)[$Q$], anchor: "west")
  oarr(110, 118, 782, 118)
  draw.content(P(440, 101), text(size: 10pt)[$p k, italic("Cert")_P$], anchor: "center")
  oarr(785, 155, 100, 155)
  draw.content(P(440, 136), text(size: 10pt)[$c := E(p k, k), sigma_1 := italic("Sig")_Q (1, p k, c, italic("id")_P), italic("Cert")_Q$], anchor: "center")
  oarr(110, 201, 780, 201)
  draw.content(P(440, 184), text(size: 10pt)[$sigma_2 := italic("Sig")_P (2, p k, c, italic("id")_Q)$], anchor: "center")
  bubble(78, 155, $Q$)
  keybox(28, 175, 56, 204)
  bubble(846, 180, $P$)
  keybox(800, 196, 827, 222)
})
