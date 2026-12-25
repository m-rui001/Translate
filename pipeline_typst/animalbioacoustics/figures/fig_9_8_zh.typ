// 图 9.8 探索性数据分析需求自查清单（描述/探索/可视化）
#set page(width: 14cm, height: 6.99cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1140
#let H = 569
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(4, 4), P(W - 4, H - 6), fill: white, stroke: 1.2pt + ink)
  // 复选 + 英文问题
  draw.rect(P(24, 44), P(44, 62), fill: white, stroke: 1.4pt + ink)
  draw.line(P(27, 52), P(32, 58), P(41, 44), stroke: 1.8pt + ink)
  draw.content(P(58, 44), anchor: "west", text(size: 9.4pt, fill: ink)[是否需要对单个变量进行描述、探索和可视化，用于])
  draw.content(P(58, 76), anchor: "west", text(size: 9.4pt, fill: ink)[回答主要研究问题，或检查数据质量及假设（针对推断性、])
  draw.content(P(58, 108), anchor: "west", text(size: 9.4pt, fill: ink)[解释性或预测性研究拟采用的分析）？])
  // 英文回答
  draw.content(P(140, 174), anchor: "west", text(size: 9.4pt, fill: ink)[答案始终是“是”。数据总需检查质量与属性；])
  draw.content(P(140, 210), anchor: "west", text(size: 9.4pt, fill: ink)[若研究问题涉及推断或经验模型，还必须检验])
  draw.content(P(140, 246), anchor: "west", text(size: 9.4pt, fill: ink)[假设的有效性（见 9.3.3 与 9.4 节）！])
  // 中文子问题
  draw.content(P(140, 340), anchor: "west", text(size: 10pt, fill: ink)[我拥有哪些类型的变量？研究问题涉及单个变量还是多个变量？])
  draw.content(P(120, 396), anchor: "west", text(size: 10pt, fill: ink)[如果是多个变量，])
  draw.content(P(420, 442), anchor: "west", text(size: 10pt, fill: ink)[是否有大量变量需要降维、探索其关联，])
  draw.content(P(420, 486), anchor: "west", text(size: 10pt, fill: ink)[或研究以其为特征的群体的聚类或分类？])
})
