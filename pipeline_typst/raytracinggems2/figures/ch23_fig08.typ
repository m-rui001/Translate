// ============================================================
// 图 23-8：四个单元向工作集中心（Center in WS）汇聚采样
//（849×440 像素）。2×2 淡绿单元；太阳图标与绿色 X 表示光源/中心，
// 箭头指向左下单元的 Center in WS。左侧花括号标注 Cell。
// ============================================================
#set page(width: 849pt, height: 440pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let cellc = rgb(214, 230, 200)
#let greenc = rgb(120, 180, 50)
#let dark = rgb(55, 68, 35)

#let sun(cx, cy, r, filled: false) = {
  if filled { draw.circle(P(cx, cy), radius: r, fill: dark, stroke: none) }
  else { draw.circle(P(cx, cy), radius: r, fill: none, stroke: 1.8pt + dark) }
  for k in range(8) {
    let a = k * 45deg
    let dx = calc.cos(a); let dy = calc.sin(a)
    draw.line(P(cx + dx * (r + 4), cy + dy * (r + 4)), P(cx + dx * (r + 10), cy + dy * (r + 10)), stroke: 1.8pt + dark)
  }
}
#let cross(cx, cy, s) = {
  draw.line(P(cx - s, cy - s), P(cx + s, cy + s), stroke: 4.5pt + greenc, line-cap: "square")
  draw.line(P(cx - s, cy + s), P(cx + s, cy - s), stroke: 4.5pt + greenc, line-cap: "square")
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 440), fill: white, stroke: none)

  // 2×2 单元
  let xs = (270, 465); let ys = (20, 200)
  for cx in xs {
    for cy in ys {
      draw.rect(P(cx, cy), P(cx + 188, cy + 178), fill: cellc, stroke: 2.5pt + white)
    }
  }

  // 太阳与 X
  sun(302, 88, 8, filled: false)
  cross(366, 106, 9)
  sun(446, 132, 16, filled: true)
  sun(628, 120, 8, filled: false)
  cross(546, 102, 9)
  sun(540, 252, 8, filled: false)
  cross(368, 300, 9)
  cross(568, 298, 9)

  // 中心标签
  draw.content(P(368, 324), anchor: "center", text(size: 15pt)[世界空间中的中心])

  // 指向中心点 (382, 268) 的箭头
  let target = P(382, 268)
  // 来自左上太阳
  draw.line(P(308, 100), target, stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  // 来自上方（顶边外）
  draw.line(P(382, 14), target, stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  // 来自中间太阳
  draw.line(P(452, 148), target, stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  // 来自右上太阳
  draw.line(P(620, 132), target, stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  // 来自右下太阳
  draw.line(P(610, 246), target, stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.6, fill: black))

  // 左侧花括号与 Cell 标签
  draw.content(P(250, 290), anchor: "center", text(font: "Times New Roman", size: 90pt)[}])
  draw.content(P(214, 290), anchor: "center", text(font: "Times New Roman", size: 15pt)[单元格])

  draw.line(P(14, 425), P(836, 425), stroke: 4pt + rgb(0, 71, 49))
})
