// =====================================================================
// 图 3.13 —— 正庚烷 / 离子液体体系的压力-组成（p–x）相图
//   面板 (a)：UCST 型液-液相平衡，橙色三角为实验数据（固相/液相？）、
//             绿色星形为另一组数据，绿色实线为关联曲线，橙色虚线为另一关联曲线；
//   面板 (b)：同一体系在另一温度下的 p–x 图，蓝色菱形与蓝色实线，
//             两条蓝色竖线标出三相区/临界组成的范围。
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_13.png（1014×463 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上为原点、y 向下），用 P(x, y) 换算为画布；
//   * 数据点坐标由原图逐点量取后写入，形状分别用三角形/星形/菱形函数复用；
//   * 面板 a 与 b 的坐标框尺寸相同（375×284 px），仅横坐标平移 514 px。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 1014 : 463，宽 18 cm
#let u = 18 / 1014
#set page(width: 18cm, height: 463 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色（取自原图）与线型
// ---------------------------------------------------------------------
#let c-ink    = rgb("#231F20")
#let c-orange = rgb("#FDBD29") // 三角形数据点 / 橙色虚线
#let c-green  = rgb("#89C763") // 星形数据点（实心）/ 绿色曲线
#let c-blue   = rgb("#0EAEE5") // 菱形数据点 / 蓝色曲线
#let sw-curve = 0.9pt          // 曲线线宽
#let sw-mark  = 0.9pt          // 标记描边线宽
#let ink = stroke(paint: c-ink, thickness: sw-mark)

// ---------------------------------------------------------------------
// 基础图元
// ---------------------------------------------------------------------

// 正三角形标记（尖端向上）：中心 (cx, cy)，`filled` 为真填橙色，否则白底描边
#let tri(cx, cy, filled: true) = {
  let w = 6.5
  let h1 = 7.0 // 顶点到中心
  let h2 = 5.2 // 中心到底边
  draw.line(
    P(cx, cy - h1),
    P(cx - w, cy + h2),
    P(cx + w, cy + h2),
    close: true,
    fill: if filled { c-orange } else { white },
    stroke: ink,
  )
}

// 五角星标记：外半径 8.2 px、内半径 3.5 px；`filled` 为真填绿色，否则白底
#let star(cx, cy, filled: true) = {
  let pts = ()
  for i in range(0, 10) {
    let r = if calc.even(i) { 8.2 } else { 3.5 }
    let a = (-90 + i * 36) * 1deg
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(
    ..pts,
    close: true,
    fill: if filled { c-green } else { white },
    stroke: ink,
  )
}

// 菱形（正方形旋转 45°）标记：半对角线 r = 7.5 px；`filled` 为真填蓝色
#let diamond(cx, cy, filled: true) = {
  let r = 7.5
  draw.line(
    P(cx, cy - r),
    P(cx + r, cy),
    P(cx, cy + r),
    P(cx - r, cy),
    close: true,
    fill: if filled { c-blue } else { white },
    stroke: ink,
  )
}

// 折线 / 平滑曲线：输入像素点数组
#let poly(pts, col, thickness: sw-curve, dash: none) = {
  let st = if dash == none {
    stroke(paint: col, thickness: thickness)
  } else {
    stroke(paint: col, thickness: thickness, dash: (4pt, 3pt))
  }
  for i in range(1, pts.len()) {
    let a = pts.at(i - 1)
    let b = pts.at(i)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st)
  }
}

// 面板编号圆圈（斜体小写字母）
#let panel-tag(cx, letter) = {
  draw.circle(P(cx, 30), radius: 18 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P(cx, 30), anchor: "center", text(font: "Times New Roman", size: 13pt, style: "italic", weight: "bold", fill: c-ink, letter))
}

// ---------------------------------------------------------------------
// 公共坐标轴局部
// ---------------------------------------------------------------------

// 坐标框 + 刻度 + 面板 (a) 型纵坐标标注（0, 0.02, 0.04, 0.06）
//   x0：坐标框左边界像素；panel-a 用 x0 = 102；面板 b 的刻度标注另行绘制
#let frame-and-ticks(x0, panel-b: false) = {
  // 坐标框
  draw.rect(P(x0, 84), P(x0 + 375, 368), stroke: stroke(paint: c-ink, thickness: 1.1pt), fill: none)
  // 横轴刻度：主刻度每 0.2（长 12 px 向上），次刻度每 0.1（长 6 px）
  for i in range(0, 11) {
    let x = x0 + i * 37.5
    let len = if calc.even(i) { 12 } else { 6 }
    draw.line(P(x, 368), P(x, 368 - len), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    // 上边框同样带刻度（原图顶部/底部均有）
    draw.line(P(x, 84), P(x, 84 + len), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  }
  // 纵轴刻度：
  //   面板 a 每 0.01 一格（y = 103..368，间距 37.86 px；顶部 84 为 0.075）
  //   面板 b 每 0.05 一格（主刻度 0.1 长 13 px，次刻度 0.05 长 6 px）
  if panel-b {
    for i in range(0, 10) {
      let y = 368 - i * 30.93
      let len = if calc.even(i) { 13 } else { 6 }
      draw.line(P(x0, y), P(x0 + len, y), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    }
  } else {
    for i in range(0, 8) {
      let y = 368 - i * 37.86
      let len = if calc.even(i) { 12 } else { 6 }
      draw.line(P(x0, y), P(x0 + len, y), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    }
  }
}

// 横轴 0、0.2…1 的数字标注（面板 a 与 b 共用；`x0` 为左边界）
#let x-tick-labels(x0) = {
  for i in range(0, 6) {
    let x = x0 + i * 75
    let s = if i == 0 { [0] } else if i == 5 { [1] } else { [#(i * 2 / 10)] }
    draw.content(P(x, 395), anchor: "center", text(fill: c-ink, s))
  }
  // 横轴标题 x_{n-heptane}
  draw.content(
    P(x0 + 187.5, 438),
    anchor: "center",
    text(fill: c-ink, size: 14pt)[#text(style: "italic")[x]#sub[#text(size: 10pt)[正庚烷]]],
  )
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满整页，固定画布边界
  draw.rect(P(0, 0), P(1014, 463), fill: white, stroke: none)

  // ===================================================================
  // 面板 (a)：x0 = 102（数据范围：x 0→1 ↔ 102→477；p 0→0.075 ↔ 368→84）
  // ===================================================================
  {
    let x0 = 102
    panel-tag(30, [a])
    frame-and-ticks(x0)
    x-tick-labels(x0)

    // 纵轴标题 "p / MPa"（位于左上角）与纵刻度的数字标注
    draw.content(P(50, 88), anchor: "center", text(fill: c-ink, size: 11pt)[p / MPa])
    draw.content(P(84, 141), anchor: "east", text(fill: c-ink)[0.06])
    draw.content(P(84, 217), anchor: "east", text(fill: c-ink)[0.04])
    draw.content(P(84, 293), anchor: "east", text(fill: c-ink)[0.02])
    draw.content(P(84, 368), anchor: "east", text(fill: c-ink)[0])

    // --- 绿色实线：水平线 p≈0.021（y=287）、左右竖线（x=117.5 / 461）及右下弧线 ---
    let cg = c-green
    draw.line(P(117.5, 84), P(117.5, 287), stroke: stroke(paint: cg, thickness: sw-curve))
    draw.line(P(461, 84), P(461, 287), stroke: stroke(paint: cg, thickness: sw-curve))
    draw.line(P(117.5, 287), P(461, 287), stroke: stroke(paint: cg, thickness: sw-curve))
    // 下方绿色弧线：自左下角 (102, 357) 沿底部缓升到 (461, 287)
    poly((
      (102, 357), (117, 361), (145, 360), (205, 358), (265, 356), (325, 351),
      (365, 345), (385, 340), (405, 332), (425, 319), (445, 299), (461, 287),
    ), cg)

    // --- 橙色虚线：顶部水平（y=129）、左右竖线（x=131 / 448）及上升的虚线曲线 ---
    let co = c-orange
    draw.line(P(131, 84), P(131, 129), stroke: stroke(paint: co, thickness: sw-curve, dash: (4pt, 3pt)))
    draw.line(P(448, 84), P(448, 129), stroke: stroke(paint: co, thickness: sw-curve, dash: (4pt, 3pt)))
    draw.line(P(131, 129), P(448, 129), stroke: stroke(paint: co, thickness: sw-curve, dash: (4pt, 3pt)))
    // 橙色虚线曲线：自左下 (102, 349) 向右上弯至 (456, 129)
    poly((
      (102, 349), (150, 342), (195, 337), (240, 332), (285, 321), (310, 315),
      (330, 308), (350, 298), (370, 286), (390, 272), (410, 254), (430, 214),
      (440, 190), (450, 155), (456, 129),
    ), co, dash: true)

    // --- 橙色三角形数据点（实心） ---
    // 左分支（自上而下）
    let tris-a = (
      (124, 143.5), (126.5, 153), (114.9, 213.3), (111.2, 254.4), (109.2, 274.6),
      (106.8, 295.1), (103.2, 321.4), (101.1, 345.9),
      // 右分支
      (446.3, 138.2), (444.6, 152.4), (427.6, 213.4), (412.8, 254.4), (400.9, 274.5),
      (381.4, 295.7), (321.4, 321.6),
    )
    for (x, y) in tris-a {
      tri(x, y)
    }
    // 顶部右端重叠的一排三角形（x≈0.95~1.0）
    for (x, y) in (
      (456.3, 130.6), (461, 129.5), (464.5, 129), (468, 128.5), (471.5, 129),
      (475, 129.5), (478.5, 130.5), (481, 131.5),
    ) {
      tri(x, y)
    }
    // 左端上方两个空心三角形
    tri(130.5, 133, filled: false)
    // 右端上方两个空心三角形
    tri(440, 127, filled: false)
    tri(447.5, 125.5, filled: false)

    // --- 绿色五角星数据点 ---
    // 左分支下部（实心与空心交替）
    star(119, 289, filled: false)
    star(116, 301.5)
    star(112, 315.5)
    star(110, 324, filled: false)
    star(107.5, 334.5)
    star(105, 342, filled: false)
    star(104, 353)
    star(104, 364, filled: false)
    // 右分支：沿 y≈287 水平排列（空心星 + 最右端实心星）
    star(446, 287, filled: false)
    star(460, 287, filled: false)
    star(465, 288, filled: false)
    star(469, 288, filled: false)
    star(473, 288.5, filled: false)
    star(477, 289)
  }

  // ===================================================================
  // 面板 (b)：x0 = 616（与面板 a 等宽，横移 514 px）
  // ===================================================================
  {
    let x0 = 616
    panel-tag(531, [b])
    frame-and-ticks(x0, panel-b: true)
    // 纵轴标题 p / MPa（面板 b 同样位于左上角）
    draw.content(P(564, 88), anchor: "center", text(fill: c-ink, size: 11pt)[p / MPa])
    x-tick-labels(x0)

    // 纵轴刻度标注：0、0.1、0.2、0.3、0.4（对应 y = 368、306、245、183、121）
    draw.content(P(597, 368), anchor: "east", text(fill: c-ink)[0])
    draw.content(P(597, 306), anchor: "east", text(fill: c-ink)[0.1])
    draw.content(P(597, 245), anchor: "east", text(fill: c-ink)[0.2])
    draw.content(P(597, 183), anchor: "east", text(fill: c-ink)[0.3])
    draw.content(P(597, 121), anchor: "east", text(fill: c-ink)[0.4])

    // --- 两条蓝色竖直组成线（x≈0.285 与 x≈0.73） ---
    let cb = c-blue
    draw.line(P(723, 84), P(723, 156), stroke: stroke(paint: cb, thickness: sw-curve))
    draw.line(P(891, 84), P(891, 156), stroke: stroke(paint: cb, thickness: sw-curve))

    // --- 蓝色实线：左侧陡升曲线（自左轴 p≈0.058 升至平台） ---
    poly((
      (616, 336), (620, 318), (624, 300), (628, 282), (632, 265), (637, 249),
      (643, 235), (650, 221), (658, 208), (667, 196), (677, 185), (688, 175),
      (700, 167), (712, 163), (725, 161.5),
    ), cb)
    // 平台段
    draw.line(P(725, 161.5), P(991, 161.5), stroke: stroke(paint: cb, thickness: sw-curve))
    // 下方缓升的曲线（自左轴 p≈0.045 经右下方升至临界区）
    poly((
      (616, 339), (650, 333), (690, 328), (730, 324), (770, 319), (800, 311),
      (830, 301), (850, 292), (870, 280), (885, 268), (895, 258), (905, 245),
      (915, 230), (925, 213), (933, 198), (940, 185), (947, 175), (955, 168),
      (965, 164), (980, 162), (991, 161),
    ), cb)

    // --- 空心菱形（分别位于左、右竖线底端附近及右侧平台 x≈0.84 处） ---
    diamond(721, 162, filled: false)
    diamond(878, 161, filled: false)
    diamond(931, 160, filled: false)

    // --- 蓝色实心菱形数据点 ---
    // 左分支（自下向上，密集段按原图叠置）
    for (x, y) in (
      (630, 285), (639.5, 256.5), (642, 247), (653.5, 220.5), (664, 202),
      (672.5, 188.5), (681.3, 177.7), (689, 169), (697, 163), (703, 159),
      (707, 155), (713, 155), (726.5, 159.5), (731.7, 155.3),
    ) {
      diamond(x, y)
    }
    // 平台段（y≈157.5）的数据点
    for (x, y) in (
      (770.5, 157.5), (806.5, 157.5), (857.5, 157.5), (866, 158), (870.6, 159.7),
      (891, 159.5), (913.5, 157.5),
    ) {
      diamond(x, y)
    }
    // 右上方重叠密集的一簇（x≈0.82~1.0）
    for (x, y) in (
      (922, 159.5), (929, 158), (935, 155), (941, 160), (946, 159), (952, 158),
      (958, 158), (964, 158), (970, 158), (976, 158), (982, 158), (988, 158),
      (993, 158),
    ) {
      diamond(x, y)
    }
    // 右分支（自平台向下延伸）
    for (x, y) in (
      (947, 177), (941.9, 188), (937, 202), (929.5, 220.5), (914, 234),
      (915.5, 246.5), (914.5, 256.5), (894.5, 284.5),
    ) {
      diamond(x, y)
    }
  }
})
