// =====================================================================
// 图 5.4 —— 大肠杆菌调控网络
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.4.png（1280×720）
// 节点=调控因子/靶基因，红线=阻遏相互作用，蓝线=激活相互作用；
// 全局调控因子 CRP 与 FNR 已标出。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1280
#set page(width: W * 1cm, height: 720 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let pr(k) = calc.abs(calc.rem(calc.sin(k * 12.9898 + 9.1) * 43758.5453, 1.0))

#context canvas({
  draw.rect(P(0, 0), P(1280, 720), fill: white, stroke: none)

  // 生成 180 个节点的位置（围绕中央聚集，确定性）
  let nodes = ()
  for i in range(170) {
    let a = pr(i * 3 + 1) * 6.28318
    let r = 250 * calc.pow(pr(i * 7 + 2), 0.55)
    nodes.push((620 + r * calc.cos(a), 360 + r * 0.78 * calc.sin(a)))
  }
  nodes.push((300, 280))
  nodes.push((870, 250))
  nodes.push((480, 520))

  // 边：每个节点连到附近 2 个节点（红/蓝）
  let col_red = rgb(214, 39, 40, 55%)
  let col_blue = rgb(31, 119, 180, 55%)
  for i in range(nodes.len()) {
    let a = nodes.at(i)
    for j in range(1, 4) {
      let k = calc.rem(i * 7 + j * 13, nodes.len())
      let b = nodes.at(k)
      let d = calc.sqrt(calc.pow(a.at(0) - b.at(0), 2) + calc.pow(a.at(1) - b.at(1), 2))
      if d < 130 {
        let col = if calc.rem(i + j, 2) == 0 { col_red } else { col_blue }
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.45pt + col)
      }
    }
  }
  // 节点圆点
  for i in range(nodes.len()) {
    let a = nodes.at(i)
    draw.circle(P(a.at(0), a.at(1)), radius: 1.7pt, fill: rgb("#333333"), stroke: none)
  }
  // 高亮 CRP 与 FNR
  let crp = nodes.at(170)
  draw.circle(P(..crp), radius: 6pt, fill: rgb("#d62728"), stroke: 1pt + black)
  draw.content(P(crp.at(0) - 10, crp.at(1) + 22), text(size: 11pt, weight: "bold")[CRP], anchor: "center")
  let fnr = nodes.at(171)
  draw.circle(P(..fnr), radius: 5pt, fill: rgb("#1f77b4"), stroke: 1pt + black)
  draw.content(P(fnr.at(0) + 8, fnr.at(1) - 20), text(size: 11pt, weight: "bold")[FNR], anchor: "center")

  // 图例（左上）
  draw.line(P(40, 50), P(90, 50), stroke: 1pt + rgb("#d62728"))
  draw.content(P(100, 50), text(size: 10pt)[抑制], anchor: "west")
  draw.line(P(40, 76), P(90, 76), stroke: 1pt + rgb("#1f77b4"))
  draw.content(P(100, 76), text(size: 10pt)[激活], anchor: "west")
  draw.content(P(40, 106), text(size: 9pt)[节点：152 个调控因子，1033 个靶基因], anchor: "west")
  draw.content(P(40, 128), text(size: 9pt)[边：2487 条调控相互作用], anchor: "west")
})
