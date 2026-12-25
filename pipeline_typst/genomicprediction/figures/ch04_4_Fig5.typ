// 图 4.5：含 5 个年份的时间序列交叉验证示意图
#import "../fig_common.typ": *
#let W = 921
#let H = 250
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 表头
  rect(P, 0, 5, 921, 38, fill: rgb("#e8e8e8"), stroke: black, w: 1pt)
  draw.content(P(58, 21), text(font: sans-font, size: 14pt, "年份"), anchor: "center", padding: 0pt)
  draw.content(P(300, 21), text(font: sans-font, size: 14pt, "训练（TRN）"), anchor: "center", padding: 0pt)
  draw.content(P(690, 21), text(font: sans-font, size: 14pt, "测试（TST）"), anchor: "center", padding: 0pt)
  let labs = ("第 1 年", "第 2 年", "第 3 年", "第 4 年", "第 5 年")
  let spans = ((130, 580, 580, 921, "TRN", "TST"), (130, 500, 500, 921, "TRN", "TST"), (130, 430, 430, 770, "TRN", "TST"), (130, 360, 360, 620, "TRN", "TST"), (130, 290, 290, 430, "TRN", "TST"))
  for i in range(5) {
    let y1 = 42 + i * 41
    let y2 = y1 + 38
    let (a1, b1, a2, b2, t1, t2) = spans.at(i)
    draw.content(P(58, (y1 + y2) / 2), text(font: sans-font, size: 12pt, labs.at(i)), anchor: "center", padding: 0pt)
    rect(P, a1, y1, b1, y2, fill: rgb("#d8d8d8"), stroke: black, w: 0.8pt)
    draw.content(P((a1 + b1) / 2, (y1 + y2) / 2), text(font: sans-font, size: 11pt, t1), anchor: "center", padding: 0pt)
    rect(P, a2, y1, b2, y2, fill: rgb("#f0d0a0"), stroke: black, w: 0.8pt)
    draw.content(P((a2 + b2) / 2, (y1 + y2) / 2), text(font: sans-font, size: 11pt, t2), anchor: "center", padding: 0pt)
  }
  // 竖直分界
  ln(P, 130, 5, 130, 250, w: 1pt)
})
