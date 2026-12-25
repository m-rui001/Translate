// =====================================================================
// 图 9.3 —— 多种语言中表示树木片断的词汇之间的关系
// 原图：figures/9.3.png（758×556 px）
// 行为语言（英语、法语、荷兰语、德语、丹麦语），列为概念（tree / wood / 森林）。
// 青色折线边界标示一种语言中词汇与另一语言词汇的重叠范围。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.5
#let u = W / 758
#set page(width: W*1cm, height: 556 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let GY = rgb("#888888")
#let RD = rgb("#C00000")
#let CY = rgb("#00c8d8")

#let rows = (
  ("英语", ("tree", "wood", "森林")),
  ("法语", ("arbre", "bois", "森林")),
  ("荷兰语", ("boom", "hout", "bos  woud")),
  ("德语", ("baum", "holz", "wald")),
  ("丹麦语", ("træ", "", "skov")),
)

// 青色锯齿折线：经过一系列点
#let zig(points) = {
  for i in range(points.len() - 1) {
    let (x1, y1) = points.at(i)
    let (x2, y2) = points.at(i + 1)
    draw.line(P(x1, y1), P(x2, y2), stroke: 1.6pt + CY)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(758, 556), fill: white, stroke: none)
  let xcol = (180, 320, 490)
  let yrow = (120, 190, 260, 330, 400)
  // 列标题
  for (ci, t) in ("tree", "wood", "森林").enumerate() {
    draw.content(P(xcol.at(ci), 78), text(size: 11pt)[#t], anchor: "center")
  }
  // 行标题与单元格词汇
  for (ri, (lang, words)) in rows.enumerate() {
    let y = yrow.at(ri)
    draw.content(P(72, y), text(size: 11pt)[#lang], anchor: "center")
    for (ci, w) in words.enumerate() {
      if w != "" {
        if lang == "荷兰语" and ci == 2 {
          draw.content(P(448, y), text(size: 10pt, fill: RD)[bos], anchor: "center")
          draw.content(P(528, y), text(size: 10pt, fill: RD)[woud], anchor: "center")
        } else {
          draw.content(P(xcol.at(ci), y), text(size: 10pt, fill: RD)[#w], anchor: "center")
        }
      }
    }
  }
  // 行间水平灰线
  for y in (108, 160, 228, 298, 368, 438) {
    draw.line(P(20, y), P(735, y), stroke: 0.8pt + GY)
  }
  // 外框
  draw.line(P(20, 60), P(735, 60), stroke: 0.8pt + GY)
  draw.line(P(20, 60), P(20, 470), stroke: 0.8pt + GY)
  draw.line(P(735, 60), P(735, 470), stroke: 0.8pt + GY)
  // 列间青色锯齿边界
  zig(((225, 60), (210, 90), (230, 130), (208, 170), (226, 215), (206, 260), (224, 305), (208, 345), (226, 390), (210, 435), (220, 470)))
  zig(((400, 60), (384, 100), (404, 145), (382, 190), (402, 230), (384, 270), (402, 315), (384, 355), (402, 400), (386, 440), (398, 470)))
  // 荷兰语行中 bos 与 woud 之间的青色折线分支
  zig(((486, 232), (498, 243), (484, 254), (498, 266), (486, 278), (492, 298)))
  zig(((486, 232), (500, 222), (514, 232)))
})
