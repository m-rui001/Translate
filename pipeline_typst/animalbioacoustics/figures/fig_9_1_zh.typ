// 图 9.1 数据分析前的自查清单（三项复选问题）
#set page(width: 14cm, height: 2.57cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1126
#let H = 207
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

// 复选框 + 文字
#let cbitem(x, y, txt) = {
  draw.rect(P(x, y - 11), P(x + 16, y + 5), fill: white, stroke: 1.4pt + ink)
  draw.line(P(x + 3, y - 3), P(x + 7, y + 2), P(x + 14, y - 9), stroke: 1.8pt + ink)
  draw.content(P(x + 26, y), anchor: "west", text(size: 10pt, fill: ink)[#txt])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(4, 4), P(W - 4, H - 6), fill: white, stroke: 1.2pt + ink)
  cbitem(26, 42, [该问题在以往的研究中是否已有成熟的研究设计与统计方法可循？])
  cbitem(26, 104, [分析性问题是否针对研究目标，并与数据类型、样本设计相匹配？])
  cbitem(26, 166, [是否存在会影响统计检验结果的数据异常或偏差，需要在分析前处理？])
})
