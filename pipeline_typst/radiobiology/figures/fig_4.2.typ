// =====================================================================
// 图 4.2 —— 电离探测器（平行板电离室）基本组成示意
// 高压电源接上下极板；辐射径迹穿过气体产生电子-离子对，
// 电子向上极板漂移、正离子向下极板漂移，经放大电路输出信号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 617
#set page(width: W * 1cm, height: 517 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-plate = rgb(140, 140, 140)
#let c-edge = rgb(85, 85, 85)
#let c-neg = rgb(190, 210, 235)
#let c-pos = rgb(235, 190, 205)
#let c-plus = rgb(200, 60, 80)
#let c-minus = rgb(50, 100, 160)

// 极板（三维透视：上表面 + 侧边）
#let plate(pts, thick: 14) = {
  // 侧边（下方偏移的深色）
  let low = ()
  for p in pts { low.push(P(p.at(0), p.at(1) + thick)) }
  let comb = ()
  for p in pts { comb.push(P(p.at(0), p.at(1))) }
  for j in range(pts.len()) {
    let i = pts.len() - 1 - j
    comb.push(P(pts.at(i).at(0), pts.at(i).at(1) + thick))
  }
  draw.line(..comb, fill: c-edge, stroke: none, close: true)
  // 上表面
  let top = ()
  for p in pts { top.push(P(p.at(0), p.at(1))) }
  draw.line(..top, fill: c-plate, stroke: c-edge + 1.2pt, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(617, 517), fill: white, stroke: none)

  // ================= 上极板与高压源 =================
  plate(((40, 80), (520, 55), (590, 95), (95, 128)))
  draw.content(P(250, 22), text(size: 12pt, weight: "bold")[高压电源], anchor: "center")
  draw.line(P(170, 18), P(170, 98), stroke: 4pt + black)

  // ================= 下极板 =================
  plate(((15, 275), (460, 232), (590, 305), (105, 352)))
  // 下极板右侧引线接放大电路
  draw.line(P(470, 318), P(470, 355), P(490, 355), stroke: 2pt + black)

  // ================= 电场方向（向下箭头） =================
  for x in (90, 190, 290, 390, 480) {
    draw.line(P(x, 145), P(x, 205), stroke: 1.4pt + rgb(90, 90, 90))
    draw.line(P(x, 205), P(x - 5, 194), stroke: 1.4pt + rgb(90, 90, 90))
    draw.line(P(x, 205), P(x + 5, 194), stroke: 1.4pt + rgb(90, 90, 90))
  }

  // ================= 辐射径迹（虚线） =================
  draw.line(P(12, 225), P(470, 180), stroke: (paint: black, thickness: 2.2pt, dash: "dashed"))
  draw.line(P(470, 180), P(452, 179), stroke: 2.2pt + black)
  draw.line(P(470, 180), P(455, 188), stroke: 2.2pt + black)
  draw.content(P(500, 182), text(size: 12pt, weight: "bold")[辐射径迹], anchor: "mid-west")

  // ================= 电子（上）与正离子（下） =================
  // 电子：浅蓝圆 + 蓝减号
  for (x, y) in ((60, 200), (105, 175), (150, 190), (195, 180), (230, 165), (270, 185),
    (305, 160), (340, 178), (385, 152), (420, 170), (465, 145), (510, 165)) {
    draw.circle(P(x, y), radius: 9 * u, fill: c-neg, stroke: c-minus + 1pt)
    draw.line(P(x - 4, y), P(x + 4, y), stroke: 1.6pt + c-minus)
  }
  // 正离子：浅粉圆 + 红加号
  for (x, y) in ((45, 245), (90, 225), (135, 240), (180, 220), (215, 230), (260, 210),
    (295, 222), (335, 202), (375, 210), (430, 192), (475, 195)) {
    draw.circle(P(x, y), radius: 9 * u, fill: c-pos, stroke: c-plus + 1pt)
    draw.line(P(x - 4, y), P(x + 4, y), stroke: 1.4pt + c-plus)
    draw.line(P(x, y - 4), P(x, y + 4), stroke: 1.4pt + c-plus)
  }

  // ================= 输出信号放大与接地 =================
  // 放大器三角形
  draw.line(P(500, 325), P(500, 385), P(540, 355), fill: white, stroke: 2pt + black, close: true)
  draw.line(P(540, 355), P(600, 355), stroke: 2pt + black)
  draw.content(P(548, 338), text(size: 12pt, weight: "bold")[输出信号], anchor: "mid-west")
  // 接地电阻（折线）
  draw.line(P(490, 360), P(490, 395), stroke: 1.6pt + black)
  let rp = ((470, 395), (510, 402), (470, 412), (510, 420), (470, 430), (510, 438), (470, 446), (510, 452), (490, 458))
  let rpts = ()
  for p in rp { rpts.push(P(p.at(0), p.at(1))) }
  draw.line(..rpts, stroke: 1.6pt + black)
  // 接地符号
  draw.line(P(470, 465), P(510, 465), stroke: 2pt + black)
  draw.line(P(478, 473), P(502, 473), stroke: 2pt + black)
  draw.line(P(486, 481), P(494, 481), stroke: 2pt + black)
})
