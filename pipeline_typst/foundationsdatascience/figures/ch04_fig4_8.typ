// 图 4.8：大小为 n/2 的团与长度为 n/2 的路径（末端为 y）
#set page(width: 15cm, height: 5.29cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1605.0
#let PH = 566.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 团 K_5 的五个顶点
  let k = ((55, 240), (275, 170), (255, 500), (55, 430), (440, 315))
  for i in range(k.len()) {
    for j in range(i + 1, k.len()) {
      draw.line(P(..k.at(i)), P(..k.at(j)), stroke: 0.9pt)
    }
  }
  for p in k { draw.circle(P(..p), radius: 14 * u, fill: black) }

  // 路径顶点：x 为团最右顶点，之后 4 个中间点，最后 y
  let path = ((440, 315), (660, 315), (930, 315), (1180, 315), (1430, 315), (1590, 315))
  for i in range(path.len() - 1) {
    draw.line(P(..path.at(i)), P(..path.at(i + 1)), stroke: 1.0pt)
  }
  // 说明：路径上画出 4 个中间实心点（与 x、y 共 6 个）
  for i in range(1, path.len() - 1) {
    draw.circle(P(..path.at(i)), radius: 14 * u, fill: black)
  }
  draw.circle(P(..path.at(0)), radius: 14 * u, fill: black)
  draw.circle(P(..path.at(path.len() - 1)), radius: 14 * u, fill: black)

  // 标签
  draw.content(P(370, 45), anchor: "center", text(size: 18pt)[
    clique of \
    size $n\/2$
  ])
  draw.content(P(470, 265), anchor: "center", text(size: 18pt)[$x$])
  draw.content(P(1570, 265), anchor: "center", text(size: 18pt)[$y$])

  // 路径下方的花括号（用一条折线近似）
  draw.line(P(470, 380), P(490, 400), P(1410, 400), P(1430, 380), stroke: 1.6pt)
  draw.line(P(940, 400), P(955, 430), P(970, 400), stroke: 1.6pt)
  draw.content(P(955, 490), anchor: "center", text(size: 18pt)[$n\/2$])
})
