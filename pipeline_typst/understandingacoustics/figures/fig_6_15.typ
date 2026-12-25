// =====================================================================
// 图 6.15 —— 电容传声器（电容话筒）与前置放大器的连接电路
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_15.png（550×459 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 550
#let Hp = 459
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)

// 电阻锯齿
#let resistor(x, y0, y1) = {
  let n = 6
  let step = (y1 - y0) / (n * 2)
  let pts = (P(x, y0),)
  for i in range(0, n * 2) {
    let px = x + (if calc.rem(i, 2) == 0 { 12 } else { -12 })
    pts.push(P(px, y0 + (i + 1) * step))
  }
  draw.line(..pts, stroke: 0.9pt + ink)
}

// 电池（长短极板）
#let battery(x, ytop, ybot) = {
  let ys = (ytop + 20, ytop + 34, ytop + 48, ytop + 62)
  let ws = (26, 13, 26, 13)
  for i in range(0, 4) {
    draw.line(P(x - ws.at(i), ys.at(i)), P(x + ws.at(i), ys.at(i)), stroke: 1.2pt + ink)
  }
  draw.line(P(x, ytop), P(x, ys.at(0)), stroke: 0.9pt + ink)
  draw.line(P(x, ys.at(3)), P(x, ybot), stroke: 0.9pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ---------- 左侧：电容传声器极头剖面 ----------
  // 外框（U 形屏蔽外壳）
  draw.line(P(8, 8), P(8, 372), P(133, 372), P(133, 8), stroke: 1.0pt + ink)
  draw.line(P(22, 20), P(22, 300), P(120, 300), P(120, 20), stroke: 0.8pt + ink)
  // 振膜（左侧竖直薄板）
  draw.rect(P(40, 62), P(54, 300), stroke: 1.0pt + ink, fill: white)
  // 背极板（右侧长条）
  draw.rect(P(78, 48), P(120, 290), stroke: 1.0pt + ink, fill: white)
  // 极头引出电极（水平矩形穿过外壳右侧）
  draw.rect(P(52, 186), P(168, 222), stroke: 1.0pt + ink, fill: white)
  draw.line(P(110, 222), P(110, 246), stroke: 0.8pt + ink)

  // 传声器右侧输出线到放大器输入节点
  draw.line(P(168, 204), P(392, 204), stroke: 0.9pt + ink)

  // 偏置电阻（从节点向下）
  draw.line(P(270, 204), P(270, 250), stroke: 0.9pt + ink)
  resistor(270, 250, 330)
  draw.line(P(270, 330), P(270, 378), stroke: 0.9pt + ink)
  // 电池
  battery(270, 378, 438)
  draw.line(P(270, 438), P(270, 450), stroke: 0.9pt + ink)
  // 底部地线回路
  draw.line(P(270, 448), P(70, 448), P(70, 372), stroke: 0.9pt + ink)
  draw.line(P(432, 448), P(270, 448), stroke: 0.9pt + ink)
  // 放大器下面回接到偏置回路
  draw.line(P(432, 270), P(432, 448), stroke: 0.9pt + ink)

  // 耦合电容（两条竖直极板）
  draw.line(P(380, 168), P(380, 240), stroke: 1.3pt + ink)
  draw.line(P(398, 168), P(398, 240), stroke: 1.3pt + ink)
  draw.line(P(398, 204), P(452, 204), stroke: 0.9pt + ink)

  // 放大器（三角形）
  draw.line(P(452, 162), P(452, 246), P(520, 204), close: true, stroke: 1.1pt + ink, fill: white)
  // 输出线
  draw.line(P(520, 204), P(545, 204), stroke: 0.9pt + ink)
})
