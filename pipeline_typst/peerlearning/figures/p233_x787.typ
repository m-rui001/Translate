// 原图 p233_x787.jpeg：Viewbrics 四级掌握描述选择弹窗
#set page(width: 14cm, height: 14 * 309 / 701 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 4.0pt, fill: luma(40))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 701
#let H = 309
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2e8ec4")

// 表情图标：在 (cx, cy) 画圆脸与表情（happy / neutral / sad）
#let face(cx, cy, kind) = {
  draw.circle(P(cx, cy), radius: 10 * u, fill: white, stroke: 1pt + luma(70))
  draw.circle(P(cx - 3.2, cy - 2.5), radius: 1.1 * u, fill: luma(50), stroke: none)
  draw.circle(P(cx + 3.2, cy - 2.5), radius: 1.1 * u, fill: luma(50), stroke: none)
  if kind == "happy" {
    draw.bezier(P(cx - 5, cy + 2), P(cx + 5, cy + 2), P(cx - 2.5, cy + 8), P(cx + 2.5, cy + 8), stroke: 1pt + luma(50))
  } else if kind == "neutral" {
    draw.line(P(cx - 4.5, cy + 4), P(cx + 4.5, cy + 4), stroke: 1pt + luma(50))
  } else {
    draw.bezier(P(cx - 5, cy + 6), P(cx + 5, cy + 6), P(cx - 2.5, cy + 1), P(cx + 2.5, cy + 1), stroke: 1pt + luma(50))
  }
}

// 带黄色高亮的文字行（整行按普通文字处理，高亮词单独着色）
#let hl(t) = text(fill: rgb("#b8a100"), t)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: luma(30), stroke: none)
  // 弹窗主体
  draw.rect(P(16, 3), P(687, 302), radius: 5 * u, fill: white, stroke: 1pt + luma(190))

  // 标题、副标题、按钮与关闭符号
  draw.content(P(40, 42), text(size: 6.4pt, weight: "bold", fill: blue, "选择并组织内容"), anchor: "west")
  draw.content(P(40, 55), text(size: 4.4pt, fill: luma(110), "拟订恰当的引言"), anchor: "west")
  draw.rect(P(610, 35), P(660, 49), radius: 2 * u, fill: blue, stroke: none)
  draw.circle(P(620, 42), radius: 4.6 * u, stroke: 0.9pt + white)
  draw.line(P(618.5, 40.2), P(622.5, 42), P(618.5, 43.8), close: true, fill: white, stroke: none)
  draw.content(P(636, 42), text(size: 4.4pt, fill: white, "示例"), anchor: "center")
  draw.content(P(672, 19), text(size: 5pt, fill: luma(80), "×"), anchor: "center")

  // 四列掌握描述
  let cols = (
    (x0: 40, x1: 190, fill: rgb("#bdbdbd"), face: "happy",
      lines: ("你很好地概述了主题，", "充分吸引了听众的注意。", "你清楚自己想表达什么；", "内容易懂、准确、简洁、", "有说服力且吸引人。")),
    (x0: 202, x1: 352, fill: rgb("#f0f0f0"), face: "happy",
      lines: ("你较为清楚地概述了主题，", "吸引了听众的注意。", "你对自己想表达什么有", "较清晰的认识：尽可能好", "地传达信息。")),
    (x0: 364, x1: 514, fill: rgb("#f0f0f0"), face: "neutral",
      lines: ("你对主题的概述一般，", "未能立即吸引听众的注意。", "你不太清楚自己想表达", "什么；目标模糊或部分", "难以实现。")),
    (x0: 522, x1: 672, fill: rgb("#f0f0f0"), face: "sad",
      lines: ("你的主题非常陈旧，", "缺乏新意，对听众而言", "没有多少新信息，", "不太有趣，且几乎不", "适合该场合。")),
  )
  for c in cols {
    draw.rect(P(c.x0, 82), P(c.x1, 215), fill: c.fill, stroke: none)
    face((c.x0 + c.x1) / 2, 72, c.face)
    for (i, ln) in c.lines.enumerate() {
      draw.content(P(c.x0 + 5, 104 + i * 9), text(size: 3.9pt, fill: luma(45), ln), anchor: "west")
    }
  }

  // 底部操作区
  draw.rect(P(16, 232), P(687, 253), fill: rgb("#fafafa"), stroke: none)
  draw.content(P(260, 244), text(size: 5pt, fill: luma(80), "取消"), anchor: "center")
  draw.rect(P(358, 234), P(505, 252), fill: rgb("#bdbdbd"), stroke: none)
  draw.content(P(431, 243), text(size: 5pt, fill: white, "保存"), anchor: "center")
})
