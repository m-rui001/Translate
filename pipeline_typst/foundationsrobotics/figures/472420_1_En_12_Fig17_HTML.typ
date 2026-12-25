// 图 12.17  白色六足机器人整机渲染（原图 1358×981）
// 语义：白底渲染图：白色 3D 打印支架 + 黑色舵机，六条腿对称展开，金色铜柱与螺钉；
//       左上角有作者署名 BRYCE CRONIN / CC BY-NC-ND 4.0。
#import "_kit.typ": *

#fig(1358, 981, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt)
  rect(0, 0, 1358, 981, fill: white)
  let bodyc = rgb("#e0e0e0")
  let body-d = rgb("#b4b4b4")
  let black = rgb("#171717")
  let gray = rgb("#8f8f8f")
  let gold = rgb("#c9a227")

  // 投影
  ellipse(660, 742, 520, 60, fill: rgb("#f2f2f2"))

  // 六条腿（白色支架 + 黑色舵机段折叠）
  let leg(pts, bw: 34) = {
    for i in range(0, pts.len() - 1) {
      let a = pts.at(i)
      let b = pts.at(i + 1)
      ln(a, b, stroke: st(body-d, (bw + 8) * h.u))
      ln(a, b, stroke: st(bodyc, bw * h.u))
      // 关节黑块
      circle(a.at(0), a.at(1), bw * 0.62, fill: black, stroke: st(rgb("#0d0d0d"), 2pt))
      circle(b.at(0), b.at(1), bw * 0.62, fill: black, stroke: st(rgb("#0d0d0d"), 2pt))
      circle(a.at(0), a.at(1), bw * 0.28, fill: bodyc, stroke: st(body-d, 1.5pt))
      circle(b.at(0), b.at(1), bw * 0.28, fill: bodyc, stroke: st(body-d, 1.5pt))
    }
  }
  // 六条腿：坐标按原图外展方向
  leg(((320, 400), (160, 330), (80, 470), (100, 610)))
  leg(((980, 400), (1140, 330), (1220, 470), (1200, 610)))
  leg(((450, 320), (350, 180), (280, 300), (240, 470)))
  leg(((850, 320), (950, 180), (1020, 300), (1060, 470)))
  leg(((480, 560), (300, 620), (240, 740), (200, 830)))
  leg(((820, 560), (1000, 620), (1060, 740), (1100, 830)))
  // 足端（白色底板 + 金柱 + 灰脚）
  for (x, y) in ((100, 610), (1200, 610), (240, 470), (1060, 470), (200, 830), (1100, 830)) {
    rect(x - 34, y - 8, x + 34, y + 22, fill: bodyc, stroke: st(body-d, 1.5pt), radius: 3pt)
    rect(x - 8, y + 22, x + 8, y + 46, fill: gold, stroke: st(rgb("#7d6416"), 0.8pt))
    rect(x - 28, y + 46, x + 28, y + 64, fill: rgb("#e2e2e2"), stroke: st(body-d, 1pt), radius: 2pt)
  }

  // 机身（白板 + 透明圆盖）
  let frame = ((350, 400), (520, 350), (820, 350), (990, 400), (990, 520), (820, 590), (520, 590), (350, 520))
  pl(frame, fill: bodyc, stroke: st(body-d, 2.2pt), close: true)
  ellipse(670, 470, 250, 110, fill: rgb("#d4d4d4"), stroke: st(body-d, 2pt))
  ellipse(670, 448, 196, 84, fill: rgb("#e9e9e9"), stroke: st(body-d, 1.6pt))
  ellipse(670, 448, 140, 56, fill: rgb("#f7f7f7"), stroke: st(rgb("#c6c6c6"), 1pt))
  // 顶部透明罩（淡灰透明感）
  ellipse(670, 430, 96, 44, fill: rgb("#dcdcdc"), stroke: st(rgb("#a8a8a8"), 1.2pt))
  // 金色螺钉一圈
  for i in range(0, 14) {
    let a = i * 25.7deg
    circle(670 + 176 * calc.cos(a), 448 + 62 * calc.sin(a), 7, fill: gold, stroke: st(rgb("#7d6416"), 0.6pt))
  }
  for (x, y) in ((400, 430), (940, 430), (420, 540), (920, 540), (560, 500), (780, 500), (670, 380), (670, 610)) {
    circle(x, y, 8, fill: gold, stroke: st(rgb("#7d6416"), 0.7pt))
  }
  // 署名
  txt(276, 240, [BRYCE CRONIN], size: 6.6pt, fill: rgb("#222222"), anchor: "west", font: "Arial")
  txt(276, 254, [CC BY-NC-ND 4.0], size: 6.6pt, fill: rgb("#222222"), anchor: "west", font: "Arial")
})
