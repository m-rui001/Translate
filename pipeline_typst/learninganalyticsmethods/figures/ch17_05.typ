// 原图：figures/ch17_05.png（748×415px）。论坛/消息线程示意图：
// 5 条彩色消息卡片（橙、蓝、绿、黄、桃），左侧两条粗黑折线 D1、D2 表示同一线程的回复引用关系。
// 文字逐字保留原图英文（发件人/收件人/时间/正文）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 748
#let H = 415
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 415 / 748 * 1cm, margin: 0pt, fill: white)

// 消息卡：(x0,y0,x1,y1, 填充色, 描边色, 抬头, 正文行数组)
#let cards = (
  (155, 4, 748, 86, "#f8d59a", "#e0a94e", "Carmen to Emma on Mar 22 14:15:25 EET 2020",
    ("Do you think there is a need for intervention when students face challenging learning tasks,", "or we should let them figure it out, and learn.")),
  (125, 86, 728, 158, "#a9bfe6", "#6f8fca", "Emma to Carmen on Mar 22 13:25:25 EET 2020",
    ("I guess there should be a balance, I mean we could give some cues, help, or", "support, but not offer answers.")),
  (125, 158, 748, 232, "#b6dba6", "#7db36a", "Vera to Carmen on Mar 22 18:19:25 EET 2020",
    ("I would wait for a while before giving this support !",)),
  (150, 238, 712, 306, "#f8d59a", "#e0a94e", "Carmen to Vera on Mar 23 8:15:25 EET 2020",
    ("How long into the project, after a week ?",)),
  (180, 314, 702, 402, "#f7c6a8", "#e07a4e", "Maya to Carmen on Mar 24 11:15:25 EET 2020",
    ("I think according to the project, you can wait until the first deadline is", "missed, then you can start offering help, so they can catch up.")),
)

#context canvas({
  BG(P, W, H)
  // 消息卡片
  for c in cards {
    let (x0, y0, x1, y1, fc, sc, head, lines) = c
    draw.rect(P(x0, y1), P(x1, y0), fill: rgb(fc), stroke: 0.9pt + rgb(sc), radius: 3 * u * 1cm)
    // 抬头：发件人–收件人正体 + 日期斜体
    let hx = x0 + 8
    let hy = y0 + 12
    let parts = head.split(" on ")
    let att = parts.at(0)
    let dat = parts.at(1)
    draw.content(P(hx, hy), text(font: "Arial", size: 8.3pt, fill: rgb("#1b1b1b"), weight: "bold")[#att], anchor: "west", padding: 0pt)
    draw.content(P(hx + measure(text(font: "Arial", size: 8.3pt, weight: "bold")[#att]).width / (u * 1cm) + 3, hy),
      text(font: "Arial", size: 8.3pt, fill: rgb("#1b1b1b"), style: "italic")[#dat], anchor: "west", padding: 0pt)
    // 正文
    for (i, ln) in lines.enumerate() {
      draw.content(P(hx, y0 + 34 + i * 20), text(font: "Arial", size: 8.6pt, fill: rgb("#1b1b1b"))[#ln], anchor: "west", padding: 0pt)
    }
  }
  // 左侧粗黑引用折线与箭头
  let st = 2.6pt + rgb("#111111")
  // D1：外层折线（指向第一条与第五条）
  draw.line(P(44, 16), P(155, 16), stroke: st, mark: (end: "stealth", fill: rgb("#111111"), scale: 0.8))
  draw.line(P(44, 16), P(44, 360), stroke: st)
  draw.line(P(44, 360), P(180, 360), stroke: st, mark: (end: "stealth", fill: rgb("#111111"), scale: 0.8))
  // D2：内层折线（指向第二条与第五条）
  draw.line(P(86, 76), P(125, 76), stroke: st, mark: (end: "stealth", fill: rgb("#111111"), scale: 0.8))
  draw.line(P(86, 76), P(86, 340), stroke: st)
  draw.line(P(86, 340), P(180, 340), stroke: st, mark: (end: "stealth", fill: rgb("#111111"), scale: 0.8))
  // D1、D2 标签
  draw.content(P(10, 206), text(font: "Arial", size: 8.2pt, fill: rgb("#111111"))[D1], padding: 0pt)
  draw.content(P(84, 206), text(font: "Arial", size: 8.2pt, fill: rgb("#111111"))[D2], padding: 0pt)
})
