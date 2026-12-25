// 原图 p257_x872.jpeg：PeerTeach 示例教学情境（青蛙分组）与所选动作频率（干预前）
#set page(width: 15cm, height: 15 * 348 / 680 * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, fill: black)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 348
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)

#let teal = rgb("#1fa396")
#let orange = rgb("#e8862e")
#let blue = rgb("#2a9fc4")
#let head = rgb("#f4cf4a")
#let bubble = rgb("#4a9ad4")

#let person(x, y, body, dress: false) = {
  draw.circle(P(x, y), radius: 24 * u, fill: head, stroke: 1.3pt + black)
  draw.circle(P(x - 9, y - 5), radius: 4 * u, fill: white, stroke: 0.8pt + black)
  draw.circle(P(x + 9, y - 5), radius: 4 * u, fill: white, stroke: 0.8pt + black)
  draw.circle(P(x - 9, y - 5), radius: 1.7 * u, fill: black, stroke: none)
  draw.circle(P(x + 9, y - 5), radius: 1.7 * u, fill: black, stroke: none)
  draw.line(P(x - 5, y + 10), P(x + 5, y + 10), stroke: 1pt + black)
  if dress {
    draw.line(P(x - 12, y + 24), P(x - 36, y + 104), P(x + 36, y + 104), P(x + 12, y + 24), close: true, fill: body, stroke: black)
  } else {
    draw.rect(P(x - 23, y + 24), P(x + 23, y + 108), radius: 8 * u, fill: body, stroke: black)
  }
  draw.line(P(x - 20, y + 38), P(x - 44, y + 66), stroke: 1.8pt + black)
  draw.line(P(x + 20, y + 38), P(x + 44, y + 66), stroke: 1.8pt + black)
  draw.line(P(x - 11, y + 104), P(x - 11, y + 148), stroke: 2pt + black)
  draw.line(P(x + 11, y + 104), P(x + 11, y + 148), stroke: 2pt + black)
}

#let say(x0, y0, x1, y1, lines, size: 7.6pt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 5 * u, fill: bubble, stroke: 1.2pt + luma(25))
  draw.line(P(x1 - 24, y1 - 2), P(x1 - 8, y1 + 16), P(x1 - 6, y1 - 2), close: true, fill: bubble, stroke: 1.2pt + luma(25))
  draw.rect(P(x1 - 24, y1 - 4), P(x1 - 8, y1 + 1), fill: bubble, stroke: none)
  for (i, ln) in lines.enumerate() {
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 + (i - (lines.len() - 1) / 2) * 11), text(size: size, fill: black, weight: "bold", ln), anchor: "center")
  }
}

// 橙色百分比圆标
#let pct(x, y, v) = {
  draw.circle(P(x, y), radius: 18 * u, fill: rgb("#f08a3c"), stroke: 0.6pt + rgb("#c05a1e"))
  draw.content(P(x, y), text(size: 8.4pt, weight: "bold", fill: white, v), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f1e7d2"), stroke: none)
  draw.rect(P(0, 0), P(W, 18), fill: teal, stroke: none)
  draw.content(P(8, 9), text(size: 8pt, fill: white, weight: "bold", "PeerTeach"), anchor: "west")

  // 顶部标题
  draw.content(P(W / 2, 30), text(size: 9.5pt, weight: "bold", style: "italic", fill: black, "你们一起画了 25 只青蛙。然后另一个学生"), anchor: "center")
  draw.content(P(W / 2, 49), text(size: 9.5pt, weight: "bold", style: "italic", fill: black, "开始把它们每 6 只分成一组。"), anchor: "center")

  // 蓝色对话气泡
  say(84, 68, 294, 122, ("你的组里不应该有 6 只青蛙。", "每组应该有 4 只青蛙，", "因为 4 只青蛙乘 5 个孩子", "等于 25，根本没有 6。"), size: 6.4pt)
  say(300, 66, 438, 104, ("你为什么每组", "放 6 只青蛙？"), size: 7.2pt)
  say(64, 150, 204, 230, ("这不是分青蛙的", "最佳方法。", "要我教你", "更好的方法吗？"), size: 6.6pt)

  // 右侧空白气泡
  draw.rect(P(438, 66), P(572, 118), radius: 12 * u, fill: white, stroke: 1.6pt + black)
  draw.line(P(466, 118), P(440, 150), P(492, 118), close: true, fill: white, stroke: 1.6pt + black)
  draw.rect(P(468, 115), P(490, 119), fill: white, stroke: none)

  // 百分比标注
  pct(84, 136, "44%")
  pct(332, 128, "25%")
  pct(56, 260, "31%")

  // 中间纸张：应用题文字与青蛙分组示意
  draw.rect(P(248, 148), P(426, 316), fill: white, stroke: 0.8pt + luma(130))
  draw.rect(P(242, 316), P(432, 326), fill: rgb("#d9d9d9"), stroke: 0.6pt + luma(120))
  let problem = (
    "Bradley 老师有 23 只青蛙，但他想把",
    "它们全部分给孩子们。如果他有 5 个孩子，",
    "并且想给每个孩子同样多的青蛙，那么",
    "每个孩子应该得到几只？",
    "会有剩下的青蛙吗？",
  )
  for (i, ln) in problem.enumerate() {
    draw.content(P(336, 164 + i * 11), text(size: 5.6pt, fill: luma(30), ln), anchor: "center")
  }
  // 两圈青蛙叉号与散落叉号
  draw.circle(P(296, 260), radius: 27 * u, stroke: 1.2pt + rgb("#3b5bdb"))
  draw.circle(P(360, 262), radius: 27 * u, stroke: 1.2pt + rgb("#3b5bdb"))
  for (i, pos) in ((0, (280, 252)), (1, (300, 262)), (2, (288, 276)), (3, (312, 248)), (4, (310, 280))).enumerate() {
    draw.content(P(pos.at(1).at(0), pos.at(1).at(1)), text(size: 6.4pt, fill: rgb("#3b5bdb"), "✕"), anchor: "center")
  }
  for (i, pos) in ((0, (346, 254)), (1, (368, 264)), (2, (356, 276)), (3, (378, 250)), (4, (340, 278))).enumerate() {
    draw.content(P(pos.at(1).at(0), pos.at(1).at(1)), text(size: 6.4pt, fill: rgb("#3b5bdb"), "✕"), anchor: "center")
  }
  for i in range(0, 9) {
    draw.content(P(264 + calc.rem(i, 5) * 12, 290 + (i - calc.rem(i, 5)) * 3), text(size: 6pt, fill: rgb("#3b5bdb"), "✕"), anchor: "center")
  }

  // 温度计（右侧）
  draw.line(P(604, 74), P(604, 288), stroke: 4pt + luma(30), line-cap: "round")
  draw.rect(P(592, 70), P(616, 82), radius: 5 * u, fill: luma(30), stroke: none)
  draw.circle(P(604, 296), radius: 20 * u, fill: rgb("#f5c9d6"), stroke: 1.2pt + black)
  draw.circle(P(596, 292), radius: 6 * u, stroke: 0.8pt + rgb("#c0396a"))
  draw.circle(P(610, 298), radius: 5 * u, stroke: 0.8pt + rgb("#c0396a"))
  draw.line(P(598, 304), P(608, 308), stroke: 0.8pt + rgb("#c0396a"))
  for i in range(0, 10) {
    let y = 266 - i * 20
    draw.line(P(588, y), P(598, y), stroke: 0.8pt + black)
    draw.content(P(576, y), text(size: 6pt, fill: black, str((i + 1) * 10)), anchor: "east")
  }
  draw.rect(P(601, 212), P(607, 272), fill: rgb("#e74c3c"), stroke: none)

  // 两个人物
  person(220, 200, orange, dress: true)
  person(506, 214, blue, dress: false)

  // 木地板
  draw.rect(P(0, 320), P(W, H), fill: rgb("#a9744d"), stroke: none)
  for i in range(0, 4) {
    draw.line(P(0, 324 + i * 10), P(W, 324 + i * 10), stroke: 0.6pt + rgb("#8a5c3a"))
  }
  draw.content(P(214, 340), text(size: 10pt, fill: black, weight: "bold", "你（辅导者）"), anchor: "center")
  draw.content(P(564, 336), text(size: 10pt, fill: black, weight: "bold", "受辅导者"), anchor: "center")
})
