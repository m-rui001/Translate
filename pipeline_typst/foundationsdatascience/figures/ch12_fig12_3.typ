// 图 12.3：同心圆族 f(x, y) 与等值曲线 g(x, y) = c，以及沿切向的虚线路径
#set page(width: 12cm, height: 9.48cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 869.0
#let PH = 687.0
#let u = 12cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 同心圆（四个）
  let c = (361, 431)
  for r in (59, 118, 177, 236) {
    draw.circle(P(..c), radius: r * u, stroke: 1.1pt)
  }

  // 弯曲的 g(x, y) = c 等值线（左支向下，底部回卷后右支向上）
  let g1 = ((297, 90), (265, 120), (224, 160), (188, 200), (152, 240), (121, 280),
    (93, 320), (69, 360), (50, 400), (43, 440), (52, 460), (75, 468))
  let g2 = ((75, 468), (104, 460), (150, 440), (200, 400), (260, 350), (310, 310),
    (355, 280), (400, 240), (430, 200), (463, 160), (493, 120), (513, 90))
  let gpts = ()
  for seg in (g1, g2) {
    for i in range(seg.len() - 1) {
      let (xa, ya) = seg.at(i)
      let (xb, yb) = seg.at(i + 1)
      for j in range(6) {
        let t = j / 6
        gpts.push(P(xa + (xb - xa) * t, ya + (yb - ya) * t))
      }
    }
  }
  gpts.push(P(513, 90))
  draw.line(..gpts, stroke: 1.2pt)

  // 顶部黑点（切点）与沿切向的虚线路径
  let top = (323, 202)
  draw.circle(P(..top), radius: 8 * u, fill: black)
  let dashed = ((323, 202), (318, 235), (305, 270), (292, 300), (285, 325))
  let dpts = ()
  for i in range(dashed.len() - 1) {
    let (xa, ya) = dashed.at(i)
    let (xb, yb) = dashed.at(i + 1)
    for j in range(5) {
      let t = j / 5
      dpts.push(P(xa + (xb - xa) * t, ya + (yb - ya) * t))
    }
  }
  dpts.push(P(285, 325))
  draw.line(..dpts, stroke: (paint: black, thickness: 1.2pt, dash: "dashed"), mark: (end: "stealth", fill: black, scale: 0.7))
  // 末端小箭头，指向左下
  draw.line(P(292, 338), P(262, 368), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.7))

  // 标签与箭头
  draw.content(P(710, 140), anchor: "center", text(size: 18pt)[$g(x, y) = c$])
  draw.line(P(615, 135), P(525, 142), stroke: 1.1pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(770, 435), anchor: "center", text(size: 18pt)[$f(x, y)$])
  draw.line(P(692, 435), P(603, 435), stroke: 1.1pt, mark: (end: "stealth", fill: black, scale: 0.7))
})
