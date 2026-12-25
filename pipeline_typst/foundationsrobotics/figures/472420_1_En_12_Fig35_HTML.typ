// 图 12.35  六足机器人整机渲染（另一角度，原图 1358×858）
// 语义：白底渲染图：白色机架与 3D 打印支架、黑色舵机、金色铜柱，六条腿向两侧展开。
#import "_kit.typ": *

#fig(1358, 858, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt)
  rect(0, 0, 1358, 858, fill: white)
  let bodyc = rgb("#e2e2e2")
  let body-d = rgb("#b6b6b6")
  let black = rgb("#181818")
  let gold = rgb("#c9a227")

  ellipse(668, 640, 500, 56, fill: rgb("#f3f3f3"))
  let leg(pts, bw: 38) = {
    for i in range(0, pts.len() - 1) {
      let a = pts.at(i)
      let b = pts.at(i + 1)
      ln(a, b, stroke: st(body-d, (bw + 8) * h.u))
      ln(a, b, stroke: st(bodyc, bw * h.u))
      circle(a.at(0), a.at(1), bw * 0.64, fill: black, stroke: st(rgb("#0d0d0d"), 2pt))
      circle(b.at(0), b.at(1), bw * 0.64, fill: black, stroke: st(rgb("#0d0d0d"), 2pt))
      circle(a.at(0), a.at(1), bw * 0.28, fill: bodyc, stroke: st(body-d, 1.5pt))
      circle(b.at(0), b.at(1), bw * 0.28, fill: bodyc, stroke: st(body-d, 1.5pt))
    }
  }
  // 六条腿（左右各三，透视外展）
  leg(((286, 350), (140, 260), (80, 390), (120, 520)))
  leg(((1040, 350), (1190, 260), (1246, 390), (1200, 520)))
  leg(((420, 286), (320, 150), (290, 280), (280, 430)))
  leg(((910, 286), (1010, 150), (1040, 280), (1050, 430)))
  leg(((460, 520), (300, 560), (240, 660), (210, 740)))
  leg(((870, 520), (1030, 560), (1090, 660), (1120, 740)))
  // 足端
  for (x, y) in ((120, 520), (1200, 520), (280, 430), (1050, 430), (210, 740), (1120, 740)) {
    rect(x - 36, y - 8, x + 36, y + 24, fill: bodyc, stroke: st(body-d, 1.6pt), radius: 3pt)
    rect(x - 9, y + 24, x + 9, y + 50, fill: gold, stroke: st(rgb("#7d6416"), 0.8pt))
    rect(x - 30, y + 50, x + 30, y + 70, fill: rgb("#e4e4e4"), stroke: st(body-d, 1pt), radius: 2pt)
  }
  // 机身
  let frame = ((330, 360), (500, 300), (840, 300), (1010, 360), (1010, 480), (840, 550), (500, 550), (330, 480))
  pl(frame, fill: bodyc, stroke: st(body-d, 2.2pt), close: true)
  ellipse(670, 424, 244, 108, fill: rgb("#d6d6d6"), stroke: st(body-d, 2pt))
  ellipse(670, 402, 190, 82, fill: rgb("#eaeaea"), stroke: st(body-d, 1.6pt))
  ellipse(670, 402, 134, 54, fill: rgb("#f8f8f8"), stroke: st(rgb("#c8c8c8"), 1pt))
  ellipse(670, 386, 92, 42, fill: rgb("#dedede"), stroke: st(rgb("#aaaaaa"), 1.2pt))
  for i in range(0, 14) {
    let a = i * 25.7deg
    circle(670 + 170 * calc.cos(a), 402 + 60 * calc.sin(a), 7, fill: gold, stroke: st(rgb("#7d6416"), 0.6pt))
  }
  for (x, y) in ((380, 390), (960, 390), (400, 500), (940, 500), (560, 470), (780, 470), (670, 336), (670, 580)) {
    circle(x, y, 8, fill: gold, stroke: st(rgb("#7d6416"), 0.7pt))
  }
})
