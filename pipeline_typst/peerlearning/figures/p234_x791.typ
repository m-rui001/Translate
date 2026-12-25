// 原图 p234_x791.jpeg：Viewbrics 技能表现反馈轮盘与反馈摘要（UI 界面重绘）
#set page(width: 15cm, height: 15 * 579 / 680 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 5.6pt, fill: luma(45))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 579
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2e8ec4")

// 扇形环带（角度为屏幕坐标，0° 向右、顺时针增大）
#let sector(cx, cy, r0, r1, a0, a1, fill) = {
  let n = 8
  let pts = ()
  for i in range(0, n + 1) {
    let t = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r1 * calc.cos(t), cy + r1 * calc.sin(t)))
  }
  for i in range(0, n + 1) {
    let t = (a1 - (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r0 * calc.cos(t), cy + r0 * calc.sin(t)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

// 小表情圆脸
#let emoji(cx, cy, kind) = {
  draw.circle(P(cx, cy), radius: 8.5 * u, fill: rgb("#f2c230"), stroke: none)
  draw.circle(P(cx - 2.6, cy - 2), radius: 1 * u, fill: luma(40), stroke: none)
  draw.circle(P(cx + 2.6, cy - 2), radius: 1 * u, fill: luma(40), stroke: none)
  if kind == "happy" {
    draw.bezier(P(cx - 4, cy + 1), P(cx + 4, cy + 1), P(cx - 2, cy + 6), P(cx + 2, cy + 6), stroke: 1pt + luma(40))
  } else {
    draw.line(P(cx - 3.5, cy + 4), P(cx + 3.5, cy + 4), stroke: 1pt + luma(40))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部导航栏
  draw.rect(P(0, 0), P(W, 24), fill: blue, stroke: none)
  draw.content(P(6, 12), text(size: 7.4pt, fill: white, "< 仪表盘"), anchor: "west")
  draw.content(P(340, 12), text(size: 8.6pt, fill: white, "信息素养"), anchor: "center")
  for i in range(0, 3) { draw.line(P(656, 7 + i * 5), P(672, 7 + i * 5), stroke: 1.3pt + white) }

  // 标签页
  draw.rect(P(80, 56), P(643, 80), fill: white, stroke: 0.6pt + luma(190))
  draw.rect(P(80, 56), P(345, 80), fill: white, stroke: 0.6pt + luma(190))
  draw.content(P(86, 68), text(size: 6.6pt, weight: "bold", fill: luma(40), "总结"), anchor: "west")
  draw.content(P(362, 68), text(size: 6.4pt, weight: "bold", fill: luma(60), "建议与优点"), anchor: "west")

  // 轮盘
  let cx = 340; let cy = 200; let R0 = 45; let R1 = 69; let R2 = 96
  let outer = (
    rgb("#d9b44a"), rgb("#e2bd58"), rgb("#ef8ba6"), rgb("#ef8ba6"),
    rgb("#a6cfe8"), rgb("#a6cfe8"), rgb("#a6cfe8"), rgb("#a6cfe8"),
    rgb("#f3b79c"), rgb("#f3b79c"), rgb("#f3b79c"), rgb("#f3a98c"),
    rgb("#f2a07e"), rgb("#ddb24c"),
  )
  let inner = (
    rgb("#e03a4e"), rgb("#e03a4e"), rgb("#5491c6"), rgb("#5491c6"),
    rgb("#e03a4e"), rgb("#5491c6"), rgb("#5491c6"), rgb("#5491c6"),
    rgb("#5491c6"), rgb("#5491c6"), rgb("#7cbf4a"), rgb("#7cbf4a"),
    rgb("#6cb63f"), rgb("#e03a4e"),
  )
  let step = 360 / 14
  for i in range(0, 14) {
    let a0 = -90 + i * step
    sector(cx, cy, R1, R2, a0, a0 + step, outer.at(i))
    sector(cx, cy, R0, R1, a0, a0 + step, inner.at(i))
    draw.line(P(cx + R0 * calc.cos(a0 * 1deg), cy + R0 * calc.sin(a0 * 1deg)),
              P(cx + R2 * calc.cos(a0 * 1deg), cy + R2 * calc.sin(a0 * 1deg)), stroke: 0.8pt + white)
  }
  draw.circle(P(cx, cy), radius: R0 * u, fill: white, stroke: 0.6pt + luma(200))
  draw.circle(P(cx, cy), radius: R1 * u, fill: none, stroke: 0.6pt + white)
  draw.circle(P(cx, cy), radius: R2 * u, fill: none, stroke: 0.6pt + white)

  // 左侧标签与引线
  let left = (
    ("检索结果评分", 127, 13, rgb("#c9a43a")),
    ("保存信息", 155, 12, rgb("#d98c5f")),
    ("评价检索结果", 182, 11, rgb("#d98c5f")),
    ("高效检索", 210, 10, rgb("#d98c5f")),
    ("组合关键词", 238, 9, rgb("#d98c5f")),
    ("确定关键词", 266, 8, rgb("#d98c5f")),
  )
  for (t, y, idx, col) in left {
    draw.content(P(82, y), text(size: 5.4pt, fill: col, t), anchor: "east")
    draw.line(P(84, y), P(88, y), stroke: 0.5pt + col)
    let a = (-90 + (idx + 0.5) * step) * 1deg
    draw.line(P(88, y), P(cx + R2 * calc.cos(a), cy + R2 * calc.sin(a)), stroke: 0.5pt + col)
  }
  // 右侧标签与引线
  let right = (
    ("创建信息", 94, 0, rgb("#c9a43a")),
    ("呈现结果", 118, 1, rgb("#c9a43a")),
    ("反思过程", 143, 2, rgb("#e07a97")),
    ("评价成果", 175, 3, rgb("#e07a97")),
    ("设定任务目标", 210, 4, rgb("#4b94c7")),
    ("明确主题方向", 243, 5, rgb("#4b94c7")),
    ("界定主题范围", 276, 6, rgb("#4b94c7")),
    ("提出问题", 296, 7, rgb("#4b94c7")),
  )
  for (t, y, idx, col) in right {
    draw.content(P(513, y), text(size: 5.4pt, fill: col, t), anchor: "west")
    let a = (-90 + (idx + 0.5) * step) * 1deg
    draw.line(P(cx + R2 * calc.cos(a), cy + R2 * calc.sin(a)), P(510, y), stroke: 0.5pt + col)
  }

  // 反馈摘要卡片
  let cards = (
    (85, 361, "happy", ("做得好！你在“高效检索”上进步了。",)),
    (85, 407, "happy", ("做得好！你在“提出问题”上进步了。",)),
    (85, 451, "happy", ("做得好！你在“评价检索结果”", "上进步了。")),
    (365, 361, "neutral", ("你在“组合关键词”上退步了。",)),
    (365, 407, "neutral", ("你在“呈现结果”上退步了。",)),
    (365, 451, "neutral", ("你在“扫描检索结果”上退步了。",)),
  )
  for (x, y, kind, txt) in cards {
    draw.rect(P(x, y), P(x + 272, y + 37), radius: 3 * u, fill: rgb("#f2f2f2"), stroke: none)
    emoji(x + 21, y + 18.5, kind)
    let start = y + 18.5 - (txt.len() - 1) * 4.2
    for (i, ln) in txt.enumerate() {
      draw.content(P(x + 38, start + i * 8.4), text(size: 5.5pt, fill: luma(45), ln), anchor: "west")
    }
  }

  // 我的学习目标
  draw.content(P(85, 511), text(size: 7pt, weight: "bold", fill: rgb("#3a8f3a"), "我的学习目标"), anchor: "west")
  draw.rect(P(85, 528), P(638, 568), radius: 3 * u, fill: rgb("#f2f2f2"), stroke: none)
  // 靶心图标
  draw.circle(P(108, 548), radius: 11 * u, fill: rgb("#e03a4e"), stroke: none)
  draw.circle(P(108, 548), radius: 7 * u, fill: white, stroke: none)
  draw.circle(P(108, 548), radius: 4 * u, fill: rgb("#e03a4e"), stroke: none)
  draw.line(P(111, 545), P(121, 535), stroke: 1.6pt + rgb("#e03a4e"))
  draw.content(P(128, 548), text(size: 5.8pt, fill: luma(45), "更好地处理信息"), anchor: "west")
})
