// ============================================================
// 图 4.11 —— 手绘/轨迹示意：黑色环状笔迹与绿色虚线轨迹、
// 切向速度方向箭头（ν）和曲率半径箭头（R）
// 原图：figures/fig_4_11.png（736×705 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 736
#let H = 705
#let wcm = 13
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#141414")
#let green = rgb("#55b08a")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 18pt)

// Catmull-Rom 平滑
#let smooth(c, n: 10) = {
  let out = ()
  let m = c.len()
  for i in range(m - 1) {
    let p0 = if i == 0 { c.at(0) } else { c.at(i - 1) }
    let p1 = c.at(i)
    let p2 = c.at(i + 1)
    let p3 = if i + 2 < m { c.at(i + 2) } else { c.at(i + 1) }
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(c.last())
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 黑色粗笔迹（环状） =================
  // 外圈（从起点向下绕左侧，经底部折返，沿右侧上到顶部后回到起点附近）
  let b1 = smooth((
    (150, 162), (140, 260), (132, 370), (138, 470), (154, 555), (172, 620), (186, 646),
    (202, 630), (234, 590), (282, 556), (345, 532), (415, 514), (475, 476),
    (518, 415), (535, 338), (524, 265), (494, 218), (445, 198), (392, 198),
    (338, 222), (292, 268), (255, 320), (225, 382), (205, 450),
  ), n: 10)
  draw.line(..b1.map(((x, y)) => P(x, y)),
    stroke: (paint: ink, thickness: 7pt, join: "round"))
  // 内侧左侧竖线（从起点向下直达底部）
  let b2 = smooth((
    (150, 162), (154, 270), (170, 390), (184, 500), (182, 590), (172, 645),
  ), n: 10)
  draw.line(..b2.map(((x, y)) => P(x, y)),
    stroke: (paint: ink, thickness: 7pt, join: "round"))
  // 起点黑点
  draw.circle(P(152, 160), radius: 8 * u, fill: ink)

  // ================= 绿色虚线轨迹 =================
  let dotst = (paint: green, thickness: 5.5pt, dash: (1.6pt, 7pt), cap: "round")
  // 左箭头 → 切点
  draw.line(..smooth(((26, 266), (80, 300), (140, 330), (168, 342)), n: 8).map(((x, y)) => P(x, y)), stroke: dotst)
  // 切点 → 右下
  draw.line(..smooth(((168, 342), (250, 380), (340, 415), (430, 444), (482, 453)), n: 8).map(((x, y)) => P(x, y)), stroke: dotst)
  // 顶部向右上升的弧
  draw.line(..smooth(((255, 250), (300, 212), (370, 172), (460, 140), (560, 113), (650, 96), (735, 80)), n: 8).map(((x, y)) => P(x, y)), stroke: dotst)
  // 左端箭头
  draw.line(P(20, 265), P(56, 250), P(56, 281), fill: green, stroke: none, close: true)

  // ================= 绿色切向箭头（ν） =================
  draw.line(P(167, 336), P(322, 46), stroke: (paint: green, thickness: 4pt))
  draw.line(P(338, 16), P(300, 30), P(320, 66), fill: green, stroke: none, close: true)

  // ================= 绿色半径箭头（R） =================
  draw.line(P(560, 455), P(562, 78), stroke: (paint: green, thickness: 4pt))
  draw.line(P(563, 58), P(546, 96), P(580, 96), fill: green, stroke: none, close: true)

  // 标签
  draw.content(P(198, 180), anchor: "center", text(size: 19pt, style: "italic")[ν])
  draw.content(P(586, 302), anchor: "center", text(size: 19pt, style: "italic")[R])
}, length: 1cm)
