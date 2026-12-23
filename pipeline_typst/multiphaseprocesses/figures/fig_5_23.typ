// =====================================================================
// 图 5.23 —— 液塞（liquid slug）内气液两相流动与荧光强度的三维可视化
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_23.png（1022×620 px）
//
// 画面构成：
//   * 一段沿 z 方向倾斜的圆管：左端为气泡（air bubble），右侧为液塞
//     （liquid slug），管内用伪彩色显示归一化荧光强度；
//   * 气泡尾部附近的涡结构（vortex structure）以红点 + 引线标出；
//   * 左下蓝色箭头指示流动方向（Flow direction）；
//   * 三维坐标框与刻度：x, y, z in [mm]；左下有 X/Y/Z 方向三色坐标 triad；
//   * 右侧竖直色标：Normalized fluorescence intensity，0.0~1.0。
// 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 统一换算。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 18cm
#let u = W / 1022
#set page(width: W, height: 620 * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let ink = rgb("#221F20")
#let c-blue-deep = rgb("#1E2E7A") // 液塞主体（低荧光）
#let c-blue = rgb("#2E4C9E")
#let c-cyan = rgb("#39C6D6")
#let c-teal = rgb("#2E8C7A")
#let c-green = rgb("#6DA33C")
#let c-yellow = rgb("#D8C236")
#let c-purple = rgb("#7C4E9E")
#let c-orange = rgb("#E0603C")
#let c-red = rgb("#ED1C24")
#let c-gray-l = rgb("#DDDDDD") // 气泡高光
#let c-gray-m = rgb("#C2C2C2") // 气泡主体
#let c-gray-d = rgb("#9A9A9A") // 气泡暗部

#let lw = stroke(paint: ink, thickness: 1.1pt)
#let seg(x0, y0, x1, y1, st: lw) = draw.line(P(x0, y0), P(x1, y1), stroke: st)
#let poly(pts, fill: none, st: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: st)
#let label(x, y, body, size: 10pt, anchor: "center", angle: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: ink, weight: weight, body), anchor: anchor, angle: angle,
)
#let label2(x, y, lines, size: 12pt, lh: 30) = {
  for (i, l) in lines.enumerate() {
    label(x, y + i * lh, l, size: size, weight: "bold")
  }
}

#canvas({
  // 铺满整页的白色底板，固定画布边界
  draw.rect((0cm, 0cm), (W, -620 * u), fill: white, stroke: none)

  // =================================================================
  // 1. 三维坐标框与底面网格（位于圆管后方/下方）
  // =================================================================
  // 底面网格：两族平行线（沿 z 方向的长线与横向短线）
  let gst = stroke(paint: ink, thickness: 0.75pt)
  // 长线：从左后到右前
  for k in range(0, 6) {
    let t0 = k * 0.02
    seg(128 + 6 * k, 248 + 12 * k, 690 + 62 * k, 470 + 27 * k, st: gst)
  }
  // 横向短线（沿 x 方向），随 z 逐渐向右下移动
  for k in range(0, 11) {
    let t = k / 10
    let x0 = 150 + 530 * t
    let y0 = 252 + 210 * t
    seg(x0, y0, x0 + 132 + 40 * t, y0 - 38 - 12 * t, st: gst)
  }
  // 左侧竖直平面框（x-y 平面）：上边、左边与竖边
  seg(128, 248, 128, 84, st: gst)
  seg(128, 84, 282, 60, st: gst)
  seg(282, 60, 282, 246, st: gst)
  seg(128, 248, 282, 246, st: gst)

  // =================================================================
  // 2. 圆管主体（液塞段）：倾斜圆柱的伪彩色荧光强度
  //    轴线：A(190,150) → B(955,520)，半径约 88 px
  // =================================================================
  let At = (190, 62)
  let Ab = (190, 238)
  let Bt = (955, 432)
  let Bb = (955, 608)
  // 管体底色（深蓝 = 低荧光强度）
  poly((At, Bt, Bb, Ab), fill: c-blue-deep)
  // 右端断面椭圆
  draw.arc(P(955, 520), radius: (30 * u, 88 * u), start: 0deg, stop: 360deg, fill: c-blue-deep, stroke: none)

  // ---- 沿管轴的彩色条带（自上而下分层，模拟 CFD 云图）----
  // 顶部绿色薄带
  poly(((275, 78), (955, 448), (955, 462), (275, 94)), fill: c-teal)
  // 上中部蓝带与深蓝主体之间：较亮的蓝色
  poly(((275, 94), (955, 462), (955, 482), (275, 116)), fill: c-blue)
  // 底部绿色带（气泡尾部 → 右侧）
  poly(((275, 218), (955, 590), (955, 608), (275, 238)), fill: c-green)
  // 底部黄色细带
  poly(((300, 240), (955, 602), (955, 608), (300, 250)), fill: c-yellow)
  // 中下部青色/蓝色细线（多条平行于管轴的流线）
  let streaks = (
    (c-cyan, 0.0, 3.0), (c-yellow, 14, 2.2), (c-blue, 26, 5.0), (c-cyan, 44, 2.6),
    (c-green, 58, 3.5), (c-cyan, 74, 2.0), (c-blue, 86, 4.0), (c-purple, 100, 3.0),
  )
  for (col, dy, w) in streaks {
    let x0 = 290
    let x1 = 955
    // 管轴方向斜率 (520-150)/(955-190) ≈ 0.484；此处细线按相同斜率向下延伸
    let y0a = 150 + dy - 20
    let y1a = y0a + 0.484 * (x1 - x0)
    poly(((x0, y0a), (x1, y1a), (x1, y1a + w), (x0, y0a + w)), fill: col)
  }
  // 气泡尾部附近的紫色斑块与绿色扰动区
  poly(((280, 250), (330, 268), (360, 300), (330, 320), (290, 300)), fill: c-purple)
  poly(((360, 300), (430, 322), (460, 352), (420, 366), (370, 340)), fill: c-green)
  poly(((450, 380), (540, 410), (560, 440), (500, 452), (455, 420)), fill: c-purple)
  poly(((600, 490), (720, 530), (740, 560), (660, 580), (610, 540)), fill: c-green)
  // 右端绿色/青色回流层
  poly(((830, 430), (955, 480), (955, 560), (900, 530)), fill: c-teal)

  // 管体轮廓线
  draw.line(P(At.at(0), At.at(1)), P(Bt.at(0), Bt.at(1)), stroke: stroke(paint: ink, thickness: 1.4pt))
  draw.line(P(Ab.at(0), Ab.at(1)), P(Bb.at(0), Bb.at(1)), stroke: stroke(paint: ink, thickness: 1.4pt))
  draw.arc(P(955, 520), radius: (30 * u, 88 * u), start: 0deg, stop: 360deg, stroke: stroke(paint: ink, thickness: 1.4pt))

  // =================================================================
  // 3. 气泡（air bubble）：管左端的灰色圆顶
  // =================================================================
  // 气泡主体：左端半椭圆 + 圆柱段（x 130..275）
  draw.arc(P(190, 150), radius: (60 * u, 88 * u), start: 0deg, stop: 360deg, fill: c-gray-d, stroke: none)
  poly(((190, 62), (275, 72), (275, 240), (190, 238)), fill: c-gray-m)
  // 高光（上部）与暗部（下部）弧带
  draw.arc(P(190, 150), radius: (60 * u, 80 * u), start: 95deg, stop: 185deg, stroke: stroke(paint: c-gray-l, thickness: 9pt))
  draw.arc(P(190, 150), radius: (56 * u, 70 * u), start: 200deg, stop: 265deg, stroke: stroke(paint: c-gray-d, thickness: 8pt))
  // 气泡与液塞的界面（右侧椭圆）
  draw.arc(P(275, 156), radius: (28 * u, 84 * u), start: 0deg, stop: 360deg, fill: c-gray-m, stroke: stroke(paint: rgb("#777777"), thickness: 1.1pt))
  // 界面内的暗色斑点（气泡表面的凹坑/扰动）
  for (x, y, r) in ((250, 110, 9), (265, 140, 11), (258, 180, 10), (268, 205, 8), (242, 215, 7)) {
    draw.circle(P(x, y), radius: r * u, fill: c-gray-d, stroke: none)
  }
  // 气泡轮廓
  draw.arc(P(190, 150), radius: (60 * u, 88 * u), start: 100deg, stop: 260deg, stroke: stroke(paint: ink, thickness: 1.4pt))
  draw.arc(P(190, 150), radius: (60 * u, 88 * u), start: 80deg, stop: 100deg, stroke: stroke(paint: ink, thickness: 1.4pt))
  draw.line(P(190, 62), P(275, 72), stroke: stroke(paint: ink, thickness: 1.2pt))
  draw.line(P(190, 238), P(275, 240), stroke: stroke(paint: ink, thickness: 1.2pt))

  // =================================================================
  // 4. 涡结构（vortex structure）标记与引线
  // =================================================================
  draw.circle(P(327, 172), radius: 5.5 * u, fill: c-red, stroke: none)
  seg(334, 168, 446, 88, st: stroke(paint: c-orange, thickness: 1.2pt))
  label2(470, 72, ([vortex], [structure]), size: 12pt, lh: 32)

  // =================================================================
  // 5. 文字标注
  // =================================================================
  label2(198, 118, ([air], [bubble]), size: 12pt, lh: 34)
  label2(598, 186, ([liquid], [slug]), size: 13pt, lh: 34)
  label2(95, 318, ([Flow], [direction]), size: 12pt, lh: 26)

  // 蓝色粗箭头：流动方向
  let ast = stroke(paint: rgb("#1B7FD4"), thickness: 5pt)
  seg(86, 266, 192, 326, st: ast)
  poly(((178, 308), (200, 332), (170, 334)), fill: rgb("#1B7FD4"))

  // 坐标轴名称
  label(207, 27, [x in [mm]], size: 12pt)
  label(55, 157, [y in [mm]], size: 12pt)
  label(340, 462, [z in [mm]], size: 12pt)
  // z 轴刻度（沿管轴方向排列）
  let zticks = (
    (-3, 170, 258), (-2, 205, 266), (-1, 236, 278), (0, 266, 300),
    (1, 283, 320), (2, 302, 346), (3, 325, 368), (4, 352, 386),
    (5, 383, 411), (6, 413, 438), (7, 442, 463), (8, 481, 491),
    (9, 521, 518), (10, 585, 566), (11, 648, 591),
  )
  for (v, x, y) in zticks {
    label(x, y, str(v), size: 9pt)
  }

  // x 轴刻度（位于气泡左前方）
  for (y, s) in ((88, "1"), (150, "0"), (202, "-1")) {
    label(178, y, s, size: 9pt)
  }

  // =================================================================
  // 6. 左下角 X/Y/Z 方向 triad
  // =================================================================
  let o = (68, 452)
  // Y（黄，竖直向上）
  seg(o.at(0), o.at(1), 68, 412, st: stroke(paint: rgb("#E0C020"), thickness: 2pt))
  poly(((64, 418), (68, 406), (72, 418)), fill: rgb("#E0C020"))
  // X（红，向右）
  seg(o.at(0), o.at(1), 94, 440, st: stroke(paint: rgb("#D03030"), thickness: 2pt))
  poly(((86, 438), (98, 438), (92, 446)), fill: rgb("#D03030"))
  // Z（绿，向右下）
  seg(o.at(0), o.at(1), 86, 470, st: stroke(paint: rgb("#3DA03D"), thickness: 2pt))
  poly(((78, 466), (90, 472), (80, 476)), fill: rgb("#3DA03D"))
  label(74, 408, [Y], size: 9pt, weight: "bold")
  label(78, 436, [X], size: 9pt, weight: "bold")
  label(78, 468, [Z], size: 9pt, weight: "bold")

  // =================================================================
  // 7. 右侧色标（Normalized fluorescence intensity）
  // =================================================================
  // 色标由 24 段竖直色条拼接成连续渐变：底部白/浅灰 → 蓝 → 青 → 绿 → 黄 → 橙 → 红
  let stops = (
    (0.00, (242, 242, 247)), (0.10, (168, 200, 232)), (0.20, (42, 62, 160)),
    (0.30, (30, 95, 192)), (0.40, (14, 174, 229)), (0.50, (76, 200, 200)),
    (0.60, (137, 199, 99)), (0.70, (216, 208, 64)), (0.80, (253, 189, 41)),
    (0.90, (240, 106, 40)), (1.00, (237, 28, 36)),
  )
  // 线性插值颜色
  let lerpcol(a, b, t) = rgb(
    int(calc.round(a.at(0) + (b.at(0) - a.at(0)) * t)),
    int(calc.round(a.at(1) + (b.at(1) - a.at(1)) * t)),
    int(calc.round(a.at(2) + (b.at(2) - a.at(2)) * t)),
  )
  let col-at(v) = {
    for i in range(stops.len() - 1) {
      let (v0, c0) = stops.at(i)
      let (v1, c1) = stops.at(i + 1)
      if v >= v0 and v <= v1 {
        return lerpcol(c0, c1, (v - v0) / (v1 - v0))
      }
    }
    return rgb(237, 28, 36)
  }
  let nseg = 40
  for i in range(nseg) {
    let v0 = i / nseg
    let v1 = (i + 1) / nseg
    let y0 = 300 - 200 * v0
    let y1 = 300 - 200 * v1
    draw.rect(
      P(908, y1), P(928, y0),
      fill: col-at((v0 + v1) / 2), stroke: none,
    )
  }
  draw.rect(P(908, 100), P(928, 300), fill: none, stroke: stroke(paint: ink, thickness: 0.9pt))
  // 色标刻度（自下而上 0.0~1.0）
  let cb-labels = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  for (k, lab) in cb-labels.enumerate() {
    let y = 300 - 40 * k
    seg(928, y, 935, y, st: stroke(paint: ink, thickness: 0.8pt))
    label(938, y, lab, size: 8pt, anchor: "west")
  }
  // 色标标题（顺时针旋转 90°，自上而下阅读）
  label(1000, 200, [Normalized fluorescence intensity], size: 9.5pt, angle: -90deg)
})
