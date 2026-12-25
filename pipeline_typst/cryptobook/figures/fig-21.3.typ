// 图 21.3：两方密钥确认协议（P 与 Q 交换带证书的签名并各自派生会话密钥）
#set page(width: 14cm, height: 2.88cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 891.0
#let P(x, y) = (x * u, -y * u)
// 开口箭头：主线 + 两条箭头翼线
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
// 带字母的圆形对话框 + 左下小环（原图的密钥气泡图标）
#let bubble(cx, cy, letter) = {
  draw.circle(P(cx, cy), radius: 16 * u, fill: white, stroke: (paint: black, thickness: 0.9pt))
  draw.content(P(cx, cy), text(size: 11pt)[$#letter$], anchor: "center")
  draw.circle(P(cx - 13, cy + 13), radius: 5 * u, fill: white, stroke: (paint: black, thickness: 0.9pt))
}
// 密钥方框
#let keybox(x1, y1, x2, y2) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 0.9pt))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 10pt)[$k$], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(891, 183), fill: white, stroke: none)
  draw.content(P(48, 32), text(size: 13pt)[$P$], anchor: "west")
  draw.content(P(826, 32), text(size: 13pt)[$Q$], anchor: "west")
  oarr(92, 104, 790, 104)
  draw.content(P(440, 88), text(size: 10pt)[$p k, sigma_1 := italic("Sig")_P (p k), italic("Cert")_P$], anchor: "center")
  oarr(786, 148, 88, 148)
  draw.content(P(440, 131), text(size: 10pt)[$c := E(p k, (k, italic("id")_Q)), sigma_2 := italic("Sig")_Q (p k, c, italic("id")_P), italic("Cert")_Q$], anchor: "center")
  bubble(74, 126, $Q$)
  keybox(28, 152, 55, 176)
  bubble(836, 121, $P$)
  keybox(800, 148, 826, 172)
})
