// 图 21.7：基于加密与签名的三步密钥传输协议（pk → 密文 c 与 c1 → 密文 c2）
#set page(width: 14cm, height: 3.65cm, margin: 0pt)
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
  draw.rect(P(0, 0), P(891, 232), fill: white, stroke: none)
  draw.content(P(45, 48), text(size: 13pt)[$P$], anchor: "west")
  draw.content(P(820, 48), text(size: 13pt)[$Q$], anchor: "west")
  oarr(95, 98, 785, 98)
  draw.content(P(438, 80), text(size: 11pt)[$p k$], anchor: "center")
  oarr(785, 143, 95, 143)
  draw.content(P(440, 123), text(size: 10pt)[$c := E(p k, (k, k_1, k_2)), quad c_1 := E_s (k_1, (italic("Sig")_Q (1, p k, c), italic("Cert")_Q))$], anchor: "center")
  oarr(100, 193, 785, 193)
  draw.content(P(440, 174), text(size: 10pt)[$c_2 := E_s (k_2, (italic("Sig")_P (2, p k, c), italic("Cert")_P))$], anchor: "center")
  bubble(67, 153, $Q$)
  keybox(17, 170, 43, 201)
  bubble(832, 153, $P$)
  keybox(796, 182, 820, 212)
})
