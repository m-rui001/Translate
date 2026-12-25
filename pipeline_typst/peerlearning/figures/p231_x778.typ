// 原图 p231_x778.jpeg：学生视角下 Viewbrics 方法的形成性评价过程（五步蓝色流程图）
#set page(width: 12cm, height: 12 * 322 / 444 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9.6pt, fill: luma(35))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 444
#let H = 322
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)

#let fill-c = rgb("#bad1e5")
#let line-c = rgb("#7f9db9")
#let arrow-c = rgb("#8fb0cf")

// 五个步骤框：(y0, y1, 文本)
#let steps = (
    (0, 46, [1. 观看（视频增强的）量规]),
    (69, 114, [2. 练习技能]),
    (136, 182, [3. 评估自己的表现]),
    (203, 247, [4. 查看并分析 \ 教师与同伴的反馈]),
    (272, 316, [5. 确定（下一阶段）学习目标]),
  )

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 步骤框
  for (y0, y1, body) in steps {
    draw.rect(P(2, y0), P(356, y1), fill: fill-c, stroke: 1pt + line-c)
    draw.content(P(179, (y0 + y1) / 2), text(size: 10.4pt, fill: rgb("#22364a"), body), anchor: "center")
  }

  // 向下的短箭头
  for y in (47, 115, 183, 248) {
    draw.line(P(169, y), P(169, y + 20), stroke: 2.4pt + arrow-c, mark: (end: "stealth", scale: 1.0, fill: arrow-c))
  }

  // 右侧两条回流弧线（底部 → 第 1、2 步）
  draw.bezier(P(356, 296), P(383, 20), P(430, 286), P(444, 150), stroke: 2.8pt + arrow-c, mark: (end: "stealth", scale: 1.1, fill: arrow-c))
  draw.bezier(P(356, 286), P(384, 86), P(420, 280), P(438, 180), stroke: 2.8pt + arrow-c, mark: (end: "stealth", scale: 1.1, fill: arrow-c))
})
