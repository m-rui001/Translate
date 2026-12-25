// 图 9.2 统计规划自查清单（五个连续问题）
#set page(width: 14cm, height: 5.66cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1136
#let H = 459
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(4, 4), P(W - 4, H - 6), fill: white, stroke: 1.2pt + ink)
  // 左侧灰色行号条
  draw.rect(P(6, 6), P(56, H - 8), fill: luma(232), stroke: 1.2pt + ink)
  let items = (
    [实验设计是否能支撑因果推断，还是仅能描述相关关系？],
    [鉴于研究目的，样本量是否足够，且抽样是否具有代表性？],
    [项目可用的时间、经费与仪器资源是否满足计划的分析需求？],
    [数据是否满足所选统计模型对分布与独立性的假设？],
    [所收集的结构化数据中是否存在需要预先处理的偏差或缺失？],
  )
  for (i, it) in items.enumerate() {
    let y = 54 + i * 78
    draw.content(P(92, y), anchor: "west", text(size: 10pt, fill: ink)[#it])
    if i < 4 {
      draw.line(P(60, y + 40), P(W - 8, y + 40), stroke: 0.5pt + luma(200))
    }
  }
})
