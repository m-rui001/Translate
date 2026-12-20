#import "@preview/cetz:0.3.4": canvas, draw
#import "template.typ": *

#let _ftext(sz: 7pt) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
  set text(font: ("Noto Sans SC", "Times New Roman"), size: sz)
}

// ---------- 图 5.1 Advance HE 就业能力嵌入框架 ----------
#let fig51() = canvas({
  import draw: *
  let acc = rgb("#1f4e79")
  let pt(r, a) = (r * calc.cos(a), r * calc.sin(a))
  // 环带
  circle((0, 0), radius: 4.75, fill: luma(233), stroke: 0.6pt + luma(150))
  circle((0, 0), radius: 4.12, fill: white, stroke: 0.6pt + luma(150))
  circle((0, 0), radius: 3.32, fill: luma(242), stroke: 0.5pt + luma(165))
  circle((0, 0), radius: 2.92, fill: white, stroke: 0.5pt + luma(165))
  // 中心
  circle((0, 0), radius: 1.32, fill: acc, stroke: none)
  content((0, 0), text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt,
    weight: "bold", fill: white)[嵌入#linebreak()就业能力])
  // 外圈三大原则
  for (a, t) in ((140deg, "协　作"), (40deg, "包　容"), (270deg, "参　与")) {
    content(pt(4.44, a), text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt,
      weight: "bold", fill: rgb("#2a4a63"))[#t])
  }
  // 阶段环
  let stages = (
    (108deg, [1　界定定义]),
    (158deg, [2　审核与梳理]),
    (210deg, [3　优先行动]),
    (258deg, [4　衡量影响]),
  )
  for (a, t) in stages {
    content(pt(3.62, a), {
      _ftext(sz: 7.2pt)
      text(weight: "bold", fill: rgb("#2a4a63"), t)
    })
  }
  // 内环十项活动
  let items = (
    "课程设计", "教职员发展", "职业学习", "工作经验", "课外活动",
    "校友导师", "创业支持", "能力奖项", "技能审核", "发展规划",
  )
  for (i, t) in items.enumerate() {
    let a = 90deg - i * 36deg
    line(pt(1.44, a), pt(1.92, a), stroke: 0.6pt + luma(110))
    content(pt(2.36, a), {
      _ftext(sz: 6.1pt)
      t
    })
  }
})

// ---------- 图 6.1 利益相关者显著性模型 ----------
#let fig61() = grid(columns: (auto, 1fr), column-gutter: 1.4em,
  align: (center + horizon, left + horizon), {
  canvas({
    import draw: *
    let r = 2.15
    let cA = (-1.25, 1.35)
    let cB = (1.25, 1.35)
    let cC = (0, -1.25)
    circle(cA, radius: r, fill: none, stroke: 1.6pt + rgb("#2f6b9a"))
    circle(cB, radius: r, fill: none, stroke: 1.6pt + rgb("#4d8b55"))
    circle(cC, radius: r, fill: none, stroke: 1.6pt + rgb("#c07a2c"))
    let num(x, y, n) = content((x, y), text(font: ("Times New Roman", "Noto Sans SC"),
      size: 11pt, weight: "bold")[#n])
    num(-2.55, 2.45, 1)
    num(2.55, 2.45, 2)
    num(0, -3.05, 3)
    num(0, 2.0, 4)
    num(-1.25, -0.45, 5)
    num(1.25, -0.45, 6)
    num(0, 0.55, 7)
    num(3.35, -2.55, 8)
    content((-2.35, 3.55), text(font: ("Noto Sans SC", "Times New Roman"), size: 8.2pt,
      weight: "bold", fill: rgb("#2f6b9a"))[权力])
    content((2.35, 3.55), text(font: ("Noto Sans SC", "Times New Roman"), size: 8.2pt,
      weight: "bold", fill: rgb("#4d8b55"))[合法性])
    content((0, -3.75), text(font: ("Noto Sans SC", "Times New Roman"), size: 8.2pt,
      weight: "bold", fill: rgb("#c07a2c"))[紧迫性])
  })
}, {
  set par(first-line-indent: 0pt, leading: 0.75em, spacing: 0.35em)
  set text(size: 8.2pt)
  block(below: 0.3em, text(weight: "bold", fill: c-accent)[图例])
  for (n, t) in (
    (1, "休眠型：仅具备权力"),
    (2, "自主型：仅具备合法性"),
    (3, "要求型：仅具备紧迫性"),
    (4, "主导型：权力 + 合法性"),
    (5, "危险型：权力 + 紧迫性"),
    (6, "依附型：合法性 + 紧迫性"),
    (7, "确定型：三者兼备"),
    (8, "非利益相关者：三者皆无"),
  ) {
    grid(columns: (auto, 1fr), column-gutter: 0.4em,
      align: (left + top, left + top),
      text(weight: "bold")[#n], t)
  }
})

// ---------- 图 12.1 项目评估的重点 ----------
#let fig121() = {
  let acc = rgb("#2b2b2b")
  let light = rgb("#efefef")
  canvas({
    import draw: *
    let cols = (
      ([学生行为], ([考试参与], [VLE 使用模式], [在线监考相关问题], [答案提交])),
      ([学生情绪], ([问卷调查], [调查后两周], [成绩确认前], [访谈], [CDE 学生研究研究员])),
      ([学业成果], ([平均分数], [跨四个学年], [学位授予分布])),
      ([运营事项], ([考核选择], [考核违规], [后勤问题], [项目团队与评阅团队体验])),
    )
    let w = 2.55
    let gap = 0.16
    let h = 3.85
    for (i, item) in cols.enumerate() {
      let x = i * (w + gap)
      rect((x, 0), (x + w, h), fill: light, stroke: 0.5pt + luma(150))
      rect((x, h - 0.62), (x + w, h), fill: acc, stroke: none)
      content((x + w / 2, h - 0.31), text(font: ("Noto Sans SC", "Times New Roman"),
        size: 8.2pt, weight: "bold", fill: white, item.at(0)))
      let y = h - 1.0
      for b in item.at(1) {
        content((x + 0.12, y), {
          _ftext(sz: 6.3pt)
          [• #b]
        })
        y -= 0.42
      }
    }
    rect((0, -0.55), (4 * w + 3 * gap, -0.12), fill: acc, stroke: none)
    content((2 * w + 1.5 * gap, -0.335), text(font: ("Noto Sans SC", "Times New Roman"),
      size: 6.8pt, fill: white)[地点、项目、模块、性别、年龄、特殊安排与考试类型])
  })
}

// ---------- 图 15.1 MOOC 制作周期中的质量评估 ----------
#let fig151() = canvas({
  import draw: *
  let light = luma(226)
  let dark = luma(45)
  let box(x, y, w, h, label, sz: 10pt) = {
    rect((x, y), (x + w, y + h), radius: 0.12, fill: light, stroke: none)
    content((x + w / 2, y + h / 2), text(font: ("Times New Roman", "Noto Sans SC"),
      size: sz, fill: dark, label))
  }
  // 中心流程框
  box(2.2, 2.1, 1.95, 0.95, [1. 分析])
  box(5.1, 1.05, 1.95, 0.95, [2. 设计])
  box(3.65, -0.15, 1.95, 0.95, [3. 实施])
  box(0.0, 1.05, 1.95, 0.95, [4. 实现])
  box(2.35, 0.95, 1.75, 0.85, [5. 评估])
  box(0.0, 2.75, 1.95, 0.95, [应用])
  // 虚线箭头：应用→1，应用→4
  line((1.0, 2.75), (1.0, 2.0), stroke: (paint: dark, thickness: 1pt, dash: "dotted"),
    mark: (end: ">", fill: dark))
  line((1.95, 3.22), (2.2, 3.22), stroke: (paint: dark, thickness: 1pt, dash: "dotted"),
    mark: (end: ">", fill: dark))
  // 阶段间虚线箭头
  line((4.15, 2.85), (5.1, 2.55), stroke: (paint: dark, thickness: 1pt, dash: "dotted"),
    mark: (end: ">", fill: dark))
  line((6.08, 1.5), (5.95, 1.05), stroke: (paint: dark, thickness: 1pt, dash: "dotted"),
    mark: (end: ">", fill: dark))
  line((5.1, 0.55), (4.85, 0.35), stroke: (paint: dark, thickness: 1pt, dash: "dotted"),
    mark: (end: ">", fill: dark))
  line((3.65, 0.38), (2.6, 0.55), stroke: (paint: dark, thickness: 1pt, dash: "dotted"),
    mark: (end: ">", fill: dark))
  // 5 评估发出实线箭头
  line((4.1, 1.05), (4.1, 1.05), stroke: none)
  line((3.65, 1.38), (2.6, 1.38), stroke: (paint: dark, thickness: 1.2pt),
    mark: (end: ">", fill: dark))
  line((4.2, 1.2), (5.1, 1.4), stroke: (paint: dark, thickness: 1.2pt),
    mark: (end: ">", fill: dark))
  line((3.85, 1.8), (3.85, 2.1), stroke: (paint: dark, thickness: 1.2pt),
    mark: (end: ">", fill: dark))
  line((3.85, 0.95), (3.85, 0.8), stroke: (paint: dark, thickness: 1.2pt),
    mark: (end: ">", fill: dark))
  line((1.8, 1.4), (2.35, 1.6), stroke: (paint: luma(120), thickness: 1.1pt),
    mark: (end: ">", fill: luma(120)))
  // 图例
  rect((5.1, 3.15), (8.15, 3.95), radius: 0.12, fill: light, stroke: none)
  content((5.25, 3.63), text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt,
    weight: "bold", fill: dark)[↖ 阶段 1–5：#linebreak()MOOC 制作周期])
})

// ---------- 其他图在下方追加 ----------
