// 图 12.31  六足机器人俯视爆炸装配（原图 1358×877）
// 语义：浅灰底、自上方俯视的整机爆炸图：中央为银色机身与彩色电路板（绿/蓝/红），
//       六条腿的舵机、白色支架、轴承与螺钉沿六条放射方向依次排开。
#import "_kit.typ": *

#fig(1358, 877, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt)
  rect(0, 0, 1358, 877, fill: rgb("#f2f2f2"))
  let grey = rgb("#b6b8b7")
  let grey-d = rgb("#7f8281")
  let grey-l = rgb("#d9dbda")
  let blk = rgb("#1e1e1e")
  let blk-l = rgb("#343434")
  let gold = rgb("#bfa044")
  let green = rgb("#3aa850")
  let blue = rgb("#2c4f9c")
  let red = rgb("#c62828")
  let cyan = rgb("#9cc7c3")

  // 沿某个角度放置一组小元件（舵机、支架、圆盘、螺钉）
  let ray(ang_deg, r0, n) = {
    let a = ang_deg * 1deg
    let ca = calc.cos(a)
    let sa = calc.sin(a)
    for i in range(0, n) {
      let r = r0 + i * 56
      let x = 679 + r * ca
      let y = 438 + r * sa
      // 交替：黑色舵机 / 白色支架 / 银色圆盘
      let kind = calc.rem(i, 3)
      if kind == 0 {
        // 黑色舵机（小矩形）
        let w = 26
        let h = 20
        pl(((x - w, y - h), (x + w, y - h - 4), (x + w + 4, y + h), (x - w + 4, y + h + 4)),
           fill: blk, stroke: st(rgb("#0d0d0d"), 1.4pt), close: true)
        circle(x - 10, y - 6, 5, fill: blk-l, stroke: none)
      } else if kind == 1 {
        // 白色支架（带圆孔）
        pl(((x - 24, y - 22), (x + 22, y - 26), (x + 28, y + 18), (x - 18, y + 24)),
           fill: grey-l, stroke: st(grey-d, 1.3pt), close: true)
        circle(x + 4, y - 2, 9, fill: rgb("#f0f0f0"), stroke: st(grey-d, 1pt))
      } else {
        // 银色圆盘/轴承
        circle(x, y, 15, fill: rgb("#cfcfcf"), stroke: st(grey-d, 1.2pt))
        circle(x, y, 6, fill: rgb("#8a8a8a"), stroke: none)
      }
      // 小金色螺钉
      let ox = 18 * calc.sin(a)
      let oy = -18 * calc.cos(a)
      circle(x + ox, y + oy, 4, fill: gold, stroke: st(rgb("#7d6120"), 0.6pt))
    }
  }
  // 六条放射股（按原图大致角度：左上、上偏左、右上、右、左下、下偏右）
  ray(210, 190, 6)
  ray(270, 130, 4)
  ray(330, 190, 6)
  ray(35, 195, 6)
  ray(150, 190, 6)
  ray(70, 150, 4)

  // 中央机身（透明盖 + 绿色/蓝色/红色电路板）
  ellipse(679, 438, 150, 128, fill: rgb("#d9d9d6"), stroke: st(rgb("#a8aaa8"), 1.6pt))
  ellipse(679, 430, 126, 108, fill: rgb("#b8bab8"), stroke: st(rgb("#8f9291"), 1.4pt))
  // 绿色电路板
  pl(((586, 384), (704, 364), (758, 408), (650, 440)), fill: green, stroke: st(rgb("#1c6a32"), 1.2pt), close: true)
  rect(626, 386, 690, 418, fill: rgb("#2e7d3f"), stroke: st(rgb("#1c6a32"), 0.8pt))
  // 蓝色与红色小板
  pl(((650, 456), (748, 424), (778, 462), (690, 496)), fill: blue, stroke: st(rgb("#1c3060"), 1.2pt), close: true)
  rect(706, 446, 750, 474, fill: red, stroke: st(rgb("#5a1414"), 1pt))
  rect(600, 404, 640, 428, fill: rgb("#e6e6e6"), stroke: st(rgb("#999999"), 0.8pt))
  // 中央六角/方盒
  pl(((644, 430), (696, 418), (718, 448), (676, 476), (636, 462)), fill: rgb("#3a3a3a"), stroke: st(rgb("#111111"), 1.2pt), close: true)
  // 四周金色铜柱
  for i in range(0, 8) {
    let a = i * 45deg
    let x = 679 + 150 * calc.cos(a)
    let y = 438 + 122 * calc.sin(a)
    rect(x - 5, y - 14, x + 5, y + 14, fill: gold, stroke: st(rgb("#7d6120"), 0.9pt))
  }
  // 中心周围散射小银钉
  for i in range(0, 24) {
    let a = i * 15deg
    let x = 679 + 108 * calc.cos(a)
    let y = 438 + 88 * calc.sin(a)
    circle(x, y, 3.4, fill: rgb("#d0d0d0"), stroke: st(rgb("#7d7d7d"), 0.5pt))
  }
  // 图像外框
  rect(4, 4, 1354, 873, fill: none, stroke: st(rgb("#222222"), 2pt))
})
