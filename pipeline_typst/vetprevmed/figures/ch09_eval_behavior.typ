// =====================================================================
// 图 ch09_eval_behavior —— 评估与改变行为：15 步流程图 + 三个阶段括号
// 原图：ch09_eval_behavior.png（1000 × 2260 px）
// 顶部/底部酒红渐变条，中央黄色圆角框，右侧三组深红括号与竖排阶段名
// =====================================================================
#set page(width: 12cm, height: 2260 / 1000 * 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 1000
#let P(x, y) = (x * u, -y * u)

// 配色
#let maroon = rgb("#a51b35")
#let maroon-dark = rgb("#7a0018")
#let yellow = rgb("#f0b81e")
#let title-gold = rgb("#f5d77a")
#let text-grey = rgb("#5c5c5c")

// 顶部渐变（酒红 → 白）与底部渐变（白 → 酒红）的色带
#let grad-top = ("#a51b35", "#ac2e46", "#b44157", "#bc5468", "#c36778", "#ca7a89", "#d28d9a", "#daa0ab", "#e1b3bc", "#e8c6cc", "#f0d9dd", "#f8ecee", "#ffffff")
#let grad-bot = ("#ffffff", "#f8ecee", "#f0d9dd", "#e8c6cc", "#e1b3bc", "#daa0ab", "#d28d9a", "#ca7a89", "#c36778", "#bc5468", "#b44157", "#ac2e46", "#a51b35")

// 黄色下箭头：从上一步下方指向下一步上方
#let down-arrow(y1, y2) = {
  draw.line(P(418, y1), P(418, y2), mark: (end: ">", fill: yellow, scale: 2.4), stroke: (paint: yellow, thickness: 3.0pt))
}

// 阶段括号（左侧竖线 + 上下短横）
#let bracket(x, y1, y2) = {
  draw.line(P(x + 34, y1), P(x, y1), P(x, y2), P(x + 34, y2), stroke: (paint: maroon-dark, thickness: 2.4pt))
}

// 把含 "#linebreak()" 占位符的字符串转成真正分行的文本
#let multi(s, size, fill, weight: "regular") = {
  let parts = s.split("#linebreak()")
  let c = [#parts.at(0)]
  for p in parts.slice(1) {
    c = [#c#linebreak()#p]
  }
  text(size: size, fill: fill, weight: weight)[#c]
}

// 竖排阶段文字（每字一行）
#let vlabel(x, y, chars) = {
  draw.content(P(x, y), anchor: "center", multi(chars, 11.5pt, maroon-dark, weight: "bold"))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 2260), fill: white, stroke: none)

  // 顶部渐变带（13 条）
  for i in range(13) {
    draw.rect(P(0, i * 14), P(1000, (i + 1) * 14), fill: rgb(grad-top.at(i)), stroke: none)
  }
  // 底部渐变带（13 条）
  for i in range(13) {
    draw.rect(P(0, 2090 + i * 14), P(1000, 2090 + (i + 1) * 14), fill: rgb(grad-bot.at(i)), stroke: none)
  }

  // 标题
  draw.content(P(500, 96), anchor: "center", text(size: 18pt, weight: "bold", fill: title-gold)[评估与改变行为])

  // 黄色圆角流程框
  draw.rect(P(104, 206), P(732, 2018), radius: 18 * u, fill: none, stroke: (paint: yellow, thickness: 2.4pt))

  // ============ 流程图 15 个步骤（文字 + 下箭头） ============
  // 各步文字中心 y 坐标与文字内容（以 #linebreak() 分行）
  let steps = (
    (302, "明确目标行为。"),
    (405, "前因是否为该行为的出现#linebreak()创造了条件?"),
    (505, "后果是否取决于该行为?#linebreak()二者是否具有功能关联?"),
    (635, "该后果是维持、增加还是#linebreak()减少该行为?"),
    (770, "它能否预测未来的行为?"),
    (880, "重新设计环境。"),
    (985, "确定替代行为。"),
    (1095, "制定训练计划。"),
    (1205, "考虑来访者的环境与技能。"),
    (1305, "用清晰、可观察的术语#linebreak()描述目标行为。"),
    (1460, "描述行为发生前出现的前因事件#linebreak()和存在的条件。"),
    (1577, "描述紧随行为之后的后果。"),
    (1690, "依次检查前因、行为与后果。"),
    (1805, "设计新的前因和/或后果,以教授#linebreak()新行为或改变现有行为。"),
    (1927, "评估结果。"),
  )
  for (i, (cy, s)) in steps.enumerate() {
    draw.content(P(418, cy), anchor: "center", multi(s, 9.4pt, text-grey))
  }
  // 相邻步骤之间的黄色箭头（用各步文字块上下缘位置）
  let arrow-pts = (
    (328, 382), (436, 480), (540, 606), (672, 744), (796, 860),
    (902, 962), (1008, 1070), (1122, 1180), (1230, 1280),
    (1362, 1432), (1500, 1552), (1604, 1664), (1718, 1776),
    (1860, 1902),
  )
  for (y1, y2) in arrow-pts {
    down-arrow(y1, y2)
  }

  // ============ 右侧三组括号与竖排阶段名 ============
  // 预测行为
  bracket(772, 262, 806)
  vlabel(840, 534, "预#linebreak()测#linebreak()行#linebreak()为")
  // 规划行为改变
  bracket(772, 858, 1280)
  vlabel(840, 1069, "规#linebreak()划#linebreak()行#linebreak()为#linebreak()改#linebreak()变")
  // 改变行为
  bracket(772, 1298, 2016)
  vlabel(840, 1657, "改#linebreak()变#linebreak()行#linebreak()为")
})
