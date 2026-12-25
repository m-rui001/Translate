// =====================================================================
// 图 9.9 -- 冈崎假说:复制叉处一条新生链分段合成
// 原图:figures/fig_9.9.jpeg(585×558)
// 领头链(红色)连续合成;滞后链(红色短片段)沿相反方向分段合成,
// 随后由 DNA 连接酶连接。蓝线为模板链。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 585
#let H = 558
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let bluec = rgb("#0000cc")
#let redc = rgb("#dd0000")

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 顶部三行假说文字
  draw.content(P(292, 22), text(size: 25pt, weight: "bold", style: "italic")[假设：其中一种新的])
  draw.content(P(292, 55), text(size: 25pt, weight: "bold")[RF处的DNA链是])
  draw.content(P(292, 88), text(size: 25pt, weight: "bold")[synthesized #emph[成碎片]])

  // 复制叉骨架
  draw.line(P(465, 345), P(580, 345), stroke: (paint: bluec, thickness: 2.5pt))
  draw.line(P(465, 372), P(580, 372), stroke: (paint: bluec, thickness: 2.5pt))
  draw.line(P(465, 340), P(160, 130), stroke: (paint: bluec, thickness: 2.5pt))
  draw.line(P(465, 365), P(160, 540), stroke: (paint: bluec, thickness: 2.5pt))

  // 领头链:红色长箭头,连续合成
  draw.line(P(160, 138), P(425, 310), stroke: (paint: redc, thickness: 3pt),
    mark: (end: "stealth", scale: 0.85, paint: redc))

  // 滞后链:三个短红色箭头,方向指向复制叉(由左向右下)
  draw.line(P(450, 340), P(385, 330), stroke: (paint: redc, thickness: 3pt), mark: (end: "stealth", scale: 0.7, paint: redc))
  draw.line(P(350, 380), P(285, 360), stroke: (paint: redc, thickness: 3pt), mark: (end: "stealth", scale: 0.7, paint: redc))
  draw.line(P(255, 430), P(195, 405), stroke: (paint: redc, thickness: 3pt), mark: (end: "stealth", scale: 0.7, paint: redc))

  // 端点标注
  draw.content(P(150, 118), text(size: 14pt, weight: "bold")[3'])
  draw.content(P(150, 142), text(size: 14pt, weight: "bold")[5'])
  draw.content(P(155, 520), text(size: 14pt, weight: "bold")[3'])
  draw.content(P(155, 545), text(size: 14pt, weight: "bold")[5'])

  // 文字标签
  draw.content(P(280, 150), anchor: "west", text(size: 16pt, weight: "bold", fill: bluec)[前导链])
  draw.content(P(280, 172), anchor: "west", text(size: 16pt, weight: "bold", fill: bluec)[模板])
  draw.content(P(15, 225), anchor: "west", text(size: 16pt, weight: "bold", fill: redc)[前导链])
  draw.line(P(120, 232), P(280, 235), stroke: (paint: black, thickness: 1.5pt))

  draw.content(P(470, 310), anchor: "west", text(size: 26pt, weight: "bold")[RF])

  // 滞后链说明
  draw.content(P(15, 300), anchor: "west", text(size: 16pt, weight: "bold")[子链的连接])
  draw.content(P(15, 325), anchor: "west", text(size: 16pt, weight: "bold")[片段……通过DNA])
  draw.content(P(15, 350), anchor: "west", text(size: 16pt, weight: "bold")[连接酶？])
  draw.line(P(110, 365), P(290, 400), stroke: (paint: black, thickness: 1.5pt),
    mark: (end: "stealth", scale: 0.7))

  draw.content(P(415, 420), anchor: "west", text(size: 16pt, weight: "bold", fill: redc)[后随])
  draw.content(P(415, 445), anchor: "west", text(size: 16pt, weight: "bold", fill: redc)[链])
  draw.line(P(410, 415), P(340, 375), stroke: (paint: black, thickness: 1.5pt))

  draw.content(P(280, 505), anchor: "west", text(size: 16pt, weight: "bold", fill: bluec)[后随链])
  draw.content(P(280, 530), anchor: "west", text(size: 16pt, weight: "bold", fill: bluec)[模板])
  draw.line(P(300, 495), P(270, 470), stroke: (paint: black, thickness: 1.5pt))
})
