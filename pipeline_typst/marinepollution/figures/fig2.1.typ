// =====================================================================
// 图 2.1 —— 海洋污染物在环境中的分布和储存
// 原图：figures/fig2.1.jpg（1188×722 px，书内中文版）
// 大气相 →（平流）→ 海面；挥发/吸收/沉积通量；海水中的溶解相与
// 颗粒相相互交换，并与生物相耦合；河流投入（点源和漫射源）；
// 沉降与下降流进入沉积物埋藏，底栖过程再动员/再悬浮返回水体。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let px-w = 1188
#let px-h = 722
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

#let c-ink = rgb("#1f1f1f")        // 文字/边框
#let c-blue = rgb("#3f7cb8")       // 水体/箭头蓝
#let c-land = rgb("#dfcdb7")       // 陆地与沉积物米色
#let c-water = rgb("#a9c6e2")      // 左下水体示意
#let c-gray = rgb("#7a7a7a")

// 矩形文字框（白底深灰边）
#let tbox(x1, y1, x2, y2, body, sz: 7.5pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: rgb("#3d3d3d"), thickness: 1.1pt))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), anchor: "center", text(size: sz, c-ink, body))
}

// 粗块箭头（沿直线，bar 为杆宽，head 为头长）
#let barrow(x1, y1, x2, y2, w: 8, head: 18, hw: 16, fill: rgb("#111111")) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let nx = -uy
  let ny = ux
  let bx = x2 - ux * head
  let by = y2 - uy * head
  let pts = (
    (x1 + nx * w / 2, y1 + ny * w / 2),
    (bx + nx * w / 2, by + ny * w / 2),
    (bx + nx * hw / 2, by + ny * hw / 2),
    (x2, y2),
    (bx - nx * hw / 2, by - ny * hw / 2),
    (bx - nx * w / 2, by - ny * w / 2),
    (x1 - nx * w / 2, y1 - ny * w / 2),
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: none)
}

// 细箭头（蓝/黑，带三角头）
#let sarrow(x1, y1, x2, y2, fill: rgb("#1b1b1b"), w: 2.0pt, both: false) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: w),
    mark: if both { (start: "stealth", end: "stealth") } else { (end: "stealth") })
}

// 竖直虚线段
#let vdash(x, y1, y2, fill: rgb("#3d3d3d")) = draw.line(P(x, y1), P(x, y2),
  stroke: (paint: fill, thickness: 1.0pt, dash: (4pt, 3pt)))

// 多行文字（左对齐块）
#let tl(x, y, body, sz: 7.2pt, align: "left") = {
  draw.content(P(x, y), anchor: "west", text(size: sz, fill: c-ink,
    par(first-line-indent: 0pt, leading: 0.72em, justify: false, body)))
}

#let tc(x, y, body, sz: 7.5pt) = draw.content(P(x, y), anchor: "center", text(size: sz, fill: c-ink, body))

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 外框 ----------
  draw.rect(P(6, 6), P(px-w - 6, px-h - 6), fill: none, stroke: (paint: rgb("#555555"), thickness: 0.8pt))

  // ---------- 陆地与沉积物（米色区域） ----------
  let land = (
    (7, 716), (7, 607), (240, 600), (320, 602), (400, 610), (480, 617),
    (560, 609), (640, 607), (720, 599), (800, 596), (817, 580), (851, 560),
    (874, 540), (899, 520), (928, 500), (952, 480), (970, 460), (983, 440),
    (993, 420), (1004, 400), (1015, 380), (1030, 355), (1045, 330),
    (1055, 300), (1060, 270), (1060, 245), (1075, 220), (1110, 200),
    (1150, 175), (1181, 150), (1181, 716),
  )
  draw.line(..land.map(p => P(p.at(0), p.at(1))), close: true, fill: c-land, stroke: none)

  // ---------- 海面波浪线与冰盖 ----------
  // 长波浪线（海水与大气相界面）
  let wpts = ()
  for i in range(0, 420) {
    let x = 8 + (1080 - 8) * i / 419
    let y = 203 + 3.5 * calc.sin((x - 8) * 2 * calc.pi / 21)
    wpts.push(P(x, y))
  }
  draw.line(..wpts, stroke: (paint: c-blue, thickness: 2.6pt))
  // 冰盖：水平线 + 左端竖线 + 下方短波浪
  draw.line(P(846, 190), P(1118, 190), stroke: (paint: c-blue, thickness: 3.4pt))
  draw.line(P(846, 190), P(846, 228), stroke: (paint: c-blue, thickness: 3.4pt))
  let ipts = ()
  for i in range(0, 90) {
    let x = 905 + (1085 - 905) * i / 89
    let y = 244 + 4.5 * calc.sin((x - 905) * 2 * calc.pi / 36)
    ipts.push(P(x, y))
  }
  draw.line(..ipts, stroke: (paint: c-blue, thickness: 2.6pt))

  // ---------- 大气相 ----------
  tbox(282, 18, 536, 94, [大气相 \ （蒸汽\&颗粒物）], sz: 7.4pt)
  // 平流（大气相 → 左侧）
  sarrow(870, 53, 560, 53, fill: rgb("#1b1b1b"), w: 1.8pt)
  tc(727, 45, [平流], sz: 7.4pt)
  // 海-气交换：挥发（上）、吸收（下）、沉积（下）
  sarrow(301, 170, 301, 98, w: 1.8pt)
  tc(272, 136, [挥发], sz: 7.4pt)
  sarrow(374, 96, 374, 160, w: 1.8pt)
  tc(374, 170, [吸收], sz: 7.4pt)
  sarrow(476, 96, 476, 188, w: 1.8pt)
  tc(476, 139, [沉积], sz: 7.4pt)
  // 漂浮碎片
  tbox(15, 152, 195, 182, [漂浮碎片], sz: 7.4pt)

  // 海水/冰盖/冻融周期标签
  tc(57, 228, [海水], sz: 7.4pt)
  tc(960, 213, [冰盖], sz: 7.4pt)
  sarrow(770, 230, 894, 230, w: 1.5pt, both: true)
  tc(830, 256, [冻融], sz: 7.0pt)
  tc(830, 280, [周期], sz: 10pt)

  // ---------- 左侧水体弧箭头（运输途径/洋流） ----------
  draw.line(
    P(105, 253), P(60, 251), P(30, 260), P(16, 280), P(16, 308),
    P(32, 330), P(70, 338), P(100, 334),
    stroke: (paint: c-blue, thickness: 6.5pt),
  )
  // 箭头尖
  draw.line(P(96, 320), P(112, 329), P(96, 344), close: true, fill: c-blue, stroke: none)
  tc(57, 316, [运输途径], sz: 7.2pt)
  tc(57, 343, [洋流], sz: 7.2pt)

  // ---------- 河流投入 ----------
  tbox(1052, 285, 1182, 325, [河流投入], sz: 8pt)
  tc(1117, 348, [(点源和漫射源)], sz: 7.2pt)
  // 河流箭头（自右上斜向海域，浅蓝填充、蓝色描边）
  draw.line(P(1180, 168), P(1052, 274), stroke: (paint: rgb("#cfe2f3"), thickness: 7.0pt))
  draw.line(P(1180, 168), P(1052, 274), stroke: (paint: rgb("#4a78ad"), thickness: 8.2pt), fill: none)
  draw.line(P(1180, 168), P(1052, 274), stroke: (paint: rgb("#cfe2f3"), thickness: 6.4pt))
  draw.line(P(1028, 292), P(1050, 268), P(1078, 286), close: true, fill: rgb("#cfe2f3"), stroke: (paint: rgb("#4a78ad"), thickness: 1.5pt))

  // ---------- 溶解相 / 颗粒相 ----------
  tbox(160, 276, 365, 314, [溶解相], sz: 7.4pt)
  tbox(160, 381, 365, 420, [颗粒相], sz: 7.4pt)
  sarrow(262, 320, 262, 378, w: 1.6pt, both: true)
  // 与生物相连接的括号
  draw.line(P(365, 286), P(388, 286), P(388, 400), P(365, 400),
    stroke: (paint: c-ink, thickness: 1.2pt))

  // ---------- 生物相 ----------
  tbox(578, 300, 828, 391, [], sz: 7.4pt)
  tc(703, 319, [生物相], sz: 7.6pt)
  tc(703, 344, [-底栖和远洋海洋], sz: 6.8pt)
  tc(703, 368, [生物体；生物质储存], sz: 6.8pt)
  // 吸收（溶解相/颗粒相 → 生物相）
  sarrow(389, 320, 576, 320, w: 2.2pt)
  tc(488, 309, [吸收], sz: 7.4pt)
  // 净化&分解（生物相 → 溶解相/颗粒相）
  sarrow(576, 360, 391, 360, w: 2.2pt)
  tc(500, 346, [净化&], sz: 7.2pt)
  tc(500, 372, [分解], sz: 7.2pt)

  // ---------- 沉降与下降流 ----------
  sarrow(262, 423, 262, 598, w: 2.0pt)
  tc(264, 500, [沉降], sz: 7.4pt)
  tc(264, 528, [& 下降流], sz: 7.4pt)
  // 地面运输（虚线双向）
  draw.line(P(30, 578), P(180, 578), stroke: (paint: c-ink, thickness: 1.2pt, dash: (5pt, 4pt)),
    mark: (start: "stealth", end: "stealth"))
  tc(107, 562, [地面运输], sz: 7.4pt)
  // 沉积物埋藏
  tbox(160, 603, 360, 663, [沉积物 \ 埋藏], sz: 7.4pt)

  // ---------- 再动员 / 再悬浮 ----------
  draw.line(P(464, 478), P(656, 478), stroke: (paint: c-ink, thickness: 1.2pt, dash: (5pt, 4pt)),
    mark: (start: "stealth", end: "stealth"))
  tc(560, 496, [重新动员/重新悬浮], sz: 7.2pt)
  tc(560, 520, [-底栖动物群、初级生产者、], sz: 6.6pt)
  tc(560, 543, [物理冲刷、渗透、上升流], sz: 6.6pt)
  sarrow(560, 468, 560, 424, w: 1.6pt)
  vdash(560, 486, 606)

  // ---------- 沉积物与孔隙水相互作用 ----------
  tc(560, 630, [沉积物与孔隙水相互作用], sz: 7.2pt)
  tc(560, 654, [-氧化还原条件、反应表面积、], sz: 6.6pt)
  tc(560, 677, [表面电荷], sz: 6.6pt)

  // 淡淡的 GESAMP 水印（原图底部中央）
  draw.content(P(520, 612), anchor: "center",
    text(size: 24pt, weight: "bold", fill: rgb("#e8ddcc"))[GESAMP])
})
