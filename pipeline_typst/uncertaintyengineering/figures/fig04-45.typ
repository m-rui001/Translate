// =====================================================================
// 图 4.45 —— 单个张拉整体杆件的绝对定位与不确定性区域、模块化主动系统
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-45.png（988×451 px）
// 左：一根带三个球形节点的杆件（绝对定位的单个零件），椭圆包络为其
//     “不确定性区域”；右：由杆件/节点组装的张拉整体塔，顶部椭圆为同一
//     零件在装配体中的位置；底部中央为模块化主动弹簧阻尼器系统。
// 三维渲染图以灰阶矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 988
#set page(width: 14cm, height: 451 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-ball = rgb("#a8a8a8")
#let c-ball-hi = rgb("#e2e2e2")

// 球形节点（带高光）
#let ball(x, y, r: 15) = {
  draw.circle(P(x, y), radius: r * u, fill: c-ball, stroke: 0.9pt + rgb("#6a6a6a"))
  draw.circle(P(x - r * 0.28, y - r * 0.28), radius: r * 0.42 * u, fill: c-ball-hi, stroke: none)
}

// 旋转椭圆采样（中心 cx,cy，长半轴 rx，短半轴 ry，旋转角 ang）
#let rot-ellipse(cx, cy, rx, ry, ang) = {
  let pts = ()
  for i in range(73) {
    let t = 360deg * i / 72
    let x0 = rx * calc.cos(t)
    let y0 = ry * calc.sin(t)
    pts.push((cx + x0 * calc.cos(ang) - y0 * calc.sin(ang), cy + x0 * calc.sin(ang) + y0 * calc.cos(ang)))
  }
  pts
}

// 细杆（灰阶圆柱杆）
#let strut(x0, y0, x1, y1, w: 5pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: w + rgb("#b4b4b4"))
  draw.line(P(x0, y0), P(x1, y1), stroke: (w * 0.35) + rgb("#e0e0e0"))
}

#canvas({
  draw.rect(P(0, 0), P(988, 451), fill: white, stroke: none)

  // ===================== 左侧：单个零件 =====================
  // 杆件（两段，自左上向右下倾斜）
  strut(115, 80, 330, 140, w: 7pt)
  strut(330, 140, 535, 225, w: 7pt)
  // 三个球节点
  ball(115, 80, r: 17)
  ball(330, 140, r: 16)
  ball(535, 225, r: 16)
  // 不确定性区域椭圆（原图为细点线）
  draw.line(
    ..rot-ellipse(330, 155, 255, 72, 20deg).map(p => P(p.at(0), p.at(1))),
    close: true,
    stroke: (paint: c-ink, thickness: 1.0pt, dash: (1.2pt, 2.2pt)),
  )

  // ===================== 右侧：张拉整体装配体 =====================
  // 顶部与中部节点
  let top = ((541, 51), (620, 35), (698, 51), (728, 76), (620, 71))
  let mid = ((527, 141), (564, 115), (620, 134), (670, 115), (709, 141), (620, 171))
  let low = ((568, 219), (673, 219), (620, 250))
  // 拉索（细灰线）
  for a in top {
    for b in mid {
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.6pt + rgb("#9a9a9a"))
    }
  }
  // 压杆（粗灰杆）：顶部与中部多边形边及斜撑
  for (i, a) in top.enumerate() {
    let b = top.at(calc.rem(i + 1, top.len()))
    strut(a.at(0), a.at(1), b.at(0), b.at(1), w: 2.6pt)
  }
  for (i, a) in mid.enumerate() {
    let b = mid.at(calc.rem(i + 1, mid.len()))
    strut(a.at(0), a.at(1), b.at(0), b.at(1), w: 2.6pt)
  }
  for (i, a) in mid.enumerate() {
    let b = low.at(calc.rem(i, low.len()))
    strut(a.at(0), a.at(1), b.at(0), b.at(1), w: 2.6pt)
  }
  // 中央立柱与作动器
  draw.line(P(620, 71), P(620, 184), stroke: 3.5pt + rgb("#888888"))
  draw.rect(P(611, 175), P(629, 244), fill: rgb("#b8b8b8"), stroke: 0.8pt + rgb("#6a6a6a"))
  draw.rect(P(615, 194), P(625, 238), fill: rgb("#3a3a3a"), stroke: none)
  // 下方收拢拉索与底部作动器
  for a in low {
    draw.line(P(a.at(0), a.at(1)), P(620, 275), stroke: 0.7pt + rgb("#9a9a9a"))
  }
  draw.line(P(620, 250), P(620, 325), stroke: 2pt + rgb("#888888"))
  // 底部圆柱作动器
  draw.rect(P(600, 321), P(640, 344), fill: rgb("#c8c8c8"), stroke: 0.8pt + rgb("#6a6a6a"))
  draw.circle(P(620, 321), radius: 20 * u, fill: rgb("#dddddd"), stroke: 0.8pt + rgb("#6a6a6a"))
  // 节点球
  for p in top { ball(p.at(0), p.at(1), r: 7) }
  for p in mid { ball(p.at(0), p.at(1), r: 7) }
  for p in low { ball(p.at(0), p.at(1), r: 6) }
  // 顶部装配位置椭圆（原图为细点线）
  draw.line(
    ..rot-ellipse(620, 54, 92, 25, -6deg).map(p => P(p.at(0), p.at(1))),
    close: true,
    stroke: (paint: c-ink, thickness: 1.0pt, dash: (1.2pt, 2.2pt)),
  )
  // 两个椭圆之间的虚线对应关系（原图为细点线）
  draw.line(
    P(190, 78), P(580, 28),
    stroke: (paint: c-ink, thickness: 1.0pt, dash: (1.5pt, 2pt)),
  )

  // ===================== 标注与引线 =====================
  draw.line(P(40, 372), P(108, 94), stroke: 0.9pt + c-ink)
  draw.content(P(5, 385), text(size: 9.5pt)[绝对定位的], anchor: "west")
  draw.content(P(5, 418), text(size: 9.5pt)[单个零件], anchor: "west")
  draw.line(P(470, 372), P(438, 226), stroke: 0.9pt + c-ink)
  draw.content(P(490, 385), text(size: 9.5pt)[不确定性], anchor: "center")
  draw.content(P(490, 418), text(size: 9.5pt)[区域], anchor: "center")
  draw.content(P(600, 360), text(size: 9.5pt)[模块化主动弹簧], anchor: "west")
  draw.content(P(600, 394), text(size: 9.5pt)[阻尼器系统], anchor: "west")
})
