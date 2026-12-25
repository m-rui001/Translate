// =====================================================================
// 图 4.24 —— 两自由度（上/下质量块）隔振系统的力学模型：(a) 完整模型；(b) 受力图
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-24.png（634×598 px）
// (a) 上部质量 m_u（顶部附加质量 m_add）夹在两侧导轨之间，经弹簧 k(z_r) 与
//     阻尼器 b(ż_r) 连接下部质量 m_l；m_l 再经弹簧 k_ef 支承于地面，
//     支承面与地面之间的间隙为 h；左右布置 z_u、z_l 位移基准。
// (b) 同一系统去掉弹簧阻尼器后的受力图：上、下两段内力 F_sd，地面支承力 F_ef，
//     重力加速度 g 向下。
// 坐标沿用原图像素（左上原点，y 向下），几何尺寸由原图量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 634
#set page(width: 11cm, height: 598 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 实心三角箭头头部：(x,y) → (tx,ty)
#let head(x, y, tx, ty, size: 9) = {
  let dx = tx - x
  let dy = ty - y
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let px = -uy
  let py = ux
  let bx = tx - ux * size
  let by = ty - uy * size
  let hw = size * 0.4
  draw.line(
    P(tx, ty),
    P(bx + px * hw, by + py * hw),
    P(bx - px * hw, by - py * hw),
    close: true,
    fill: c-ink,
    stroke: none,
  )
}

// 带箭头线段
#let arrow-line(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.1pt + c-ink)
  head(x0, y0, x1, y1)
}

// 倾斜剖面线（wall/ground hatching）：沿线段 (x0,y0)-(x1,y1) 产生向右下的短斜线
#let hatches(x0, y0, x1, y1, step: 7, len: 8) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let n = int(L / step)
  for i in range(n + 1) {
    let t = i / n
    let x = x0 + dx * t
    let y = y0 + dy * t
    // 斜线方向：右下方（x+len*0.7, y+len*0.7）
    draw.line(P(x, y), P(x + len * 0.7, y + len * 0.7), stroke: 0.8pt + c-ink)
  }
}

// 地面符号：水平线 + 下方斜剖面线
#let ground(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.2pt + c-ink)
  hatches(x0, y, x1, y, step: 6, len: 8)
}

// 小圆圈铰接点
#let joint(x, y) = draw.circle(P(x, y), radius: 4.5 * u, fill: white, stroke: 1.0pt + c-ink)

// 竖直弹簧：中心 x，顶端 y0，底端 y1，半幅 amp，半周期数 n
#let spring(x, y0, y1, amp: 11, n: 11) = {
  let pts = ((x, y0),)
  for i in range(n) {
    let t = (i + 0.5) / n
    let y = y0 + (y1 - y0) * t
    let s = if calc.even(i) { 1 } else { -1 }
    pts.push((x + s * amp, y))
  }
  pts.push((x, y1))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c-ink)
}

// 质量块矩形 + 内部居中文字 + 质点小圆点
#let mass-block(x0, y0, x1, y1, label, dot-x, dot-y) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.3pt + c-ink)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 - 3), label, anchor: "center")
  draw.circle(P(dot-x, dot-y), radius: 1.8 * u, fill: c-ink, stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(634, 598), fill: white, stroke: none)

  // =================== (a) 完整力学模型 ===================
  // 两侧导轨（墙）
  draw.line(P(114, 20), P(114, 165), stroke: 1.4pt + c-ink)
  draw.line(P(123, 20), P(123, 165), stroke: 1.0pt + c-ink)
  hatches(114, 22, 114, 163, step: 8, len: 11)
  draw.line(P(267, 20), P(267, 165), stroke: 1.4pt + c-ink)
  draw.line(P(276, 20), P(276, 165), stroke: 1.0pt + c-ink)
  // 右墙剖面线朝右（单独画）
  for i in range(19) {
    let y = 24 + i * 7.6
    draw.line(P(276, y), P(287, y - 5), stroke: 0.8pt + c-ink)
  }

  // 上部质量块与附加质量
  draw.rect(P(176, 26), P(216, 54), fill: white, stroke: 1.3pt + c-ink)
  draw.circle(P(196, 43), radius: 1.8 * u, fill: c-ink, stroke: none)
  draw.content(P(196, 13), text(size: 8.5pt)[$m_"add"$], anchor: "center")
  mass-block(123, 54, 265, 142, text(size: 9pt)[$m_u$], 196, 97)

  // 下部质量块
  mass-block(123, 305, 265, 392, text(size: 9pt)[$m_l$], 195, 350)

  // z_u、z_l 位移基准
  ground(35, 88, 134)
  arrow-line(48, 134, 48, 114)
  draw.line(P(48, 113), P(123, 113), stroke: 0.8pt + c-ink)
  draw.content(P(14, 118), text(size: 9pt)[$z_u$], anchor: "center")
  ground(35, 88, 407)
  arrow-line(48, 407, 48, 387)
  draw.line(P(48, 386), P(123, 386), stroke: 0.8pt + c-ink)
  draw.content(P(14, 390), text(size: 9pt)[$z_l$], anchor: "center")

  // 上、下质量块之间的弹簧（x=178）与阻尼器（x=214）
  joint(178, 147)
  joint(178, 301)
  draw.line(P(178, 152), P(178, 172), stroke: 1.1pt + c-ink)
  spring(178, 172, 252, amp: 11, n: 11)
  draw.line(P(178, 252), P(178, 296), stroke: 1.1pt + c-ink)
  draw.content(P(138, 207), text(size: 9pt)[$k(z_r)$], anchor: "center")

  joint(214, 147)
  joint(214, 301)
  draw.line(P(214, 152), P(214, 201), stroke: 1.1pt + c-ink)
  // 阻尼器：活塞板 + 开口杯
  draw.line(P(203, 201), P(225, 201), stroke: 1.8pt + c-ink)
  draw.line(P(203, 196), P(203, 230), stroke: 1.1pt + c-ink)
  draw.line(P(225, 196), P(225, 230), stroke: 1.1pt + c-ink)
  draw.line(P(203, 230), P(225, 230), stroke: 1.1pt + c-ink)
  draw.line(P(214, 230), P(214, 296), stroke: 1.1pt + c-ink)
  draw.content(P(252, 207), text(size: 9pt)[$b (dot(z)_r)$], anchor: "center")

  // 下部质量块下方的隔振弹簧 k_ef 与支承面、间隙 h
  joint(195, 396)
  draw.line(P(195, 400), P(195, 420), stroke: 1.1pt + c-ink)
  spring(195, 420, 476, amp: 11, n: 11)
  draw.line(P(195, 476), P(195, 487), stroke: 1.1pt + c-ink)
  joint(195, 490)
  draw.line(P(167, 490), P(224, 490), stroke: 1.3pt + c-ink)
  draw.content(P(240, 461), text(size: 9pt)[$k_"ef"$], anchor: "center")
  // 间隙 h 的尺寸标注
  draw.line(P(58, 490), P(133, 490), stroke: 0.7pt + c-ink)
  draw.line(P(58, 525), P(133, 525), stroke: 0.7pt + c-ink)
  draw.line(P(68, 490), P(68, 525), stroke: 0.8pt + c-ink)
  draw.line(P(62, 498), P(74, 492), stroke: 0.8pt + c-ink)
  draw.line(P(62, 533), P(74, 527), stroke: 0.8pt + c-ink)
  draw.content(P(38, 511), text(size: 10pt)[$h$], anchor: "center")
  ground(132, 258, 525)
  draw.content(P(195, 570), text(size: 9.5pt)[(a)], anchor: "center")

  // =================== (b) 受力图 ===================
  // 块体（无导轨）
  draw.rect(P(502, 26), P(543, 54), fill: white, stroke: 1.3pt + c-ink)
  draw.circle(P(523, 41), radius: 1.8 * u, fill: c-ink, stroke: none)
  draw.content(P(523, 13), text(size: 8.5pt)[$m_"add"$], anchor: "center")
  mass-block(449, 54, 592, 142, text(size: 9pt)[$m_u$], 523, 97)
  mass-block(449, 305, 592, 392, text(size: 9pt)[$m_l$], 521, 350)

  // z_u、z_l
  ground(345, 398, 134)
  arrow-line(358, 134, 358, 114)
  draw.line(P(358, 113), P(449, 113), stroke: 0.8pt + c-ink)
  draw.content(P(330, 118), text(size: 9pt)[$z_u$], anchor: "center")
  ground(345, 398, 407)
  arrow-line(358, 407, 358, 387)
  draw.line(P(358, 386), P(449, 386), stroke: 0.8pt + c-ink)
  draw.content(P(330, 390), text(size: 9pt)[$z_l$], anchor: "center")

  // 上、下两段内力 F_sd（上段向上，下段向下）
  arrow-line(523, 214, 523, 150)
  draw.content(P(560, 172), text(size: 9pt)[$F_"sd"$], anchor: "center")
  arrow-line(523, 214, 523, 298)
  draw.content(P(560, 273), text(size: 9pt)[$F_"sd"$], anchor: "center")

  // 重力加速度 g（右侧向下箭头）
  arrow-line(621, 178, 621, 250)
  draw.content(P(604, 214), text(size: 9pt)[$g$], anchor: "center")

  // 地面支承力 F_ef（向上）
  arrow-line(523, 470, 523, 400)
  draw.content(P(560, 443), text(size: 9pt)[$F_"ef"$], anchor: "center")

  draw.content(P(523, 570), text(size: 9.5pt)[(b)], anchor: "center")
})
