// 图 4.12：路径上各段分别有 1、2、4 条平行边的多重图
#set page(width: 15cm, height: 4.97cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 884.0
#let PH = 293.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

// 在两点之间画 k+1 条上下弯曲的平行弧线（表示 k 条平行边）
#let multiedge(a, b, k, spread) = {
  for j in range(k + 1) {
    let t = if k == 0 { 0.0 } else { (j / k - 0.5) * 2 }
    let off = t * spread
    let dx = b.at(0) - a.at(0)
    draw.bezier(P(a.at(0) + 18, a.at(1)), P(a.at(0) + dx * 0.28, a.at(1) + off),
      P(a.at(0) + dx * 0.72, b.at(1) + off), P(b.at(0) - 18, b.at(1)), stroke: 1.0pt)
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let n1 = (35, 108)
  let n2 = (165, 108)
  let n3 = (385, 108)
  let n4 = (760, 108)

  multiedge(n1, n2, 1, 38)
  multiedge(n2, n3, 2, 58)
  multiedge(n3, n4, 4, 92)

  for p in (n1, n2, n3, n4) {
    draw.circle(P(..p), radius: 17 * u, fill: black)
  }

  // 下方的双向长度箭头
  draw.line(P(30, 232), P(770, 232), stroke: 1.1pt, mark: (both: "stealth", fill: black, scale: 0.7))
  for x in (165, 385) {
    draw.line(P(x - 9, 221), P(x + 9, 243), stroke: 1.1pt)
    draw.line(P(x + 9, 221), P(x - 9, 243), stroke: 1.1pt)
  }
  draw.content(P(100, 272), anchor: "center", text(size: 17pt)[$1$])
  draw.content(P(275, 272), anchor: "center", text(size: 17pt)[$2$])
  draw.content(P(572, 272), anchor: "center", text(size: 17pt)[$4$])
})
