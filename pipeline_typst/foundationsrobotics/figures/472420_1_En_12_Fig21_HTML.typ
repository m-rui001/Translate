// 图 12.21  六足机器人腿部机构特写（原图 886×886）
// 语义：白底正视特写：左右两条腿的灰色 3D 打印支架与黑色舵机，关节用青绿色螺钉连接，
//       底部可见白色/绿色足垫；整体左右对称。
#import "_kit.typ": *

#fig(886, 886, wcm: 11.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt)
  rect(0, 0, 886, 886, fill: white)
  let grey = rgb("#b9b9b9")
  let grey-d = rgb("#7d7d7d")
  let grey-l = rgb("#dedede")
  let black = rgb("#1c1c1c")
  let teal = rgb("#4aa6a0")
  let green = rgb("#7cae4a")

  ellipse(443, 846, 320, 24, fill: rgb("#f2f2f2"))

  // 左右对称绘制：side = -1 左，+1 右（以 x=443 为轴）
  let leg(side) = {
    let fx(x) = 443 + side * x
    // 上臂（从中心向外上）
    let A = (fx(56), 360)
    let B = (fx(180), 250)
    let C = (fx(280), 360)
    // 下臂（向下外展）
    let D = (fx(250), 560)
    let E = (fx(250), 720)
    // 上臂
    ln(A, B, stroke: st(grey-d, 84 * h.u))
    ln(A, B, stroke: st(grey, 76 * h.u))
    // 关节黑舵机
    for (x, y) in (A, B, C) {
      circle(x, y, 44, fill: black, stroke: st(rgb("#0d0d0d"), 3pt))
      circle(x, y, 18, fill: grey-l, stroke: st(grey-d, 2pt))
    }
    // 灰色短臂 B→C
    ln(B, C, stroke: st(grey-d, 74 * h.u))
    ln(B, C, stroke: st(grey, 66 * h.u))
    // 下臂 C→D→E
    ln(C, D, stroke: st(grey-d, 72 * h.u))
    ln(C, D, stroke: st(grey, 64 * h.u))
    ln(D, E, stroke: st(grey-d, 62 * h.u))
    ln(D, E, stroke: st(grey, 54 * h.u))
    circle(D.at(0), D.at(1), 40, fill: black, stroke: st(rgb("#0d0d0d"), 3pt))
    circle(D.at(0), D.at(1), 16, fill: grey-l, stroke: st(grey-d, 2pt))
    // 足垫（白板 + 绿层 + 金柱）
    for k in range(0, 3) {
      ln((E.at(0) - 36, E.at(1) + 24 + k * 20), (E.at(0) + 36, E.at(1) + 24 + k * 20), stroke: st(if calc.rem(k, 2) == 0 { teal } else { grey-l }, 9pt))
    }
    // 青绿螺钉
    for (x, y) in ((fx(128), 286), (fx(150), 300), (fx(110), 310), (fx(298), 430), (fx(300), 460), (fx(274), 400)) {
      circle(x, y, 8, fill: teal, stroke: st(rgb("#1f6f6a"), 1pt))
    }
    // 关节细节线
    circle(C.at(0), C.at(1), 54, fill: none, stroke: st(grey-d, 2pt))
  }
  leg(-1)
  leg(1)

  // 中央机身连接块（遮挡在两侧腿之间）
  ellipse(443, 372, 110, 96, fill: grey-l, stroke: st(grey-d, 2.4pt))
  ellipse(443, 350, 74, 58, fill: rgb("#efefef"), stroke: st(grey-d, 1.8pt))
  circle(443, 372, 28, fill: grey, stroke: st(grey-d, 2pt))
  // 中央螺钉
  for (x, y) in ((405, 330), (481, 330), (405, 408), (481, 408), (443, 300), (443, 440)) {
    circle(x, y, 7, fill: teal, stroke: st(rgb("#1f6f6a"), 0.8pt))
  }
  // 顶部白色接线小盒
  rect(360, 150, 526, 208, fill: rgb("#ececec"), stroke: st(grey-d, 2pt), radius: 10pt)
  rect(398, 164, 488, 194, fill: rgb("#d9d9d9"), stroke: st(grey-d, 1.2pt), radius: 6pt)
})
