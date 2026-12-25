// 图 12.20  灰色六足机器人整机（原图 1063×606）
// 语义：白底俯视渲染：灰色 3D 打印支架 + 黑色舵机，六条腿对称展开，关节处为青绿色螺钉。
#import "_kit.typ": *

#fig(1063, 606, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt)
  rect(0, 0, 1063, 606, fill: white)
  let grey = rgb("#9b9b9b")
  let grey-d = rgb("#6f6f6f")
  let grey-l = rgb("#c6c6c6")
  let black = rgb("#1a1a1a")
  let teal = rgb("#3aa8a0")

  ellipse(520, 548, 420, 34, fill: rgb("#f1f1f1"))

  // 六条腿：每条由两段灰支架 + 关节黑舵机构成
  let leg(pts, bw: 28) = {
    for i in range(0, pts.len() - 1) {
      let a = pts.at(i)
      let b = pts.at(i + 1)
      ln(a, b, stroke: st(grey-d, (bw + 6) * h.u))
      ln(a, b, stroke: st(grey, bw * h.u))
      circle(a.at(0), a.at(1), bw * 0.62, fill: black, stroke: st(rgb("#0d0d0d"), 1.6pt))
      circle(b.at(0), b.at(1), bw * 0.62, fill: black, stroke: st(rgb("#0d0d0d"), 1.6pt))
      circle(a.at(0), a.at(1), bw * 0.30, fill: grey-l, stroke: st(grey-d, 1.2pt))
      circle(b.at(0), b.at(1), bw * 0.30, fill: grey-l, stroke: st(grey-d, 1.2pt))
      // 青绿色螺钉
      circle(a.at(0) + 12, a.at(1) + 8, 4, fill: teal, stroke: st(rgb("#1f6f6a"), 0.6pt))
      circle(b.at(0) - 10, b.at(1) - 8, 4, fill: teal, stroke: st(rgb("#1f6f6a"), 0.6pt))
    }
  }
  // 六条腿（左右各三）
  leg(((250, 250), (110, 200), (50, 300), (70, 400)))
  leg(((790, 250), (930, 200), (990, 300), (970, 400)))
  leg(((330, 200), (250, 90), (190, 180), (170, 320)))
  leg(((710, 200), (790, 90), (850, 180), (870, 320)))
  leg(((350, 370), (210, 400), (150, 470), (120, 530)))
  leg(((690, 370), (830, 400), (890, 470), (920, 530)))

  // 足端
  for (x, y) in ((70, 400), (970, 400), (170, 320), (870, 320), (120, 530), (920, 530)) {
    rect(x - 26, y - 8, x + 26, y + 14, fill: grey, stroke: st(grey-d, 1.4pt), radius: 3pt)
    rect(x - 7, y + 14, x + 7, y + 32, fill: grey-l, stroke: st(grey-d, 0.8pt))
    rect(x - 22, y + 32, x + 22, y + 46, fill: grey-l, stroke: st(grey-d, 1pt), radius: 2pt)
  }

  // 机身
  let frame = ((300, 250), (430, 210), (640, 210), (770, 250), (770, 350), (640, 400), (430, 400), (300, 350))
  pl(frame, fill: grey, stroke: st(grey-d, 2pt), close: true)
  ellipse(535, 300, 190, 82, fill: grey-l, stroke: st(grey-d, 1.8pt))
  ellipse(535, 284, 146, 62, fill: rgb("#dedede"), stroke: st(grey-d, 1.4pt))
  ellipse(535, 274, 100, 40, fill: rgb("#efefef"), stroke: st(grey-d, 1.1pt))
  // 螺钉
  for i in range(0, 10) {
    let a = i * 36deg
    circle(535 + 126 * calc.cos(a), 284 + 44 * calc.sin(a), 6, fill: teal, stroke: st(rgb("#1f6f6a"), 0.6pt))
  }
  for (x, y) in ((350, 280), (720, 280), (370, 360), (700, 360), (535, 340)) {
    circle(x, y, 7, fill: teal, stroke: st(rgb("#1f6f6a"), 0.7pt))
  }
})
