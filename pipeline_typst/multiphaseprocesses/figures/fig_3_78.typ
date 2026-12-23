// =====================================================================
// 图 3.78 —— 1-十二烯加氢/异构化反应进程与气相饱和曲线（a / b 四幅图）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_78.png（926×926 px）
//
// (a) 105 °C, 0 bar CO；(b) 95 °C, 5 bar CO：
//     上图：1-十二烯（灰圆）、异构十二烯（红三角）、正醛（绿方块）浓度随时间变化，
//           右上角为反应釜内部/搅拌桨照片的矢量示意；
//     下图：CO（灰菱形）与 H₂（橙菱形）的饱和反应混合气比例。
// 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 926 : 926，宽 20 cm（正方形）
#let u = 20 / 926
#set page(width: 20cm, height: 20cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板
#let c-ink  = rgb("#221F20")
#let c-gray = rgb("#939597")
#let c-red  = rgb("#ED1C24")
#let c-grn  = rgb("#89C763")
#let c-org  = rgb("#F5A81C")
#let lw-axis = stroke(paint: c-ink, thickness: 0.9pt)
#let lw-tick = stroke(paint: c-ink, thickness: 0.7pt)
#let lw-curve = (col) => stroke(paint: col, thickness: 1.2pt)

// 折线（像素坐标）
#let poly(pts, st) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)

// 图框 + 刻度
#let frame(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: lw-axis, fill: none)
}
#let tk-x(x, ybot, len: 5) = draw.line(P(x, ybot), P(x, ybot - len), stroke: lw-tick)
#let tk-y(xleft, y, len: 5) = draw.line(P(xleft, y), P(xleft + len, y), stroke: lw-tick)

// 空心标记
#let m-circle(x, y) = draw.circle(P(x, y), radius: 5 * u, fill: white, stroke: stroke(paint: c-gray, thickness: 1.5pt))
#let m-tri(x, y) = draw.line(P(x, y - 6), P(x + 6, y + 5), P(x - 6, y + 5), close: true, fill: white, stroke: stroke(paint: c-red, thickness: 1.5pt))
#let m-square(x, y) = draw.rect(P(x - 5, y - 5), P(x + 5, y + 5), fill: white, stroke: stroke(paint: c-grn, thickness: 1.5pt))
#let m-diamond(x, y, col) = draw.line(P(x, y - 6), P(x + 6, y), P(x, y + 6), P(x - 6, y), close: true, fill: white, stroke: stroke(paint: col, thickness: 1.5pt))

// 图例框
#let legend-box(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: lw-axis, radius: 5 * u)

// 面板字母圆标
#let tag(cx, cy, l) = {
  draw.circle(P(cx, cy), radius: 16 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P(cx, cy + 1), text(size: 16pt, style: "italic", weight: "bold", fill: c-ink, l), anchor: "center")
}

// 坐标轴：公共绘制函数
//   x0..x1 为图框左右，y0..y1 为图框上下；
//   x 数据 0..90 映射到 (xbase, xbase+330)；y 数据 0..1 映射到 (ybase, ybase-h)
#let axes(x0, y0, x1, y1, xbase, ybase, h) = {
  frame(x0, y0, x1, y1)
  // x 主刻度 0,15,...,90；小刻度每 3
  for i in range(0, 31) {
    let t = i * 3
    tk-x(xbase + t * 3.667, y1, len: if calc.rem(i, 5) == 0 { 6 } else { 3 })
  }
  for i in range(0, 7) {
    let t = i * 15
    draw.content(P(xbase + t * 3.667, y1 + 20), text(size: 11pt, fill: c-ink, str(t)), anchor: "center")
  }
  draw.content(P((xbase + xbase + 330) / 2, y1 + 48), text(size: 12pt, fill: c-ink)[Time / min], anchor: "center")
  // y 主刻度 0.0,0.2,...,0.8；小刻度每 0.04
  for i in range(0, 24) {
    let v = i * 0.04
    tk-y(x0, ybase - v * h, len: if calc.rem(i, 5) == 0 { 6 } else { 3 })
  }
  for (i, lab) in ("0.0", "0.2", "0.4", "0.6", "0.8").enumerate() {
    let v = i * 0.2
    draw.content(P(x0 - 10, ybase - v * h + 1), text(size: 11pt, fill: c-ink, lab), anchor: "east")
  }
}

#let a_gray = ((90.0, 87.6), (112.0, 161.1), (134.0, 205.2), (156.0, 249.7), (178.0, 288.2), (200.0, 315.4), (222.0, 329.8), (244.0, 341.3), (266.0, 352.0), (288.0, 365.2), (310.0, 377.9), (332.0, 385.2), (354.0, 390.5), (376.0, 394.5), (398.0, 397.8), (420.0, 400.0))
#let a_grn = ((90.0, 411.0), (112.0, 377.0), (134.0, 331.5), (156.0, 281.2), (178.0, 249.6), (200.0, 227.2), (222.0, 211.3), (244.0, 197.6), (266.0, 183.2), (288.0, 168.5), (310.0, 153.8), (332.0, 138.7), (354.0, 123.8), (376.0, 110.6), (398.0, 98.5), (420.0, 87.6))
#let a_red = ((90.0, 400.0), (112.0, 388.9), (134.0, 383.8), (156.0, 378.6), (178.0, 372.2), (200.0, 366.9), (222.0, 364.7), (244.0, 363.4), (266.0, 363.2), (288.0, 363.2), (310.0, 363.2), (332.0, 363.2), (354.0, 363.2), (376.0, 363.2), (398.0, 363.2), (420.0, 363.2))
#let b_gray = ((552.0, 87.6), (574.0, 153.8), (596.0, 217.7), (618.0, 255.4), (640.0, 287.6), (662.0, 319.1), (684.0, 336.2), (706.0, 349.0), (728.0, 363.9), (750.0, 380.8), (772.0, 392.6), (794.0, 398.4), (816.0, 402.3), (838.0, 404.7), (860.0, 406.6), (882.0, 407.3))
#let b_grn = ((552.0, 411.0), (574.0, 341.2), (596.0, 275.0), (618.0, 245.1), (640.0, 223.0), (662.0, 208.9), (684.0, 197.0), (706.0, 185.5), (728.0, 173.0), (750.0, 159.5), (772.0, 146.4), (794.0, 134.4), (816.0, 122.8), (838.0, 111.1), (860.0, 99.4), (882.0, 87.6))
#let b_red = ((552.0, 396.3), (574.0, 387.1), (596.0, 384.0), (618.0, 378.6), (640.0, 372.2), (662.0, 366.9), (684.0, 365.1), (706.0, 363.9), (728.0, 362.4), (750.0, 360.5), (772.0, 359.6), (794.0, 360.0), (816.0, 361.0), (838.0, 361.8), (860.0, 362.5), (882.0, 363.2))
#let bl_co = ((90.0, 579.4), (115.4, 535.7), (140.8, 531.1), (166.2, 526.9), (191.5, 522.8), (216.9, 521.3), (242.3, 520.4), (267.7, 519.8), (293.1, 519.2), (318.5, 518.5), (343.9, 517.7), (369.3, 516.9), (394.6, 516.1), (420.0, 515.4))
#let bl_h2 = ((90.0, 512.0), (115.4, 550.0), (140.8, 539.9), (166.2, 534.3), (191.5, 529.8), (216.9, 527.4), (242.3, 525.6), (267.7, 524.2), (293.1, 523.0), (318.5, 521.7), (343.9, 520.4), (369.3, 519.2), (394.6, 518.1), (420.0, 517.1))
#let br_co = ((552.0, 525.5), (577.4, 517.9), (602.8, 515.4), (628.2, 515.4), (653.5, 515.4), (678.9, 515.3), (704.3, 514.8), (729.7, 514.2), (755.1, 513.8), (780.5, 513.7), (805.9, 513.7), (831.3, 513.7), (856.6, 513.7), (882.0, 513.7))
#let br_h2 = ((552.0, 512.0), (577.4, 516.7), (602.8, 515.5), (628.2, 514.9), (653.5, 514.5), (678.9, 514.2), (704.3, 514.0), (729.7, 513.9), (755.1, 513.8), (780.5, 513.7), (805.9, 513.6), (831.3, 513.5), (856.6, 513.4), (882.0, 513.3))
#let a_gray_m = ((90.0, 87.6), (97.3, 120.7), (104.7, 142.7), (112.0, 161.1), (119.3, 175.8), (126.7, 190.5), (145.0, 227.3), (163.3, 264.0), (200.0, 315.4), (310.0, 377.9), (420.0, 400.0))
#let a_grn_m = ((90.0, 411.0), (97.3, 400.0), (104.7, 388.9), (112.0, 377.0), (119.3, 363.6), (126.7, 348.5), (145.0, 305.4), (163.3, 267.7), (200.0, 227.2))
#let a_red_m = ((90.0, 400.0), (97.3, 397.8), (104.7, 394.0), (112.0, 388.9), (123.0, 386.1), (134.0, 383.8), (145.0, 381.6), (200.0, 366.9), (310.0, 363.2), (420.0, 363.2))
#let b_gray_m = ((552.0, 87.6), (559.3, 113.3), (566.7, 131.7), (574.0, 153.8), (581.3, 175.8), (588.7, 197.9), (607.0, 241.9), (625.3, 264.0), (662.0, 319.1), (772.0, 392.6), (882.0, 407.3))
#let b_grn_m = ((552.0, 411.0), (559.3, 388.9), (566.7, 363.2), (574.0, 341.2), (581.3, 319.1), (588.7, 297.1), (596.0, 275.0), (607.0, 256.6), (625.3, 238.3), (662.0, 208.9))
#let b_red_m = ((552.0, 396.3), (559.3, 390.5), (566.7, 388.2), (574.0, 387.1), (585.0, 385.8), (596.0, 384.0), (607.0, 381.6), (662.0, 366.9), (772.0, 359.6), (882.0, 363.2))
#let bl_co_m = ((90.0, 579.4), (93.7, 559.2), (97.3, 545.7), (104.7, 539.0), (112.0, 537.3), (119.3, 533.9), (145.0, 530.5), (200.0, 522.1), (310.0, 518.7), (420.0, 515.4))
#let bl_h2_m = ((90.0, 512.0), (93.7, 592.9), (97.3, 569.3), (101.0, 562.5), (104.7, 557.5), (112.0, 552.4), (119.3, 547.4), (126.7, 544.0), (145.0, 539.0), (200.0, 528.9), (310.0, 522.1), (420.0, 517.1))
#let br_co_m = ((552.0, 525.5), (555.7, 523.8), (559.3, 522.1), (566.7, 520.4), (574.0, 518.7), (581.3, 517.1), (607.0, 515.4), (662.0, 515.4), (772.0, 513.7), (882.0, 513.7))
#let br_h2_m = ((552.0, 512.0), (555.7, 525.5), (559.3, 522.1), (563.0, 520.4), (566.7, 518.7), (574.0, 517.1), (581.3, 516.4), (588.7, 516.0), (607.0, 515.4), (662.0, 514.4), (772.0, 513.7), (882.0, 513.3))

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(926, 926), fill: white, stroke: none)

  // ==================== 上左 (a) ====================
  {
    axes(84, 73, 428, 418, 90, 411, 367.5)
    draw.content(P(27, 250), rotate(90deg, reflow: true, text(size: 13.5pt, fill: c-ink)[Concentration / mol L#super[-1]]), anchor: "center")
    poly(a_gray, lw-curve(c-gray))
    poly(a_grn, lw-curve(c-grn))
    poly(a_red, lw-curve(c-red))
    for (x, y) in a_gray_m { m-circle(x, y) }
    for (x, y) in a_grn_m { m-square(x, y) }
    for (x, y) in a_red_m { m-tri(x, y) }
    // 图例
    legend-box(284, 252, 424, 322)
    draw.line(P(296, 271), P(322, 271), stroke: lw-curve(c-gray))
    m-circle(309, 271)
    draw.content(P(332, 271), text(size: 10pt, fill: c-ink)[1-dodecene], anchor: "west")
    draw.line(P(296, 290), P(322, 290), stroke: lw-curve(c-red))
    m-tri(309, 290)
    draw.content(P(332, 290), text(size: 10pt, fill: c-ink)[iso-dodecenes], anchor: "west")
    draw.line(P(296, 309), P(322, 309), stroke: lw-curve(c-grn))
    m-square(309, 309)
    draw.content(P(332, 309), text(size: 10pt, fill: c-ink)[n-aldehyde], anchor: "west")

    // 照片示意：反应釜内部（俯视圆环 + 搅拌桨）
    draw.rect(P(287, 28), P(429, 175), fill: rgb("#8a8c8e"), stroke: lw-axis)
    // 金属圆环（多层同心椭圆模拟釜口与内壁）
    draw.circle(P(358, 101), radius: (64 * u, 69 * u), fill: rgb("#3d3f42"), stroke: stroke(paint: rgb("#1d1d1f"), thickness: 1.2pt))
    draw.circle(P(358, 101), radius: (53 * u, 58 * u), fill: rgb("#5d6063"), stroke: stroke(paint: rgb("#8e9092"), thickness: 1pt))
    draw.circle(P(358, 101), radius: (40 * u, 44 * u), fill: rgb("#2a2c2e"), stroke: none)
    // 釜内液面 / 桨叶（灰白色四叶）
    for ang in (0deg, 90deg, 180deg, 270deg) {
      let dx = 30 * calc.cos(ang)
      let dy = 33 * calc.sin(ang)
      let nx = -8 * calc.sin(ang)
      let ny = 8 * calc.cos(ang)
      draw.line(
        P(358 + nx, 101 + ny), P(358 + dx, 101 + dy),
        P(358 - nx, 101 - ny), P(352, 101),
        close: true, fill: rgb("#9a9c9f"), stroke: stroke(paint: rgb("#2c2d2f"), thickness: 0.8pt),
      )
    }
    draw.circle(P(358, 101), radius: 7 * u, fill: rgb("#c4c6c8"), stroke: stroke(paint: rgb("#2c2d2f"), thickness: 0.8pt))
  }

  // ==================== 上右 (b) ====================
  {
    axes(546, 73, 891, 418, 552, 411, 367.5)
    draw.content(P(490, 250), rotate(90deg, reflow: true, text(size: 13.5pt, fill: c-ink)[Concentration / mol L#super[-1]]), anchor: "center")
    poly(b_gray, lw-curve(c-gray))
    poly(b_grn, lw-curve(c-grn))
    poly(b_red, lw-curve(c-red))
    for (x, y) in b_gray_m { m-circle(x, y) }
    for (x, y) in b_grn_m { m-square(x, y) }
    for (x, y) in b_red_m { m-tri(x, y) }
    legend-box(745, 252, 888, 322)
    draw.line(P(757, 271), P(783, 271), stroke: lw-curve(c-gray))
    m-circle(770, 271)
    draw.content(P(793, 271), text(size: 10pt, fill: c-ink)[1-dodecene], anchor: "west")
    draw.line(P(757, 290), P(783, 290), stroke: lw-curve(c-red))
    m-tri(770, 290)
    draw.content(P(793, 290), text(size: 10pt, fill: c-ink)[iso-dodecenes], anchor: "west")
    draw.line(P(757, 309), P(783, 309), stroke: lw-curve(c-grn))
    m-square(770, 309)
    draw.content(P(793, 309), text(size: 10pt, fill: c-ink)[n-aldehyde], anchor: "west")

    // 照片示意：金属搅拌轴与桨（竖直圆柱 + 水平管 + 斜支管）
    draw.rect(P(751, 28), P(891, 175), fill: rgb("#d4d6d8"), stroke: lw-axis)
    // 背景深浅
    draw.rect(P(751, 28), P(891, 80), fill: rgb("#e6e7e8"), stroke: none)
    draw.rect(P(751, 120), P(891, 175), fill: rgb("#c2c4c7"), stroke: none)
    // 竖直轴
    draw.rect(P(818, 28), P(860, 175), fill: rgb("#8d8f92"), stroke: stroke(paint: rgb("#4a4b4d"), thickness: 1pt))
    draw.rect(P(826, 28), P(838, 175), fill: rgb("#c9cbce"), stroke: none)
    draw.rect(P(850, 28), P(860, 175), fill: rgb("#707274"), stroke: none)
    // 水平支管（开口端朝左）
    draw.rect(P(790, 122), P(891, 156), fill: rgb("#85878a"), stroke: stroke(paint: rgb("#4a4b4d"), thickness: 1pt))
    draw.rect(P(790, 126), P(891, 136), fill: rgb("#b9bbbe"), stroke: none)
    draw.circle(P(790, 139), radius: (8 * u, 17 * u), fill: rgb("#3a3b3d"), stroke: stroke(paint: rgb("#9a9c9f"), thickness: 1.5pt))
    // 斜支管（左下）
    draw.line(P(810, 132), P(772, 152), P(765, 167), P(786, 172), P(824, 156), close: true, fill: rgb("#7c7e81"), stroke: stroke(paint: rgb("#4a4b4d"), thickness: 1pt))
    draw.circle(P(770, 161), radius: (9 * u, 8 * u), fill: rgb("#3a3b3d"), stroke: stroke(paint: rgb("#9a9c9f"), thickness: 1.2pt))
  }

  // ==================== 下左 ====================
  {
    axes(84, 505, 428, 851, 90, 849, 337)
    draw.content(P(27, 678), rotate(90deg, reflow: true, text(size: 13.5pt, fill: c-ink)[Saturation reaction mixture / -]), anchor: "center")
    poly(bl_co, lw-curve(c-gray))
    poly(bl_h2, lw-curve(c-org))
    for (x, y) in bl_co_m { m-diamond(x, y, c-gray) }
    for (x, y) in bl_h2_m { m-diamond(x, y, c-org) }
    legend-box(309, 625, 399, 708)
    draw.line(P(317, 646), P(341, 646), stroke: lw-curve(c-gray))
    m-diamond(329, 646, c-gray)
    draw.content(P(350, 646), text(size: 10pt, fill: c-ink)[CO], anchor: "west")
    draw.line(P(317, 668), P(341, 668), stroke: lw-curve(c-org))
    m-diamond(329, 668, c-org)
    draw.content(P(350, 668), text(size: 10pt, fill: c-ink)[H#sub[2]], anchor: "west")
  }

  // ==================== 下右 ====================
  {
    axes(546, 505, 891, 851, 552, 849, 337)
    draw.content(P(490, 678), rotate(90deg, reflow: true, text(size: 13.5pt, fill: c-ink)[Saturation reaction mixture / -]), anchor: "center")
    poly(br_co, lw-curve(c-gray))
    poly(br_h2, lw-curve(c-org))
    for (x, y) in br_co_m { m-diamond(x, y, c-gray) }
    for (x, y) in br_h2_m { m-diamond(x, y, c-org) }
    legend-box(770, 625, 862, 708)
    draw.line(P(778, 646), P(802, 646), stroke: lw-curve(c-gray))
    m-diamond(790, 646, c-gray)
    draw.content(P(811, 646), text(size: 10pt, fill: c-ink)[CO], anchor: "west")
    draw.line(P(778, 668), P(802, 668), stroke: lw-curve(c-org))
    m-diamond(790, 668, c-org)
    draw.content(P(811, 668), text(size: 10pt, fill: c-ink)[H#sub[2]], anchor: "west")
  }

  // 面板编号
  tag(38, 32, [a])
  tag(490, 32, [b])
})
