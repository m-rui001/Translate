// =====================================================================
// 图 4.38 —— 连续流工艺流程图（CSTR → 醒酒器 → 储罐 → OSN 膜组件）及物料表
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_38.png（1058×604 px）
//
// 内容：
//   * 左上 CSTR（带夹套、搅拌桨、液位线与底部出口 S-3）；四股进料 S-1、S-2
//     及两股循环流（经泵 S-4、S-6）；右侧标注 T_R、p_R；
//   * 中部醒酒器（内部分层与隔板），底部两股出料经泵 S-4 循环、S-5 去储罐；
//   * 右侧储罐（液位线、底部出料 S-7 经泵送入 OSN 膜组件；S-9 回流储罐，
//     S-8 采出），右下角操作条件文字；
//   * 右上方物料表：6 个物流（S-1、S-2、S-4、S-6、S-7、S-8）的组成与
//     各流股流量（L/h）。
// 坐标沿用原图像素（左上原点、y 向下），经 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布按原图比例 1058 : 604，宽 18 cm
#let u = 18 / 1058
#set page(width: 18cm, height: 604 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 1 px 对应的磅值（线宽换算）
#let pt-per-px = (18 / 1058 * 72 / 2.54) * 1pt // ≈ 0.482 pt/px

// 调色板
#let c-ink  = rgb("#1A1A1A")
#let c-grid = rgb("#9E9E9E") // 表格内网格线

// 线型
#let pipe-st  = stroke(paint: c-ink, thickness: 2 * pt-per-px, join: "round", cap: "round")
#let wall-st  = stroke(paint: c-ink, thickness: 2.4 * pt-per-px, join: "round", cap: "round")
#let thin-st  = stroke(paint: c-ink, thickness: 1.8 * pt-per-px, join: "round", cap: "round")

// ---------------------------------------------------------------------
// 基础函数
// ---------------------------------------------------------------------
// 折线（像素坐标）
#let pl(pts, stroke: pipe-st) = draw.line(..pts.map(((x, y)) => P(x, y)), stroke: stroke)

// 圆弧采样：中心 (cx, cy)，半径 rx、ry，角度 a0→a1（度，y 向下坐标系）
#let arc-pts(cx, cy, rx, ry, a0, a1, n: 28) = {
  let out = ()
  for k in range(0, n + 1) {
    let a = (a0 + (a1 - a0) * k / n) * 1deg
    out.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  out
}

// 开放箭头：自 (x1,y1) 到尖端 (x2,y2)，箭翼长 head px、半角 28°
#let arrow-line(pts, head: 9, half: 27deg) = {
  let p = pts.map(((x, y)) => P(x, y))
  for i in range(1, p.len()) {
    draw.line(p.at(i - 1), p.at(i), stroke: pipe-st)
  }
  let (x1, y1) = pts.at(pts.len() - 2)
  let (x2, y2) = pts.last()
  let dx = x2 - x1
  let dy = y2 - y1
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let ca = calc.cos(half)
  let sa = calc.sin(half)
  draw.line(P(x2, y2), P(x2 - head * (ux * ca + uy * sa), y2 - head * (uy * ca - ux * sa)), stroke: pipe-st)
  draw.line(P(x2, y2), P(x2 - head * (ux * ca - uy * sa), y2 - head * (uy * ca + ux * sa)), stroke: pipe-st)
}

// 离心泵符号：圆 + 内接指向左的三角形 + 数字「8」
#let pump(cx, cy, r: 20) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: wall-st)
  draw.line(P(cx - r + 3, cy), P(cx + r - 7, cy - r + 4), P(cx + r - 7, cy + r - 4), close: true, stroke: thin-st)
  draw.content(P(cx + 1, cy), anchor: "center", text(size: 13pt, fill: c-ink, "8"))
}

// 储罐/容器（上下浅椭圆封头）
#let vessel-pts(x0, x1, yshoulder-top, yshoulder-bot, ytop, ybot, n: 24) = {
  let cx = (x0 + x1) / 2
  let rx = (x1 - x0) / 2
  let ry-top = yshoulder-top - ytop
  let ry-bot = ybot - yshoulder-bot
  // 顶部封头（左端 → 顶点 → 右端）+ 右壁 + 底部封头（右端 → 底点 → 左端）+ 左壁
  arc-pts(cx, yshoulder-top, rx, ry-top, 180, 360, n: n)
    + ((x1, yshoulder-bot),)
    + arc-pts(cx, yshoulder-bot, rx, ry-bot, 0, 180, n: n)
    + ((x0, yshoulder-top),)
}

// 文字快捷函数
#let txt(body, x, y, size: 10pt, anchor: "base-west", fill: c-ink) = draw.content(
  P(x, y), anchor: anchor, text(size: size, fill: fill, body),
)

// ---------------------------------------------------------------------
// 绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色满幅底
  draw.rect((0, 0), (18, -604 * u), fill: white, stroke: none)

  // ===================================================================
  // 1. CSTR（反应釜）
  // ===================================================================
  // 釜体：顶部椭圆封头 + 直壁 + 底部椭圆封头
  let cstr-body = (
    arc-pts(172, 112, 55.5, 30, 180, 360)
      + ((227.5, 203),)
      + arc-pts(172, 203, 55.5, 29, 0, 180)
      + ((116.5, 112),)
  )
  draw.line(..cstr-body.map(((x, y)) => P(x, y)), stroke: wall-st)

  // 外部夹套：左右竖壁 + 底封头，顶部与液面同高的短横线
  pl(((108.5, 158), (108.5, 204)), stroke: thin-st)
  pl(((231.5, 158), (231.5, 204)), stroke: thin-st)
  draw.line(..arc-pts(170, 204, 61.5, 40, 0, 180).map(((x, y)) => P(x, y)), stroke: thin-st)
  pl(((108.5, 158), (116.5, 158)), stroke: thin-st)
  pl(((227.5, 158), (231.5, 158)), stroke: thin-st)

  // 液位线
  pl(((116.5, 157), (227.5, 157)), stroke: thin-st)
  // 液位标记（三条递减短横线）
  pl(((124, 161), (131, 161)), stroke: thin-st)
  pl(((125, 164), (130, 164)), stroke: thin-st)
  pl(((126, 167), (129, 167)), stroke: thin-st)

  // 搅拌电机（矩形 + 上下两条横杆）与搅拌轴
  draw.rect(P(159, 35), P(185, 71), fill: white, stroke: wall-st)
  pl(((150, 44), (195, 44)), stroke: thin-st)
  pl(((150, 62), (195, 62)), stroke: thin-st)
  pl(((172, 71), (172, 181)), stroke: thin-st)
  // 搅拌桨（左右对称的蝶形叶片）
  let blade-left = ((172, 188), (162, 179), (152, 177), (146, 183), (147, 193), (155, 198), (165, 196))
  let blade-right = blade-left.map(((x, y)) => (344 - x, y))
  draw.line(..(blade-left + ((172, 188),)).map(((x, y)) => P(x, y)), stroke: wall-st, fill: white)
  draw.line(..(blade-right + ((172, 188),)).map(((x, y)) => P(x, y)), stroke: wall-st, fill: white)

  // 内插管（自液面下插至底部，经底部中心排出）
  pl(((206.5, 157), (206.5, 211), (172, 222), (172, 305)), stroke: thin-st)
  // S-3 出口管：向右再向下进入醒酒器顶部
  pl(((172, 305), (375, 305)), stroke: pipe-st)
  arrow-line(((375, 305), (375, 331)), head: 8)

  // 四股进料/循环流管线（带箭头）
  arrow-line(((12, 76), (137.5, 76), (137.5, 93)), head: 9)
  arrow-line(((12, 112.5), (115.5, 112.5)), head: 9)
  arrow-line(((45.3, 512), (45.3, 137.5), (115.5, 137.5)), head: 9)
  arrow-line(((65.3, 449), (65.3, 172.5), (115.5, 172.5)), head: 9)

  // 标签
  txt([S-1], 16, 68, size: 10.5pt)
  txt([S-2], 16, 105, size: 10.5pt)
  txt([CSTR], 207, 84, size: 10.5pt)
  txt([$T_R = 90$ °C], 235, 106, size: 10pt)
  txt([$p_R = 20$ bar], 235, 132, size: 10pt)
  txt([$c_("Rh") = 30$ ppm], 186, 294, size: 9.5pt)
  txt([S-3], 306, 294, size: 10pt)

  // ===================================================================
  // 2. 醒酒器（分层罐）
  // ===================================================================
  let dec-body = (
    arc-pts(415, 346, 62.5, 17, 180, 360)
      + ((477.5, 410),)
      + arc-pts(415, 410, 62.5, 9, 0, 180)
      + ((352.5, 346),)
  )
  draw.line(..dec-body.map(((x, y)) => P(x, y)), stroke: wall-st)
  // 内部两层水平隔线
  pl(((352.5, 357), (477.5, 357)), stroke: thin-st)
  pl(((352.5, 382.5), (477.5, 382.5)), stroke: thin-st)
  // 内构：中央两根竖隔板、横连管、中央导出管与右导出管
  pl(((400, 331), (400, 405)), stroke: thin-st)
  pl(((430.5, 331), (430.5, 405)), stroke: thin-st)
  pl(((400, 370), (430.5, 370)), stroke: thin-st)
  pl(((415, 370), (415, 449)), stroke: thin-st)
  pl(((452.5, 357), (452.5, 449)), stroke: thin-st)
  // 液位标记
  for (mx, my) in ((378, 365), (378, 392), (406, 372)) {
    pl(((mx, my), (mx + 6, my)), stroke: thin-st)
    pl(((mx + 1, my + 3), (mx + 5, my + 3)), stroke: thin-st)
  }
  txt([醒酒器], 404, 322, size: 12pt)
  txt([$T_("S1") = 5$ °C], 492, 348, size: 10pt)
  txt([$p_("S1") = 20$ bar], 492, 372, size: 10pt)

  // ===================================================================
  // 3. 储罐、泵与 OSN 膜组件
  // ===================================================================
  // 储罐
  let tank-body = (
    arc-pts(669.5, 457, 47.5, 37, 180, 360)
      + ((717, 527),)
      + arc-pts(669.5, 527, 47.5, 16, 0, 180)
      + ((622, 457),)
  )
  draw.line(..tank-body.map(((x, y)) => P(x, y)), stroke: wall-st)
  // 液位线与液位标记
  pl(((622, 457.3), (717, 457.3)), stroke: thin-st)
  for k in range(0, 3) {
    pl(((628 + k, 461 + 3 * k), (635 - k, 461 + 3 * k)), stroke: thin-st)
  }
  txt([耐 耐 [nai4]], 618, 409, size: 7pt)

  // OSN 膜组件（矩形 + 对角虚线）
  draw.rect(P(778, 450), P(895, 513), fill: white, stroke: wall-st)
  for k in range(0, 8) {
    let t0 = k / 8
    let t1 = t0 + 0.6 / 8
    pl(
      ((778 + 117 * t0, 450 + 63 * t0), (778 + 117 * t1, 450 + 63 * t1)),
      stroke: thin-st,
    )
  }
  txt([OSN], 792, 440, size: 10.5pt)

  // 各股管线
  // S-4：醒酒器底部 → 泵 → 左侧 x=65.3 竖管 → CSTR
  arrow-line(((415, 449), (366, 449)), head: 8)
  pl(((324, 449), (65.3, 449)), stroke: pipe-st)
  // S-6：储罐底部 → 泵 → 左侧 x=45.3 竖管 → CSTR
  pl(((653, 512), (531, 512)), stroke: pipe-st)
  pl(((491, 512), (45.3, 512)), stroke: pipe-st)
  // S-2 箭头进入 CSTR 的竖管段已画；S-2 泵前箭头（指向泵，向左）
  arrow-line(((653, 512), (533, 512)), head: 9)
  // S-5：醒酒器底部 → 储罐
  arrow-line(((452.5, 449), (620, 449)), head: 9)
  // S-7：储罐底部 → 泵 → OSN 底部
  pl(((669.5, 543), (669.5, 566.7)), stroke: pipe-st)
  arrow-line(((669.5, 566.7), (745, 566.7)), head: 9)
  pl(((787, 566.7), (836, 566.7)), stroke: pipe-st)
  arrow-line(((836, 566.7), (836, 515)), head: 9)
  // S-9：OSN 左侧 → 储罐（向左）
  arrow-line(((778, 480), (719, 480)), head: 9)
  // S-8：OSN 右侧 → 采出（向右）
  arrow-line(((895, 480), (1002, 480)), head: 9)

  // 泵
  pump(344, 449)
  pump(511, 512)
  pump(767, 566.7)

  // 标签
  txt([S-4], 258, 481, size: 10pt)
  txt([S-5], 461, 481, size: 10pt)
  txt([S-6], 422, 535, size: 10pt)
  txt([S-7], 802, 584, size: 10pt)
  txt([S-8], 947, 473, size: 10pt)
  txt([S-9], 748, 473, size: 10pt)
  txt([$c_("Rh") =<1$ ppm], 935, 513, size: 8.5pt)
  txt([$T_("c,R") =30$ °C], 935, 535, size: 8.5pt)
  txt([$T_("c,7") =30$ °C], 842, 556, size: 8.5pt)
  // 右下角两条较粗的机器翻译文字（原图为无衬线粗体）
  draw.content(
    P(935, 565),
    anchor: "base-west",
    text(font: ("Arial", "Noto Sans SC"), weight: "bold", size: 11pt, fill: c-ink)[Dc c−环境],
  )
  draw.content(
    P(840, 589),
    anchor: "base-west",
    text(font: ("Arial", "Noto Sans SC"), weight: "bold", size: 12pt, fill: c-ink)[Ps,=20 bar压力],
  )

  // ===================================================================
  // 4. 物料表（右上）
  // ===================================================================
  // 表格列边界与行边界（像素）
  let colx = (339, 443.5, 550, 667, 781, 914.5, 1044)
  let rowy = (12, 43.5, 77, 102.5, 128, 153, 178.5, 204, 229.5, 267)
  let colc = (391, 497, 608.5, 724, 848, 979)

  // 白底 + 浅灰内网格 + 黑色外框（圆角）
  draw.rect(P(339, 12), P(1044, 267), fill: white, stroke: none, radius: 0pt)
  for x in colx.slice(1, -1) {
    draw.line(P(x, 12), P(x, 267), stroke: stroke(paint: c-grid, thickness: 1.1 * pt-per-px))
  }
  for y in rowy.slice(1, -1) {
    draw.line(P(339, y), P(1044, y), stroke: stroke(paint: c-grid, thickness: 1.1 * pt-per-px))
  }
  draw.rect(P(339, 12), P(1044, 267), fill: none, stroke: stroke(paint: c-ink, thickness: 2.2 * pt-per-px), radius: 11 * u)

  let tsize = 10pt
  let cell(body, ci, y) = draw.content(P(colc.at(ci), y), anchor: "base", text(size: tsize, fill: c-ink, body))

  // 标题行
  draw.content(P(691.5, 40), anchor: "base", text(size: 10pt, fill: c-ink)[流（关键组件；容量）])
  // 物流编号行
  let heads = ("S-1", "S-2", "S-4", "S-6", "S-7", "S-8")
  for (i, h) in heads.enumerate() { cell(h, i, 72) }
  // 物流说明行
  let descs = ("基体材料", "盒子谜题", "（回收1）", "粗略加工", "（膜进料）", "商品")
  for (i, s) in descs.enumerate() { cell(s, i, 98) }
  // 说明行右侧的破折填充线
  pl(((412, 96), (439, 96)), stroke: thin-st)
  pl(((527, 96), (547, 96)), stroke: thin-st)
  pl(((634, 96), (664, 96)), stroke: thin-st)
  pl(((750, 96), (778, 96)), stroke: thin-st)
  pl(((884, 96), (912, 96)), stroke: thin-st)
  pl(((1012, 96), (1040, 96)), stroke: thin-st)

  // 第 1 行：1-十二烯
  for i in range(0, 6) { cell([1-十二烯], i, 124) }
  // 第 2 行：正癸烷 / Rh(acac)(CO)₂ / 内烯烃
  cell([正癸烷], 0, 148)
  cell([Rh(acac)(CO)#sub[2]], 1, 148)
  for i in range(2, 6) { cell([内烯烃], i, 148) }
  // 第 3 行：— / Biphephos / DMF / 正癸烷
  pl(((360, 170), (420, 170)), stroke: thin-st)
  cell([Biphephos], 1, 174)
  cell([DMF], 2, 174)
  for i in range(3, 6) { cell([正癸烷], i, 174) }
  pl(((1008, 170), (1038, 170)), stroke: thin-st)
  // 第 4 行：引子（三列）
  for i in range(2, 5) { cell([引子], i, 202) }
  pl(((652, 198), (664, 198)), stroke: thin-st)
  pl(((748, 198), (758, 198)), stroke: thin-st)
  pl(((862, 198), (876, 198)), stroke: thin-st)
  pl(((1004, 198), (1038, 198)), stroke: thin-st)
  // 第 5 行：正十三醛
  for i in range(2, 6) { cell([正十三醛], i, 225) }
  // 底行：各流股流量
  let flows = ("0.061 L/h", "0.004 L/h", "0.14 L/h", "0.075 L/h", "93 L/h", "0.061 L/h")
  for (i, s) in flows.enumerate() { cell(s, i, 258) }
})
