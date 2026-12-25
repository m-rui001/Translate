// 图 8.11  六足机器人整机（原图 1358×714）
// 语义：白底渲染图，白色机架 + 黑色舵机关节，六条腿向四周展开，红色数字 1–6 标注各腿，
//       左上有作者署名「BRYCE CRONIN / CC BY-NC-ND 4.0」。
#import "_kit.typ": *

#fig(1358, 714, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt)
  rect(0, 0, 1358, 714, fill: white)

  let bodyc = rgb("#dcdcdc")
  let body-d = rgb("#b8b8b8")
  let black = rgb("#161616")
  let gray = rgb("#8d8d8d")
  let gold = rgb("#c9a227")

  // 地面投影
  ellipse(650, 642, 520, 46, fill: rgb("#f1f1f1"))

  // 六条腿（用「大腿段 + 小腿段 + 足端」折线表示，左右各三）
  let leg = (pts, w) => {
    for i in range(0, pts.len() - 1) {
      let a = pts.at(i)
      let b = pts.at(i + 1)
      ln(a, b, stroke: st(bodyc, (w + 6) * 0.3pt))
      ln(a, b, stroke: st(black, w * 0.3pt))
    }
  }
  // 后左腿（标号 5）
  leg(((300, 330), (150, 250), (70, 380), (60, 500)), 26)
  // 后右腿（标号 2）
  leg(((1040, 330), (1200, 250), (1280, 380), (1290, 500)), 26)
  // 左中腿（标号 4）
  leg(((420, 260), (330, 140), (300, 260), (260, 400)), 26)
  // 右中腿（标号 3）
  leg(((940, 260), (1030, 140), (1060, 260), (1100, 390)), 26)
  // 前左腿（标号 6）
  leg(((470, 430), (300, 440), (180, 560), (120, 640)), 26)
  // 前右腿（标号 1）
  leg(((880, 430), (1050, 450), (1170, 570), (1230, 646)), 26)

  // 机架（六边形白板 + 圆顶）
  let frame = ((360, 300), (520, 232), (840, 232), (1000, 300), (1000, 396), (840, 470), (520, 470), (360, 396))
  pl(frame, fill: bodyc, stroke: st(body-d, 2pt), close: true)
  ellipse(680, 340, 236, 96, fill: rgb("#cfcfcf"), stroke: st(body-d, 2pt))
  ellipse(680, 322, 150, 56, fill: rgb("#e9e9e9"), stroke: st(body-d, 1.6pt))
  ellipse(680, 322, 100, 34, fill: rgb("#f8f8f8"), stroke: st(rgb("#cccccc"), 1pt))
  // 顶板细节（透明圆盘、螺钉）
  for i in range(0, 12) {
    let a = i * 30deg
    circle(680 + 128 * calc.cos(a), 322 + 44 * calc.sin(a), 7, fill: gray, stroke: none)
  }
  circle(680, 322, 22, fill: rgb("#bfbfbf"), stroke: st(rgb("#9a9a9a"), 1pt))

  // 各关节处的金色螺钉
  for (x, y) in ((330, 250), (300, 390), (1010, 250), (1040, 390), (440, 300), (900, 300), (420, 420), (920, 420), (200, 320), (1150, 320), (240, 540), (1110, 540)) {
    circle(x, y, 9, fill: gold, stroke: st(rgb("#7d6416"), 0.8pt))
  }
  // 足端（白块 + 金柱）
  for (x, y) in ((60, 500), (1290, 500), (260, 400), (1100, 390), (120, 640), (1230, 646)) {
    rect(x - 26, y - 10, x + 26, y + 18, fill: bodyc, stroke: st(body-d, 1.2pt), radius: 3pt)
    rect(x - 8, y + 18, x + 8, y + 42, fill: gold, stroke: st(rgb("#7d6416"), 0.6pt))
    rect(x - 22, y + 42, x + 22, y + 58, fill: rgb("#e2e2e2"), stroke: st(body-d, 1pt), radius: 2pt)
  }

  // 红色编号 1–6
  let nums = ((1230, 676, "1"), (1312, 476, "2"), (1052, 104, "3"), (452, 90, "4"), (46, 360, "5"), (246, 668, "6"))
  for (x, y, n) in nums {
    txt(x, y, n, size: 22pt, fill: rgb("#d81e2c"), font: "Arial")
  }
  // 作者署名
  txt(270, 200, [BRYCE CRONIN], size: 6.4pt, fill: rgb("#222222"), anchor: "west", font: "Arial")
  txt(270, 212, [CC BY-NC-ND 4.0], size: 6.4pt, fill: rgb("#222222"), anchor: "west", font: "Arial")
})
