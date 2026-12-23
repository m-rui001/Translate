// =====================================================================
// 图 3.41 —— 由长链烯烃经“异构化 → 氢甲酰化 → 还原胺化”制长链胺的
//            三段式串联反应示意（Rh 催化）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_41.png（1059×326 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上为原点、y 向下），用 P(x, y) 换算为画布；
//   * 四个彩色圆角方块（红/灰/绿/蓝）用“矩形 + 半圆形凸耳”拼接，
//     还原原图彼此咬合的色块造型；
//   * 分子骨架式由手工线段/括号弧绘制，文字（n、m、7、Et、Rh 等）逐项标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布尺寸按原图比例 1059 : 326，宽 18 cm
#let u = 18 / 1059
#set page(width: 18cm, height: 326 * u * 1cm, margin: 0pt)
// 原图全图为无衬线字体（Arial）
#set text(font: ("Arial", "Noto Sans SC", "DejaVu Sans"), size: 10pt, lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// typed-smiles 分子绘制助手（CeTZ 分组缩放：键长 1cm×s，文字不随缩放）
//   x, y：分子中心（原图像素坐标）；s：缩放（键长 ≈ 0.9·s cm）；
//   fs：原子标签字号；rot：旋转角；extra：透传给 smiles-cetz 的附加参数。
// ---------------------------------------------------------------------
#let mol(smiles, x, y, s: 0.2, fs: 8pt, rot: 0deg, extra: (:)) = {
  draw.group({
    draw.translate(P(x, y))
    draw.scale(s)
    draw.rotate(rot)
    smiles-cetz(smiles, origin: (0, 0), color: false, font-size: fs, bond-stroke: 0.3pt, ..extra)
  })
}

// ---------------------------------------------------------------------
// 配色与线型（取自原图）
// ---------------------------------------------------------------------
#let c-red   = rgb("#EC2227") // 异构化段
#let c-gray  = rgb("#EBEBEA") // 中间体段（灰白）
#let c-green = rgb("#89C763") // 氢甲酰化段
#let c-blue  = rgb("#18AEE4") // 还原胺化段
#let c-edge  = rgb("#939598") // 色块轮廓灰
#let c-ink   = rgb("#231F20") // 分子骨架与文字

#let edge-st = stroke(paint: c-edge, thickness: 1.5pt)
#let chem-st = stroke(paint: c-ink, thickness: 1.3pt)

// 半圆形凸耳（实心圆 + 只画外凸一侧的圆弧轮廓）
//   (cx, cy)：圆心；r：半径；side："left"（向左凸）或 "right"（向右凸）
//   fill-color：填充色；弧线颜色固定为 c-edge
#let lobe(cx, cy, r, side, fill-color) = {
  // 实心圆（无描边，用于覆盖相邻色块）
  draw.circle(P(cx, cy), radius: r * u, fill: fill-color, stroke: none)
  // 只描外凸半圆：起点均为顶端（画布角 90°），
  // 向左凸经 180° 到底端（90°→270°），向右凸经 0° 到底端（90°→-90°）
  if side == "left" {
    draw.arc(P(cx, cy - r), start: 90deg, stop: 270deg,
      radius: (r * u, r * u), stroke: edge-st)
  } else {
    draw.arc(P(cx, cy - r), start: 90deg, stop: -90deg,
      radius: (r * u, r * u), stroke: edge-st)
  }
}

// 化学骨架括号：`side` 为 "left"（"(" 开口向右）或 "right"（")" 开口向左）
//   cx：括号中点横坐标；ytop/ybot：上下端纵坐标；rx：弧的横向半宽
#let paren(cx, ytop, ybot, rx, side) = {
  let ry = (ybot - ytop) / 2
  if side == "left" {
    draw.arc(P(cx, ytop), start: 90deg, stop: 270deg,
      radius: (rx * u, ry * u), stroke: chem-st)
  } else {
    draw.arc(P(cx, ytop), start: 90deg, stop: -90deg,
      radius: (rx * u, ry * u), stroke: chem-st)
  }
}

// 开口箭头（水平），`dir` = 1 向右、-1 向左
#let arrow-h(y, x0, x1, dir, size: 9) = {
  draw.line(P(x0, y), P(x1, y), stroke: chem-st)
  draw.line(P(x1, y), P(x1 - dir * size, y - size * 0.62), stroke: chem-st)
  draw.line(P(x1, y), P(x1 - dir * size, y + size * 0.62), stroke: chem-st)
}

// 化学式文字（无衬线黑色）
#let CT(body) = text(fill: c-ink, size: 10.5pt, body)

// =====================================================================
// 开始绘制
// =====================================================================
#context canvas({
  // 白色底板：铺满整页，固定画布边界
  draw.rect(P(0, 0), P(1059, 326), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 一、顶部三段的名称
  // -------------------------------------------------------------------
  draw.content(P(40, 21), anchor: "west", text(fill: c-ink, size: 10.5pt)[Isomerization])
  draw.content(P(367, 21), anchor: "west", text(fill: c-ink, size: 10.5pt)[Hydroformylation])
  draw.content(P(711, 21), anchor: "west", text(fill: c-ink, size: 10.5pt)[Reductive Amination])

  // -------------------------------------------------------------------
  // 二、主反应条带（四个咬合的圆角色块，y=42~141）
  // -------------------------------------------------------------------
  // 蓝色色块（最右段，先画以便绿色凸耳覆盖其左缘）
  draw.rect(P(540, 42), P(1044, 141), radius: 6 * u, fill: c-blue, stroke: edge-st)
  // 红色色块（最左段）
  draw.rect(P(13, 42), P(185, 141), radius: 6 * u, fill: c-red, stroke: edge-st)
  // 灰色色块
  draw.rect(P(192, 42), P(336, 141), radius: 6 * u, fill: c-gray, stroke: edge-st)
  // 灰色色块左端的凸耳（伸入红块）
  lobe(191, 92, 26, "left", c-gray)
  // 绿色色块
  draw.rect(P(339, 42), P(534, 141), radius: 6 * u, fill: c-green, stroke: edge-st)
  // 绿色色块左端凸耳（伸入灰块）与右端凸耳（伸入蓝块）
  lobe(332, 92, 26, "left", c-green)
  lobe(541, 92, 26, "right", c-green)

  // -------------------------------------------------------------------
  // 三、各段内的分子骨架式与反应条件
  // -------------------------------------------------------------------

  // ===== 3.1 红色段：异构化（n+m=6 的长链烯烃混合物） =====
  // 模型分子：5-癸烯 CH3(CH2)3CH=CH(CH2)3CH3，SMILES = CCCCC=CCCCC
  // 括号与下标 n/m 沿用原图的“重复单元”标注方式，叠放在骨架上方
  draw.content(P(86, 58), anchor: "center", text(fill: c-ink, size: 11pt, weight: "bold")[n+m=6])
  mol("CCCCC=CCCCC", 82, 93, s: 0.26, fs: 6.5pt)
  // 左括号 (…)_n 与右括号 (…)_m
  paren(52, 78, 108, 5.0, "left")
  paren(66, 78, 108, 5.0, "right")
  draw.content(P(59, 118), anchor: "center", text(fill: c-ink, size: 10.5pt)[n])
  paren(103, 78, 108, 5.0, "left")
  paren(117, 78, 108, 5.0, "right")
  draw.content(P(110, 118), anchor: "center", text(fill: c-ink, size: 10.5pt)[m])
  // 催化剂 [Rh] 与双向平衡箭头
  draw.content(P(178, 82), anchor: "center", text(fill: c-ink, size: 10.5pt)[[Rh]])
  arrow-h(98, 154, 207, 1, size: 9)
  arrow-h(104, 207, 150, -1, size: 9)

  // ===== 3.2 灰色段：端烯中间体 1-癸烯 CH2=CH-(CH2)7-CH3 =====
  // SMILES = C=CCCCCCCCC（10 个碳）
  mol("C=CCCCCCCCC", 266, 94, s: 0.24, fs: 6.5pt)
  // 重复单元括号 (…)_7 叠放在链中段
  paren(268, 79, 109, 4.5, "left")
  paren(285, 79, 109, 4.5, "right")
  draw.content(P(292, 117), anchor: "center", text(fill: c-ink, size: 10.5pt)[7])

  // ===== 3.3 绿色段：氢甲酰化生成十一醛 =====
  // 催化剂与气体条件
  draw.content(P(352, 75), anchor: "center", CT[[Rh]])
  arrow-h(93, 330, 397, 1, size: 10)
  draw.content(P(353, 106), anchor: "center", CT[CO/H₂])
  // 十一醛 H(O=)C–CH2–(CH2)7–CH3，按原图手绘骨架（O 在上、H 在左下、括号 (…)_7）
  draw.content(P(442, 63), anchor: "center", CT[O])
  // C=O 双键（两条平行竖线）
  draw.line(P(440.4, 74), P(440.4, 85), stroke: chem-st)
  draw.line(P(443.6, 74), P(443.6, 85), stroke: chem-st)
  draw.content(P(414, 103), anchor: "center", CT[H])
  draw.line(P(424, 98), P(442, 85), stroke: chem-st) // H–C
  // 单键链：C–CH2–CH2–(…)_7
  draw.line(P(442, 85), P(462, 103), stroke: chem-st)
  draw.line(P(462, 103), P(480, 93), stroke: chem-st)
  draw.line(P(480, 93), P(500, 103), stroke: chem-st)
  draw.line(P(500, 103), P(520, 93), stroke: chem-st)
  // 重复单元括号与下标 7
  paren(498, 88, 114, 4.5, "left")
  paren(510, 88, 114, 4.5, "right")
  draw.content(P(522, 111), anchor: "center", CT[7])

  // ===== 3.4 蓝色段：还原胺化（醛 + HN(Et)2 缩合生成烯胺，再氢化） =====
  // 胺（HN(Et)2）与水平平衡箭头
  draw.content(P(604, 56), anchor: "center", CT[HN(Et)₂])
  arrow-h(87, 585, 660, 1, size: 9)
  arrow-h(93, 660, 580, -1, size: 9)
  // 由胺指向平衡箭头的弯箭头（缩合加成）
  {
    let c1 = ((597, 64), (598, 72), (604, 80), (612, 86))
    for i in range(1, c1.len()) {
      draw.line(P(..c1.at(i - 1)), P(..c1.at(i)), stroke: stroke(paint: c-ink, thickness: 1.2pt))
    }
    draw.line(P(612, 86), P(603, 82), stroke: stroke(paint: c-ink, thickness: 1.2pt))
    draw.line(P(612, 86), P(608, 77), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  }
  // 由平衡箭头指向水的弯箭头（脱水）
  {
    let c2 = ((612, 94), (620, 102), (630, 110), (645, 115))
    for i in range(1, c2.len()) {
      draw.line(P(..c2.at(i - 1)), P(..c2.at(i)), stroke: stroke(paint: c-ink, thickness: 1.2pt))
    }
    draw.line(P(645, 115), P(635, 112), stroke: stroke(paint: c-ink, thickness: 1.2pt))
    draw.line(P(645, 115), P(641, 105), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  }
  // 副产物水
  draw.content(P(640, 127), anchor: "center", CT[H₂O])
  // 烯胺：N(Et)2–CH=CH–CH2–(CH2)7–CH3
  // 原图布局特殊（N(Et)2 位于 C 上方、H 在左下、重复单元用括号 (…)_7 表示），
  // 故直接按原图骨架手绘，而非整条链展开。
  draw.line(P(712, 75), P(712, 86), stroke: chem-st) // C–N(Et)2
  draw.content(P(712, 62), anchor: "center", CT[N(Et)₂])
  draw.content(P(688, 103), anchor: "center", CT[H])
  draw.line(P(698, 98), P(712, 86), stroke: chem-st) // H–C
  // C=C 双键（两条平行线，法向各偏移 1.6 px）
  draw.line(P(710.9, 86.7), P(730.9, 103.7), stroke: chem-st)
  draw.line(P(713.1, 85.3), P(733.1, 102.3), stroke: chem-st)
  // 单键链：C=C–CH2–CH2–(…)_7
  draw.line(P(732, 103), P(748, 93), stroke: chem-st)
  draw.line(P(748, 93), P(770, 103), stroke: chem-st)
  draw.line(P(770, 103), P(790, 93), stroke: chem-st)
  // 重复单元括号与下标 7
  paren(761, 88, 114, 4.5, "left")
  paren(781, 88, 114, 4.5, "right")
  draw.content(P(792, 111), anchor: "center", CT[7])
  // 还原步骤箭头与条件
  arrow-h(86, 808, 893, 1, size: 11)
  draw.content(P(847, 73), anchor: "center", CT[[Rh]])
  draw.content(P(847, 101), anchor: "center", CT[H₂])
  // 产物胺：(Et)2N–CH(H)–CH2–CH2–(CH2)7–CH3，同样按原图手绘骨架
  draw.line(P(947, 75), P(947, 83), stroke: chem-st) // C–N(Et)2
  draw.content(P(947, 62), anchor: "center", CT[N(Et)₂])
  draw.content(P(923, 103), anchor: "center", CT[H])
  draw.line(P(933, 98), P(947, 84), stroke: chem-st) // H–C
  // 单键链：C–CH2–CH2–(…)_7
  draw.line(P(947, 83), P(966, 103), stroke: chem-st)
  draw.line(P(966, 103), P(987, 92), stroke: chem-st)
  draw.line(P(987, 92), P(1005, 103), stroke: chem-st)
  draw.line(P(1005, 103), P(1025, 94), stroke: chem-st)
  // 重复单元括号与下标 7
  paren(998, 88, 114, 4.5, "left")
  paren(1015, 88, 115, 4.5, "right")
  draw.content(P(1027, 111), anchor: "center", CT[7])

  // -------------------------------------------------------------------
  // 四、底部的两条反应阶段大括号与名称
  // -------------------------------------------------------------------
  let br = stroke(paint: c-ink, thickness: 1.6pt)
  // 第一层：异构化 + 氢甲酰化 → “Isomerizing Hydroformylation”（x=12~532）
  draw.line(
    P(12, 150), P(12, 172), P(20, 177.5), P(255, 177.5), P(273.5, 196.5),
    P(293, 177.5), P(524, 177.5), P(532, 172), P(532, 150),
    stroke: br,
  )
  draw.content(P(287, 214), anchor: "center", text(fill: c-ink, size: 12pt)[Isomerizing Hydroformylation])
  // 第二层：三段总反应 → “Hydroaminomethylation”（x=187~1044）
  draw.line(
    P(187, 213), P(187, 258), P(193, 263.5), P(599, 263.5), P(617.5, 282),
    P(636, 263.5), P(1038, 263.5), P(1044, 258), P(1044, 235),
    stroke: br,
  )
  draw.content(P(627, 294), anchor: "center", text(fill: c-ink, size: 12pt)[Hydroaminomethylation])
})
