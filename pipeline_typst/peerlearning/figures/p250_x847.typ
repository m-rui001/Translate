// 原图 p250_x847.jpeg：PeerTeach“选择循证教学动作”练习关卡（卡通辅导对话界面）
#set page(width: 15cm, height: 15 * 427 / 680 * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, fill: black)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 427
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

// 蓝色对话气泡（含左上小尾巴）
#let say(x0, y0, x1, y1, lines, size: 8.2pt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 7 * u, fill: bubble, stroke: 1.4pt + luma(25))
  // 尾巴：三角指向人物
  draw.line(P(x1 - 26, y1 - 2), P(x1 - 8, y1 + 18), P(x1 - 6, y1 - 2), close: true, fill: bubble, stroke: 1.4pt + luma(25))
  draw.rect(P(x1 - 26, y1 - 4), P(x1 - 8, y1 + 1), fill: bubble, stroke: none)
  for (i, ln) in lines.enumerate() {
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 + (i - (lines.len() - 1) / 2) * 12), text(size: size, fill: black, weight: "bold", ln), anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f1e7d2"), stroke: none)
  // 顶部栏
  draw.rect(P(0, 0), P(W, 24), fill: teal, stroke: none)
  draw.content(P(8, 12), text(size: 8pt, fill: white, weight: "bold", "PeerTeach"), anchor: "west")

  // 任务说明（粗斜体）
  let prompt = (
    "今天你要在同一堂数学课上与另一位同学合作。",
    "全班一直在学习分配律……你要就下面的题目辅导",
    "同学：合并同类项。3x(10+x) − 3x",
  )
  for (i, ln) in prompt.enumerate() {
    draw.content(P(W / 2, 42 + i * 13), text(size: 8.2pt, weight: "bold", style: "italic", fill: black, ln), anchor: "center")
  }

  // 左侧三块对话气泡
  say(26, 92, 208, 152, ("那么你开始解题时", "是怎么做的？"))
  say(240, 90, 420, 140, ("哦，这道题很简单。", "我们先来说说", "分配律吧。"), size: 7.4pt)
  say(26, 178, 184, 252, ("你知道这道题", "怎么做吗？"))

  // 右侧白色空对话气泡
  draw.rect(P(446, 82), P(660, 142), radius: 12 * u, fill: white, stroke: 1.6pt + black)
  draw.line(P(482, 142), P(452, 176), P(510, 142), close: true, fill: white, stroke: 1.6pt + black)
  draw.rect(P(484, 139), P(508, 143), fill: white, stroke: none)

  // 白板
  draw.rect(P(234, 182), P(446, 330), fill: white, stroke: 1pt + luma(120))
  draw.rect(P(226, 330), P(454, 342), fill: rgb("#d9d9d9"), stroke: 0.8pt + luma(120))

  // 温度计（右侧）
  draw.line(P(606, 92), P(606, 320), stroke: 4pt + luma(30), line-cap: "round")
  draw.rect(P(594, 88), P(618, 100), radius: 5 * u, fill: luma(30), stroke: none)
  draw.circle(P(606, 330), radius: 20 * u, fill: rgb("#f5c9d6"), stroke: 1.2pt + black)
  // 脑回线条
  draw.circle(P(598, 326), radius: 6 * u, stroke: 0.8pt + rgb("#c0396a"))
  draw.circle(P(612, 332), radius: 5 * u, stroke: 0.8pt + rgb("#c0396a"))
  draw.line(P(600, 338), P(610, 342), stroke: 0.8pt + rgb("#c0396a"))
  // 刻度
  for i in range(0, 10) {
    let y = 300 - i * 21
    draw.line(P(590, y), P(600, y), stroke: 0.8pt + black)
    draw.content(P(578, y), text(size: 6pt, fill: black, str((i + 1) * 10)), anchor: "east")
  }
  draw.rect(P(603, 248), P(609, 308), fill: rgb("#e74c3c"), stroke: none)

  // 两个人物
  person(182, 242, orange, dress: true)
  person(506, 252, blue, dress: false)

  // 木地板
  draw.rect(P(0, 366), P(W, H), fill: rgb("#a9744d"), stroke: none)
  for i in range(0, 5) {
    draw.line(P(0, 370 + i * 12), P(W, 370 + i * 12), stroke: 0.6pt + rgb("#8a5c3a"))
  }

  // 底部角色标签与 Done 按钮
  draw.content(P(176, 392), text(size: 12pt, fill: black, weight: "bold", "你（辅导者）"), anchor: "center")
  draw.content(P(566, 386), text(size: 12pt, fill: black, weight: "bold", "受辅导者"), anchor: "center")
  draw.rect(P(252, 364), P(322, 398), fill: rgb("#e2703a"), stroke: 0.8pt + luma(120))
  draw.content(P(287, 381), text(size: 8pt, fill: black, "完成"), anchor: "center")
})
