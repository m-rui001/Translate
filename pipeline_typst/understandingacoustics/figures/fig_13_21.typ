// 图 13.21：矩形波导的三维坐标与尺寸（L_x、L_y、传播轴 z，波导右侧以波浪线截断）
#set page(width: 14cm, height: 5.53cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 16pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 952
#let H = 376
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴（虚线）
  let dash = (paint: ink, thickness: 1.2pt, dash: (6pt, 4pt))
  draw.line(P(285, 300), P(285, 22), stroke: dash)
  draw.line(P(285, 22), P(277, 40), stroke: 1.6pt + ink)
  draw.line(P(285, 22), P(293, 40), stroke: 1.6pt + ink)
  draw.line(P(285, 300), P(12, 420), stroke: dash)
  draw.line(P(12, 420), P(30, 408), stroke: 1.6pt + ink)
  draw.line(P(12, 420), P(26, 426), stroke: 1.6pt + ink)
  draw.line(P(770, 238), P(922, 238), stroke: dash)
  draw.line(P(922, 238), P(904, 231), stroke: 1.6pt + ink)
  draw.line(P(922, 238), P(904, 245), stroke: 1.6pt + ink)

  // 波导实体（长方体投影 + 内部棱线）
  // 左端面
  draw.line(P(140, 130), P(140, 300), P(285, 300), stroke: 1.8pt + ink)
  draw.line(P(140, 130), P(285, 95), P(285, 300), stroke: 1.8pt + ink)
  // 顶面与底面长边
  draw.line(P(285, 95), P(770, 95), stroke: 1.8pt + ink)
  draw.line(P(140, 130), P(610, 130), stroke: 1.8pt + ink)
  draw.line(P(140, 300), P(610, 300), stroke: 1.8pt + ink)
  draw.line(P(285, 238), P(610, 238), stroke: 1.4pt + ink)
  // 中间横棱
  draw.line(P(285, 130), P(610, 130), stroke: 1.4pt + ink)
  // 右端波浪截断线（上、下、侧面）
  let wave1 = range(0, 13).map(i => {
    let y = 130 + i * 14
    P(610 + 22 * calc.sin(i * 1.1), y)
  })
  draw.line(..wave1, stroke: 1.8pt + ink)
  let wave2 = range(0, 13).map(i => {
    let y = 95 + i * 13.5
    P(770 + 26 * calc.sin(i * 1.2 + 1.0), y)
  })
  draw.line(..wave2, stroke: 1.8pt + ink)
  // 顶部与右端的波浪连接
  draw.line(P(610, 130), P(770, 130), stroke: 1.8pt + ink)
  draw.line(P(610, 300), P(770, 300), stroke: 1.8pt + ink)
  // 右端面波浪轮廓
  let wave3 = ((770, 95), (760, 120), (785, 150), (758, 180), (782, 210), (758, 240), (782, 270), (756, 300))
  draw.line(..wave3.map(((x, y)) => P(x, y)), stroke: 1.8pt + ink)

  // 标注
  draw.content(P(235, 72), anchor: "center", text(size: 15pt, fill: ink)[$(L_x, 0)$])
  draw.content(P(100, 150), anchor: "center", text(size: 15pt, fill: ink)[$(L_x, L_y)$])
  draw.content(P(160, 326), anchor: "center", text(size: 15pt, fill: ink)[$(0, L_y)$])
  draw.content(P(332, 232), anchor: "center", text(size: 15pt, fill: ink)[$(0, 0)$])
  draw.content(P(300, 44), anchor: "center", text(size: 16pt, fill: ink)[$x$])
  draw.content(P(38, 400), anchor: "center", text(size: 16pt, fill: ink)[$y$])
  draw.content(P(912, 262), anchor: "center", text(size: 16pt, fill: ink)[$z$])
})
