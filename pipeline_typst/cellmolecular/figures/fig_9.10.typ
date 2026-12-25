// =====================================================================
// 图 9.10 -- 冈崎的 T4 噬菌体连接酶缺陷突变体实验
// 原图:figures/fig_9.10.png(822×633)
// 坐标图:野生型(橙线)迅速复制;连接酶缺陷突变体(红线)复制延迟、
// 环化延迟。底部给出推理文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 822
#let H = 633
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let org = rgb("#e8902a")
#let redc = rgb("#ee1111")

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 顶部标题 2 行
  draw.content(P(411, 28), text(size: 31pt, weight: "bold")[冈崎研究了生长缓慢的])
  draw.content(P(411, 68), text(size: 31pt, weight: "bold")[T4噬菌体的连接酶缺陷突变体：])

  // 坐标轴
  let ax = 165
  let ay = 410
  draw.line(P(ax, 125), P(ax, ay), stroke: (paint: black, thickness: 1.5pt), mark: (end: "stealth", scale: 0.6))
  draw.line(P(ax, ay), P(760, ay), stroke: (paint: black, thickness: 1.5pt), mark: (end: "stealth", scale: 0.6))

  // 轴标签
  draw.content(P(12, 245), anchor: "west", text(size: 26pt, weight: "bold")[\# of T4])
  draw.content(P(12, 285), anchor: "west", text(size: 26pt, weight: "bold")[噬菌体])
  draw.content(P(12, 380), anchor: "west", text(size: 21pt, weight: "bold")[时间])
  draw.content(P(12, 415), anchor: "west", text(size: 21pt, weight: "bold")[感染])
  draw.line(P(140, 440), P(140, 408), stroke: (paint: black, thickness: 2pt), mark: (end: "stealth", scale: 0.6))
  draw.content(P(320, 415), anchor: "west", text(size: 26pt, weight: "bold")[时间])

  // 野生型曲线(橙色,S 形快速增长)
  let wt = range(45).map(i => {
    let t = i / 44
    let x = 195 + t * 230
    let y = 400 - 115 / (1 + calc.exp(-9 * (t - 0.38)))
    (x, y)
  })
  for i in range(44) {
    draw.line(P(wt.at(i).at(0), wt.at(i).at(1)), P(wt.at(i + 1).at(0), wt.at(i + 1).at(1)),
      stroke: (paint: org, thickness: 3.2pt))
  }
  draw.content(P(280, 118), text(size: 20pt, weight: "bold")[野生型])

  // 突变体曲线(红色,缓慢增长)
  let mut = range(55).map(i => {
    let t = i / 54
    let x = 195 + t * 500
    let y = 400 - 100 / (1 + calc.exp(-4.2 * (t - 0.55)))
    (x, y)
  })
  for i in range(54) {
    draw.line(P(mut.at(i).at(0), mut.at(i).at(1)), P(mut.at(i + 1).at(0), mut.at(i + 1).at(1)),
      stroke: (paint: redc, thickness: 3.2pt))
  }
  draw.content(P(500, 100), text(size: 20pt, weight: "bold")[连接酶缺陷型])
  draw.content(P(500, 130), text(size: 20pt, weight: "bold")[突变体])

  // 右侧两条要点
  draw.content(P(555, 215), anchor: "west", text(size: 21pt, weight: "bold")[•显示延迟])
  draw.content(P(575, 245), anchor: "west", text(size: 21pt, weight: "bold")[环化])
  draw.content(P(555, 290), anchor: "west", text(size: 21pt, weight: "bold")[•显示速度更慢])
  draw.content(P(575, 320), anchor: "west", text(size: 21pt, weight: "bold")[复制])

  // 底部推理文字 3 行
  draw.content(P(100, 482), anchor: "north-west", text(size: 22pt, weight: "bold")[
    Perhaps, reasoned Okazaki, mutant phage
  ])
  draw.content(P(100, 515), anchor: "north-west", text(size: 22pt, weight: "bold")[
    would be slow to ligate fragments of DNA
  ])
  draw.content(P(100, 548), anchor: "north-west", text(size: 22pt, weight: "bold")[
    that were replicated in pieces...
  ])
})
