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

// CeTZ 的 draw.arc 以弧线起点定位：由圆心 (cx,cy)、半轴 rx/ry、起始角 a0 求起点
#let ell-arc(cx, cy, rx, ry, a0, a1, fill: none, st: none) = draw.arc(
  P(cx + rx * calc.cos(a0), cy - ry * calc.sin(a0)),
  radius: (rx * u, ry * u),
  start: a0, stop: a1, fill: fill, stroke: st,
)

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
  //    轴线：气泡界面 (275,190) → 图像右缘 (1022,527)，半径约 90 px；
  //    原图右端被图像边缘截断，不画端面椭圆。
  // =================================================================
  let At = (275, 100)
  let Ab = (275, 281)
  let Bt = (1022, 438)
  let Bb = (1022, 615)
  // 管体底色（深蓝 = 低荧光强度）
  poly((At, Bt, Bb, Ab), fill: c-blue-deep)

  // ---- 沿管轴的彩色条带（自上而下分层，模拟 CFD 云图）----
  // 顶部绿色薄带（占管径 2%~8%）
  poly(((275, 104), (1022, 442), (1022, 452), (275, 114)), fill: c-teal)
  // 上中部较亮蓝带（8%~20%）
  poly(((275, 114), (1022, 452), (1022, 474), (275, 136)), fill: c-blue)
  // 底部绿色带（88%~100%）
  poly(((275, 259), (1022, 594), (1022, 615), (275, 281)), fill: c-green)
  // 底部黄色细带（95%~100%）
  poly(((290, 269), (1022, 607), (1022, 615), (290, 279)), fill: c-yellow)
  // 中下部青色/蓝色细线：按管截面相对高度 frac 定位，随管体一起倾斜
  let streaks = (
    (c-cyan, 0.16, 3.0), (c-yellow, 0.28, 2.2), (c-blue, 0.36, 5.0), (c-cyan, 0.44, 2.6),
    (c-green, 0.55, 3.5), (c-cyan, 0.62, 2.0), (c-blue, 0.72, 4.0), (c-purple, 0.80, 3.0),
  )
  for (col, frac, w) in streaks {
    let x0 = 290
    let x1 = 1022
    let yt0 = 100 + (x0 - 275) * 0.4525
    let yb0 = 281 + (x0 - 275) * 0.447
    let yt1 = 438
    let yb1 = 615
    let y0a = yt0 + frac * (yb0 - yt0)
    let y1a = yt1 + frac * (yb1 - yt1)
    poly(((x0, y0a), (x1, y1a), (x1, y1a + w), (x0, y0a + w)), fill: col)
  }
  // 气泡尾部附近的紫色斑块与绿色扰动区
  poly(((282, 240), (334, 260), (364, 294), (334, 314), (292, 294)), fill: c-purple)
  poly(((364, 294), (435, 318), (465, 348), (425, 362), (374, 336)), fill: c-green)
  poly(((455, 370), (550, 396), (572, 426), (508, 436), (460, 406)), fill: c-purple)
  poly(((610, 378), (740, 430), (760, 462), (672, 472), (620, 430)), fill: c-green)
  // 右端绿色/青色回流层
  poly(((840, 380), (1022, 470), (1022, 570), (900, 470)), fill: c-teal)

  // 管体轮廓线（右端延伸出页面右缘，无端盖）
  draw.line(P(At.at(0), At.at(1)), P(Bt.at(0), Bt.at(1)), stroke: stroke(paint: ink, thickness: 1.4pt))
  draw.line(P(Ab.at(0), Ab.at(1)), P(Bb.at(0), Bb.at(1)), stroke: stroke(paint: ink, thickness: 1.4pt))

  // =================================================================
  // 3. 气泡（air bubble）：管左端的灰色圆顶
  //    实测：圆心 (190,177)、rx=60、ry=100；右界面椭圆中心 (275,187)
  // =================================================================
  let bubble-arc(cx, cy, rx, ry, a0, a1, fill: none, st: none) = ell-arc(cx, cy, rx, ry, a0, a1, fill: fill, st: st)
  // 气泡主体：左端半椭圆 + 圆柱段（x 130..275）
  bubble-arc(190, 177, 60, 100, 0deg, 360deg, fill: c-gray-d)
  poly(((190, 77), (275, 100), (275, 281), (190, 277)), fill: c-gray-m)
  // 高光（上部）与暗部（下部）弧带
  bubble-arc(190, 177, 60, 92, 95deg, 185deg, st: stroke(paint: c-gray-l, thickness: 9pt))
  bubble-arc(190, 177, 56, 82, 200deg, 265deg, st: stroke(paint: c-gray-d, thickness: 8pt))
  // 气泡与液塞的界面（右侧椭圆）
  ell-arc(275, 187, 29, 94, 0deg, 360deg, fill: c-gray-m, st: stroke(paint: rgb("#777777"), thickness: 1.1pt))
  // 界面内的暗色斑点（气泡表面的凹坑/扰动）
  for (x, y, r) in ((250, 145, 9), (265, 175, 11), (258, 215, 10), (268, 240, 8), (242, 250, 7)) {
    draw.circle(P(x, y), radius: r * u, fill: c-gray-d, stroke: none)
  }
  // 气泡轮廓
  bubble-arc(190, 177, 60, 100, 100deg, 260deg, st: stroke(paint: ink, thickness: 1.4pt))
  bubble-arc(190, 177, 60, 100, 80deg, 100deg, st: stroke(paint: ink, thickness: 1.4pt))
  draw.line(P(190, 77), P(275, 100), stroke: stroke(paint: ink, thickness: 1.2pt))
  draw.line(P(190, 277), P(275, 281), stroke: stroke(paint: ink, thickness: 1.2pt))

  // =================================================================
  // 4. 涡结构（vortex structure）标记与引线
  // =================================================================
  draw.circle(P(327, 168), radius: 5.5 * u, fill: c-red, stroke: none)
  seg(334, 158, 446, 79, st: stroke(paint: c-orange, thickness: 1.2pt))
  label2(486, 72, ([涡流], [结构]), size: 12pt, lh: 30)

  // =================================================================
  // 5. 文字标注
  // =================================================================
  label2(198, 118, ([空气], [气泡]), size: 12pt, lh: 34)
  label2(610, 188, ([液体], [塞流]), size: 13pt, lh: 34)
  label2(95, 318, ([流量], [方向]), size: 12pt, lh: 26)

  // 蓝色粗箭头：流动方向
  let ast = stroke(paint: rgb("#1B7FD4"), thickness: 5pt)
  seg(86, 266, 194, 326, st: ast)
  poly(((179, 310), (202, 336), (171, 337)), fill: rgb("#1B7FD4"))

  // 坐标轴名称
  label(207, 27, [x in [mm]], size: 12pt)
  label(55, 157, [y in [mm]], size: 12pt)
  label(340, 462, [z in [mm]], size: 12pt)
  // z 轴刻度（沿管轴方向排列，按原图位置整体左/上修正 10/8 px）
  let zticks = (
    (-3, 160, 250), (-2, 195, 258), (-1, 226, 270), (0, 256, 292),
    (1, 273, 312), (2, 292, 338), (3, 315, 360), (4, 342, 378),
    (5, 373, 403), (6, 403, 430), (7, 432, 455), (8, 471, 483),
    (9, 511, 510), (10, 575, 558), (11, 638, 583),
  )
  for (v, x, y) in zticks {
    label(x, y, str(v), size: 9pt)
  }

  // x/y 轴刻度（原图顶部 x=0 位于气泡上方，左侧 y 轴 1/0/-1）
  label(207, 47, "0", size: 9pt)
  for (y, s) in ((108, "1"), (172, "0"), (208, "-1")) {
    label(145, y, s, size: 9pt)
  }

  // =================================================================
  // 6. 左下角 X/Y/Z 方向 triad
  // =================================================================
  let o = (68, 452)
  // Y（黄，竖直向上）
  seg(o.at(0), o.at(1), 68, 410, st: stroke(paint: rgb("#E0C020"), thickness: 2pt))
  poly(((64, 416), (68, 404), (72, 416)), fill: rgb("#E0C020"))
  // X（红，向右略下）
  seg(o.at(0), o.at(1), 108, 462, st: stroke(paint: rgb("#D03030"), thickness: 2pt))
  poly(((100, 457), (112, 464), (99, 468)), fill: rgb("#D03030"))
  // Z（绿，向右下）
  seg(o.at(0), o.at(1), 88, 480, st: stroke(paint: rgb("#3DA03D"), thickness: 2pt))
  poly(((80, 474), (92, 482), (80, 486)), fill: rgb("#3DA03D"))
  label(83, 410, [Y], size: 9pt, weight: "bold")
  label(119, 459, [X], size: 9pt, weight: "bold")
  label(83, 480, [Z], size: 9pt, weight: "bold")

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
  label(988, 200, [归一化荧光强度], size: 9.5pt, angle: -90deg)
})
