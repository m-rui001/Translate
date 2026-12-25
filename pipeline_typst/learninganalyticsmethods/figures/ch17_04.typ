// 原图：figures/ch17_04.png（915×310px）。R tibble 数据框打印截图：边文件的前 10 行。
// 列为 sender / receiver / timestamp / discussion_title / discussion_category，右侧带滚动指示三角。
// 以等宽字体矢量文本逐行重排，保留原图列对齐、类型行与分隔线。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 915
#let H = 310
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 310 / 915 * 1cm, margin: 0pt, fill: white)

#let MONO = "Consolas"
#let INK = rgb("#1a1a1a")

#context canvas({
  BG(P, W, H)
  // 顶部说明行（浅灰）
  draw.content(P(8, 5), text(font: "Arial", size: 6pt, fill: rgb("#8a8a8a"))[Description: df [2,529 × 10]], anchor: "north-west", padding: 0pt)
  // 列标题
  let hd = ((52, "sender", "l"), (140, "receiver", "l"), (225, "timestamp", "l"), (300, "discussion_title", "l"), (700, "discussion_category", "l"))
  for h in hd {
    let (x, name, _) = h
    draw.content(P(x, 20), text(font: MONO, size: 7.4pt, fill: INK, weight: "bold")[#name], anchor: "west", padding: 0pt)
  }
  // 类型行
  let tp = ((52, "<int>"), (140, "<int>"), (225, "<chr>"), (300, "<chr>"), (700, "<chr>"))
  for t in tp {
    draw.content(P(t.at(0), 31), text(font: MONO, size: 6.6pt, fill: rgb("#9a9a9a"))[#t.at(1)], anchor: "west", padding: 0pt)
  }
  draw.line(P(4, 44), P(895, 44), stroke: 0.6pt + rgb("#cfcfcf"))
  // 数据行：行号右对齐，其余列左对齐
  let data = (
    ("1", "360", "444", "4/4/13 16:32", "Most important change for your school or district?", "Group N"),
    ("2", "356", "444", "4/4/13 18:45", "Most important change for your school or district?", "Group D–L"),
    ("3", "356", "444", "4/4/13 18:47", "DLT Resources—Comments and Suggestions", "Group D–L"),
    ("4", "344", "444", "4/4/13 18:55", "Most important change for your school or district?", "Group O–T"),
    ("5", "392", "444", "4/4/13 19:13", "Most important change for your school or district?", "Group U–Z"),
    ("6", "219", "444", "4/4/13 19:16", "Most important change for your school or district?", "Group M"),
    ("7", "318", "444", "4/4/13 19:26", "Most important change for your school or district?", "Group M"),
    ("8", "4", "444", "4/4/13 19:44", "Most important change for your school or district?", "Group N"),
    ("9", "355", "356", "4/4/13 20:12", "DLT Resources—Comments and Suggestions", "Group D–L"),
    ("10", "355", "444", "4/4/13 20:13", "Most important change for your school or district?", "Group D–L"),
  )
  for (i, row) in data.enumerate() {
    let y = 60 + i * 20
    draw.content(P(14, y), text(font: MONO, size: 7.2pt, fill: INK)[#row.at(0)], anchor: "east", padding: 0pt)
    draw.content(P(52, y), text(font: MONO, size: 7.2pt, fill: INK)[#row.at(1)], anchor: "west", padding: 0pt)
    draw.content(P(140, y), text(font: MONO, size: 7.2pt, fill: INK)[#row.at(2)], anchor: "west", padding: 0pt)
    draw.content(P(225, y), text(font: MONO, size: 7.2pt, fill: INK)[#row.at(3)], anchor: "west", padding: 0pt)
    draw.content(P(300, y), text(font: MONO, size: 7.2pt, fill: INK)[#row.at(4)], anchor: "west", padding: 0pt)
    draw.content(P(700, y), text(font: MONO, size: 7.2pt, fill: INK)[#row.at(5)], anchor: "west", padding: 0pt)
  }
  // 右侧滚动指示三角
  draw.line(P(896, 27), P(903, 33), stroke: 1pt + rgb("#222222"))
  draw.line(P(903, 33), P(896, 39), stroke: 1pt + rgb("#222222"))
})
