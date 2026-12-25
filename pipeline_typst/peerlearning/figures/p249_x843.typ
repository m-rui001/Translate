// 原图 p249_x843.jpeg：PeerTeach“注意练习关卡”（标注导师使用焦点谈话动作）
#set page(width: 15cm, height: 15 * 315 / 680 * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, fill: black)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 315
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)

#let teal = rgb("#1fa396")
#let orange = rgb("#e8862e")
#let blue = rgb("#2a9fc4")
#let head = rgb("#f4cf4a")
#let speech = rgb("#d9d9d9")

// 卡通人物：tutor（橙裙）/ tutee（蓝衣）
#let person(x, y, body, dress: false) = {
  // 头部
  draw.circle(P(x, y), radius: 19 * u, fill: head, stroke: 1.1pt + black)
  // 眼睛与嘴
  draw.circle(P(x - 7, y - 4), radius: 3.2 * u, fill: white, stroke: 0.7pt + black)
  draw.circle(P(x + 7, y - 4), radius: 3.2 * u, fill: white, stroke: 0.7pt + black)
  draw.circle(P(x - 7, y - 4), radius: 1.4 * u, fill: black, stroke: none)
  draw.circle(P(x + 7, y - 4), radius: 1.4 * u, fill: black, stroke: none)
  draw.line(P(x - 4, y + 8), P(x + 4, y + 8), stroke: 0.9pt + black)
  // 身体
  if dress {
    draw.line(P(x - 10, y + 19), P(x - 28, y + 82), P(x + 28, y + 82), P(x + 10, y + 19), close: true, fill: body, stroke: black)
  } else {
    draw.rect(P(x - 17, y + 19), P(x + 17, y + 84), radius: 6 * u, fill: body, stroke: black)
  }
  // 手臂与腿
  draw.line(P(x - 15, y + 30), P(x - 36, y + 52), stroke: 1.4pt + black)
  draw.line(P(x + 15, y + 30), P(x + 36, y + 52), stroke: 1.4pt + black)
  draw.line(P(x - 8, y + 82), P(x - 8, y + 116), stroke: 1.6pt + black)
  draw.line(P(x + 8, y + 82), P(x + 8, y + 116), stroke: 1.6pt + black)
}

#let talk_btn(y, label, active: false) = {
  draw.rect(P(450, y), P(672, y + 22), fill: rgb("#3f8fd2"), stroke: 0.6pt + rgb("#22507a"))
  draw.content(P(462, y + 11), text(size: 7.2pt, fill: black, label), anchor: "west")
  draw.rect(P(660, y + 7), P(668, y + 15), fill: rgb("#e05a5a"), stroke: none)
}

#context canvas({
  // 页面背景与顶部青色标题栏
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(0, 0), P(W, 14), fill: teal, stroke: none)
  draw.content(P(8, 7), text(size: 7pt, fill: white, weight: "bold", "PeerTeach"), anchor: "west")

  // 左侧关卡场景框
  draw.rect(P(24, 22), P(436, 252), fill: white, stroke: 0.6pt + luma(180))
  draw.content(P(230, 33), text(size: 5.2pt, fill: black, "看到辅导者（穿橙色衣服）使用谈话动作时请标记。"), anchor: "center")

  // 场景上方的对话条（橙色 / 蓝色）
  draw.rect(P(40, 40), P(390, 54), fill: rgb("#e98a2e"), stroke: none)
  draw.content(P(46, 47), text(size: 5.2pt, fill: white, "Gomez 老师：这是 360°（指）……这是 90°（指）……这是直角。"), anchor: "west")
  draw.rect(P(62, 58), P(400, 72), fill: rgb("#c6dcec"), stroke: none)
  draw.content(P(68, 65), text(size: 5.2pt, fill: luma(50), "90° 加上多少能得到 360°？……两者相差多少？"), anchor: "west")
  draw.rect(P(40, 76), P(198, 90), fill: orange, stroke: none)
  draw.content(P(46, 83), text(size: 5.2pt, fill: white, "你打算怎么做？"), anchor: "west")

  // 白板与几何题
  draw.rect(P(112, 96), P(360, 224), fill: white, stroke: 0.8pt + black)
  draw.rect(P(112, 208), P(360, 224), fill: rgb("#f4f4f4"), stroke: 0.4pt + luma(180))
  // 角与射线
  draw.line(P(158, 120), P(158, 168), stroke: 0.9pt + black)
  draw.line(P(158, 168), P(206, 168), stroke: 0.9pt + black)
  draw.arc(P(158, 168), start: 0deg, stop: 90deg, radius: 20 * u, stroke: 0.7pt + black)
  draw.content(P(178, 150), text(size: 5pt, fill: rgb("#c0392b"), "90°"), anchor: "center")
  draw.content(P(140, 120), text(size: 5pt, fill: rgb("#c0392b"), "?"), anchor: "center")
  draw.content(P(192, 188), text(size: 7pt, fill: rgb("#c0392b"), "90° + ___° = 360°"), anchor: "center")
  draw.content(P(236, 206), text(size: 6.4pt, fill: rgb("#c0392b"), "C° = ___°"), anchor: "center")
  // 白板底部彩色小色块
  for (i, c) in (rgb("#e74c3c"), rgb("#f1c40f"), rgb("#2ecc71"), rgb("#3498db"), rgb("#9b59b6")).enumerate() {
    draw.rect(P(118 + i * 16, 214), P(131 + i * 16, 221), fill: c, stroke: none)
  }

  // 左侧导师（橙裙）与右侧受辅导者（蓝衣）
  person(82, 120, orange, dress: true)
  person(336, 128, blue, dress: false)

  // 右侧动作按钮列表
  let items = ("收集信息", "复述", "追问理由", "收集信息", "追问理由")
  for (i, t) in items.enumerate() { talk_btn(36 + i * 26, t) }
  draw.rect(P(450, 168), P(672, 252), fill: rgb("#b9d4ea"), stroke: 0.5pt + luma(170))

  // 底部播放进度条
  draw.rect(P(0, 264), P(W, 296), fill: rgb("#f7f7f7"), stroke: 0.4pt + luma(200))
  draw.circle(P(18, 280), radius: 10 * u, fill: orange, stroke: none)
  draw.line(P(15, 274), P(15, 286), P(25, 280), close: true, fill: white, stroke: none)
  draw.line(P(42, 280), P(228, 280), stroke: 6pt + rgb("#f6d55c"))
  for (i, x) in (66, 112, 150, 190).enumerate() {
    draw.circle(P(x, 280), radius: 6 * u, fill: rgb("#3f8fd2"), stroke: 1.5pt + white)
  }
  draw.circle(P(200, 280), radius: 9 * u, fill: rgb("#f6d55c"), stroke: none)

  // 底部三个黄色动作按钮
  let bottom = ("收集信息", "复述", "追问理由")
  for (i, t) in bottom.enumerate() {
    let x = 396 + i * 88
    draw.rect(P(x, 302), P(x + 84, 314), fill: rgb("#f6d55c"), stroke: 0.5pt + luma(140))
    draw.content(P(x + 42, 308), text(size: 6.2pt, fill: black, t), anchor: "center")
  }
  draw.rect(P(0, 296), P(W, H), fill: teal, stroke: none)
})
