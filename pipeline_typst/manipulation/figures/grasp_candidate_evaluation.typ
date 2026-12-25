// =====================================================================
// 插图 grasp_candidate_evaluation —— 抓取候选评估：桌面点云与候选抓取
// 原图：figures/grasp_candidate_evaluation.png（1154×814 px，RGBA）
// 语义：黑色背景与透视网格；浅灰台面上一只灰色箱体（两条黑色支腿）；
//   箱前为黄色点云构成的可抓取物体（瓶/罐形），顶部有红色候选/接触
//   点带，左侧有蓝紫色点带，上方有绿色竖线标记；简化点云示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1154
#let H = 814
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#161616")
#let gridc = rgb("#4a4a4a")
#let yellow = rgb("#e8c83a")
#let red = rgb("#e04030")
#let bluep = rgb("#7a6ae0")

#let poly(pts, fill: none, s: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: s)
#let ln(a, b, s: (paint: gridc, thickness: 0.8pt)) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#0a0a0a"), stroke: none)

  // ---------- 背景透视网格（地面/空间参考） ----------
  for i in range(16) {
    let xb = i * 80
    ln((xb, 0), (600, 470), s: (paint: gridc, thickness: 0.7pt))
  }
  for yy in (40, 85, 135, 195, 265, 345, 430) {
    ln((0, yy), (1154, yy), s: (paint: gridc, thickness: 0.7pt))
  }
  // 下方网格（台面下侧）
  for i in range(16) {
    let xb = i * 80
    ln((xb, 814), (600, 520), s: (paint: gridc, thickness: 0.6pt))
  }
  for yy in (560, 610, 670, 740, 800) {
    ln((0, yy), (1154, yy), s: (paint: gridc, thickness: 0.6pt))
  }

  // ---------- 浅灰台面（透视梯形） ----------
  poly(((0, 505), (430, 430), (1154, 520), (1154, 814), (360, 814), (0, 610)), fill: rgb("#dcdcdc"))
  poly(((360, 814), (1154, 814), (1154, 760), (420, 760)), fill: rgb("#bcbcbc"))

  // ---------- 灰色箱体 + 黑色支腿 ----------
  // 支腿
  draw.rect(P(410, 470), P(448, 772), fill: rgb("#1a1a1a"), stroke: none)
  draw.rect(P(520, 470), P(556, 772), fill: rgb("#1a1a1a"), stroke: none)
  // 箱体正面
  poly(((380, 235), (590, 250), (590, 500), (380, 472)), fill: rgb("#8e8e8e"), s: (paint: rgb("#555"), thickness: 1pt))
  // 箱体顶面
  poly(((380, 235), (450, 180), (650, 200), (590, 250)), fill: rgb("#a8a8a8"), s: (paint: rgb("#666"), thickness: 1pt))
  // 箱体侧面
  poly(((590, 250), (650, 200), (650, 450), (590, 500)), fill: rgb("#707070"), s: (paint: rgb("#444"), thickness: 1pt))
  // 箱面分隔线/凹槽
  ln((400, 280), (570, 292), s: (paint: rgb("#6a6a6a"), thickness: 2pt))
  ln((400, 440), (570, 466), s: (paint: rgb("#6a6a6a"), thickness: 2pt))
  // 箱面高光
  poly(((392, 244), (582, 258), (582, 300), (392, 286)), fill: rgb("#a0a0a0"))

  // ---------- 绿色竖线标记 ----------
  ln((628, 70), (628, 268), s: (paint: rgb("#2fd85a"), thickness: 2pt))
  draw.circle(P(628, 268), radius: 7 * u, fill: rgb("#2fd85a"), stroke: none)

  // ---------- 黄色点云物体（瓶/罐形） ----------
  // 判定点在瓶形区域内：按行扫描，用确定性抖动排布点
  for iy in range(0, 24) {
    let y = 242 + iy * 12
    // 物体左右边界随高度变化
    let half = if y < 280 { 62 + (y - 242) * 0.4 } else if y < 430 { 82 } else if y < 490 { 82 - (y - 430) * 0.75 } else { 37 }
    let cx = 612
    let n = int(half / 7)
    for ix in range(-n, n + 1) {
      let x = cx + ix * 7 + 3 * calc.sin(iy * 1.7 + ix * 0.9)
      let yy = y + 3 * calc.cos(ix * 1.3 + iy * 0.6)
      let dx = (x - cx) / half
      if dx * dx <= 1.0 {
        let col = if y < 305 and x > 548 { red } else if x < 556 and y > 320 and y < 460 { bluep } else { yellow }
        draw.circle(P(x, yy), radius: 3.4 * u, fill: col, stroke: none)
      }
    }
  }
  // 顶部红色接触点带（更明显的一簇）
  for k in range(14) {
    let x = 544 + k * 9
    let y = 252 + 8 * calc.sin(k * 0.7)
    draw.circle(P(x, y), radius: 4 * u, fill: rgb("#f04a38"), stroke: none)
  }
  // 瓶口/底部黄色轮廓加强点
  for k in range(10) {
    let x = 564 + k * 10
    draw.circle(P(x, 512 + 3 * calc.sin(k)), radius: 4 * u, fill: yellow, stroke: none)
  }
  // 左侧蓝色候选夹爪点列
  for k in range(9) {
    draw.circle(P(504 - k * 4, 350 + k * 14), radius: 3.6 * u, fill: bluep, stroke: none)
  }
})
