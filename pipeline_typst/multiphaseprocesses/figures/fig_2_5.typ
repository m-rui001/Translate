// =====================================================================
// 图 2.5 —— 二元液-液体系的三种相图类型（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_2_5.png（1013×345 px）
//
// 三个子图 (a)(b)(c)：
//   (a) 上部临界溶解温度 UCST（帽形两相区）
//   (b) 下部临界溶解温度 LCST（碗形两相区）
//   (c) UCST/LCST 闭合两相区（卵形）
// 每个子图：方框坐标轴 + 灰色两相区 + 若干水平结线（tie line）+ 纵轴 T 箭头、
// 横轴 x_i 箭头与 0/1 端点标记。
//
// 坐标沿用原图像素（左上为原点，y 向下），由 P(x, y) 换算到画布坐标（cm）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：1013 : 345，宽 20 cm
#let u = 20 / 1013
#set page(width: 20cm, height: 345 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 原图像素长度 → Typst 长度
#let L(px) = px * u * 1cm

// 调色板（取自原图）
#let c-gray = rgb("#BBBDC0") // 两相区灰色
#let c-ink  = rgb("#221F20") // 线条与文字

// 常用线宽
#let sw-frame = stroke(paint: c-ink, thickness: L(2.2)) // 坐标框
#let sw-reg   = stroke(paint: c-ink, thickness: L(2.2)) // 两相区边界
#let sw-tie   = stroke(paint: c-ink, thickness: L(2.2)) // 结线
#let sw-axis  = stroke(paint: c-ink, thickness: L(1.8)) // 坐标轴箭头

// ---------------------------------------------------------------------
// 通用构件
// ---------------------------------------------------------------------
// 开放 V 形箭头（用于 T 轴、x 轴）：tip 为箭尖，dx,dy 为方向，len 为翼长，hw 为半宽
#let open-arrow(tip-x, tip-y, dx, dy, len, hw) = {
  let bx = tip-x - dx * len
  let by = tip-y - dy * len
  let px = -dy
  let py = dx
  draw.line(P(tip-x, tip-y), P(bx + px * hw, by + py * hw), stroke: sw-axis)
  draw.line(P(tip-x, tip-y), P(bx - px * hw, by - py * hw), stroke: sw-axis)
}

// 单个子图的公共框架：
//   fx：坐标框左边界 x；fx+252 为右边界；框上下边界为 y=60 与 y=296
//   axis-dx：该子图横轴端点/标记相对 (a) 子图的水平偏移
//   (a) 子图横轴偏移为 0；(b) 为 +333；(c) 为 +676
#let panel-frame(fx, axis-dx) = {
  // 坐标方框
  draw.rect(P(fx, 60), P(fx + 252, 296), fill: none, stroke: sw-frame)
  // 纵轴 T：上方竖直箭头 + 左侧旋转的“T”
  let ax = fx - 24
  draw.line(P(ax, 118), P(ax, 74), stroke: sw-axis)
  open-arrow(ax, 70, 0, -1, 9, 6)
  draw.content(
    P(ax, 134),
    anchor: "center",
    rotate(-90deg, reflow: true, text(font: "Times New Roman", style: "italic", size: L(17), fill: c-ink)[T]),
  )
  // 横轴标记：0、x_i、右箭头、1
  draw.content(P(70 + axis-dx, 312), anchor: "center", text(font: "Times New Roman", style: "italic", size: L(17), fill: c-ink)[0])
  draw.content(P(319 + axis-dx, 312), anchor: "center", text(font: "Times New Roman", style: "italic", size: L(17), fill: c-ink)[1])
  draw.content(
    P(163 + axis-dx, 315),
    anchor: "center",
    text(font: "Times New Roman", style: "italic", size: L(17), fill: c-ink)[x#text(size: L(11), baseline: -0.28em, [i])],
  )
  // x 轴方向箭头（自 x_i 右侧向右）
  draw.line(P(183 + axis-dx, 312), P(228 + axis-dx, 312), stroke: sw-axis)
  open-arrow(232 + axis-dx, 312, 1, 0, 9, 6)
}

// 面板编号圆圈（斜体小写字母）
#let panel-letter(cx, letter) = {
  draw.circle(P(cx, 30), radius: 18 * u, fill: none, stroke: stroke(paint: c-ink, thickness: L(2.2)))
  draw.content(
    P(cx, 31),
    anchor: "center",
    text(font: "Times New Roman", style: "italic", weight: "bold", size: L(20), fill: c-ink, letter),
  )
}

// 水平结线：给定 y 与该高度上两相区的左右端点 x
#let tie(y, x0, x1) = draw.line(P(x0, y), P(x1, y), stroke: sw-tie)

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满整张原图范围，固定画布边界
  draw.rect(P(0, 0), P(1013, 345), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 子图 (a)：UCST 帽形两相区
  // -------------------------------------------------------------------
  panel-letter(30, [a])
  panel-frame(71, 0)
  // 两相区：自左下角沿左侧曲线升至顶部 (107,102)，再沿右侧曲线降至右下角 (209,296)，底边闭合
  draw.catmull(
    P(93, 296), P(92, 280), P(91, 262), P(90, 242), P(89, 222), P(88, 202),
    P(87, 182), P(87, 162), P(88, 146), P(90, 130), P(94, 116), P(99, 108),
    P(107, 102), P(117, 105), P(130, 111), P(144, 118), P(156, 126), P(166, 138),
    P(178, 152), P(186, 166), P(192, 178), P(197, 192), P(201, 206), P(203, 220),
    P(205, 240), P(207, 262), P(208, 280), P(209, 296),
    fill: c-gray,
    stroke: sw-reg,
    tension: 0.45,
  )
  // 五条结线（端点按该高度处灰区边界重新取样，避免伸出边界）
  tie(129.5, 90, 159)
  tie(161.5, 89, 182)
  tie(196.5, 90, 197)
  tie(234.5, 90, 202)
  tie(269.5, 93, 205)
  draw.content(P(116, 82), anchor: "center", text(size: L(18), fill: c-ink)[UCST])

  // -------------------------------------------------------------------
  // 子图 (b)：LCST 碗形两相区
  // -------------------------------------------------------------------
  panel-letter(362, [b])
  panel-frame(404, 333)
  // 两相区：顶部贴着坐标框上边 y=61，两侧向下收拢成碗底 (538,227)
  draw.catmull(
    P(468, 61), P(468, 78), P(470, 100), P(471, 118), P(472, 134), P(474, 150),
    P(476, 164), P(480, 182), P(487, 196), P(496, 208), P(507, 218), P(519, 223),
    P(528, 226), P(538, 227), P(548, 226), P(558, 223), P(571, 214), P(580, 206),
    P(589, 194), P(596, 178), P(600, 160), P(602, 140), P(603, 110), P(603, 61),
    fill: c-gray,
    stroke: sw-reg,
    tension: 0.45,
  )
  // 六条结线（最下面一条位于碗底附近；端点收至该高度处的曲线内）
  tie(86.5, 471, 601)
  tie(120.5, 473, 600)
  tie(151.5, 476, 598)
  tie(178.5, 481, 593)
  tie(209.5, 498, 575)
  tie(225, 525, 551)
  draw.content(P(543, 240), anchor: "center", text(size: L(18), fill: c-ink)[LCST])

  // -------------------------------------------------------------------
  // 子图 (c)：UCST + LCST 闭合卵形两相区
  // -------------------------------------------------------------------
  panel-letter(704, [c])
  panel-frame(747, 676)
  // 闭合两相区：顶部 (824,90) → 右侧 → 底部 (831,252) → 左侧 → 回到顶部
  draw.catmull(
    P(824, 90), P(834, 92), P(845, 100), P(855, 112), P(862, 124), P(867, 138),
    P(872, 152), P(876, 166), P(878, 180), P(878, 194), P(875, 206), P(870, 218),
    P(864, 228), P(857, 238), P(848, 246), P(839, 250), P(831, 252),
    P(825, 250), P(817, 244), P(811, 236), P(804, 224), P(799, 210), P(796, 196),
    P(795, 180), P(795, 164), P(796, 150), P(798, 136), P(801, 122), P(806, 110),
    P(812, 100), P(818, 94),
    close: true,
    fill: c-gray,
    stroke: sw-reg,
    tension: 0.45,
  )
  // 七条结线（端点按卵形边界该高度处重新取样，消除原稿左侧伸出）
  tie(112.5, 805, 855)
  tie(130.5, 800, 862)
  tie(152.5, 798, 869)
  tie(174.5, 798, 875)
  tie(190.5, 799, 876)
  tie(211.5, 801, 871)
  tie(231.5, 810, 860)
  draw.content(P(815, 80), anchor: "center", text(size: L(18), fill: c-ink)[UCST])
  draw.content(P(835, 268), anchor: "center", text(size: L(18), fill: c-ink)[LCST])
})
