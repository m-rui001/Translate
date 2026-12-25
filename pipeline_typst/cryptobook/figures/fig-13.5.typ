// 图 13.5：证书链视图（根 CA → 中间 CA → 叶子证书）
#set page(width: 18cm, height: 2.75cm, margin: 0pt)
#set text(font: "Times New Roman", size: 8pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18.0
#let u = W / 1127.0
#let P(x, y) = (x * u, -y * u)
// 小证书图标：外框 + 徽章
#let cert-icon(x, y, col) = {
  draw.rect(P(x, y), P(x + 22, y + 20), fill: white, stroke: (paint: col, thickness: 1pt))
  draw.rect(P(x + 4, y + 3), P(x + 18, y + 7), fill: col, stroke: none)
  draw.circle(P(x + 11, y + 13), radius: 4 * u, fill: rgb(230, 180, 60), stroke: (paint: col, thickness: 0.6pt))
}
// 树形折线箭头
#let elbow(x, y) = {
  draw.line(P(x, y), P(x, y + 8), P(x + 10, y + 8), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(x + 7, y + 5), P(x + 10, y + 8), P(x + 7, y + 11), stroke: (paint: black, thickness: 0.8pt))
}

#canvas({
  draw.rect(P(0, 0), P(1127, 172), fill: white, stroke: none)
  draw.line(P(217, 22), P(937, 22), stroke: (paint: luma(160), thickness: 0.6pt))
  // 第一行：根证书
  cert-icon(237, 33, rgb(200, 140, 30))
  draw.content(P(267, 44), text(size: 8pt)[DigiCert High Assurance EV Root CA], anchor: "west")
  // 第二行：中间 CA
  elbow(243, 65)
  cert-icon(275, 61, rgb(60, 140, 190))
  draw.content(P(303, 70), text(size: 8pt)[DigiCert SHA2 High Assurance Server CA], anchor: "west")
  // 第三行：叶子证书（选中高亮）
  draw.rect(P(223, 83), P(920, 103), fill: luma(220), stroke: none)
  elbow(280, 98)
  cert-icon(308, 82, rgb(60, 140, 190))
  draw.content(P(337, 92), text(size: 8pt)[#text("*.facebook.com")], anchor: "west")
})
