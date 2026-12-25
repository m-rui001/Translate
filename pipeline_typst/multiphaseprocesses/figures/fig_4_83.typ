// =====================================================================
// 图 4.83 —— 「理论 → 应用」框架图：三元相图可行操作区、三相分层与测量/模型链
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_83.png（1062×752 px）
//
// 内容：
//   * 左：三元相图，标注 1/2/3 区、Feasible operation region、T,p = const.；
//     蓝色（富油）与橙色（富水）进料点、灰色（混合）点、可行区穹顶曲线、
//     灰底黑边三相区三角形、内侧虚线三角形、蓝色/橙色虚线进料混合线、
//     中心 ⊗ 符号与 Feed 标注；
//   * 右上：两相图例 *（可测）/ +（不可测）；
//   * 右中：三相分层（Oil 橙、Mix 灰、Water 蓝）与 TI 温度指示、进料箭头、
//     各相浓度出口箭头；
//   * 中下：Model approach 圆角框；
//   * 底部四步流程框（Measurements → Phase State Soft-Sensor → Excess Phase
//     Model = Fully determined system）及要点、公式。
// 坐标沿用原图像素（左上原点、y 向下），经 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布按原图比例 1062 : 752，宽 18 cm
#let u = 18 / 1062
#set page(width: 18cm, height: 752 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 1 px 对应的磅值（线宽换算）
#let pt-per-px = (18 / 1062 * 72 / 2.54) * 1pt // ≈ 0.478 pt/px

// 调色板（取自原图）
#let c-ink   = rgb("#221F20")
#let c-panel = rgb("#BBBDC0") // 圆角灰框、三相区灰色
#let c-mix   = rgb("#939597") // 中间混合相带
#let c-blue  = rgb("#0EAEE5") // 富水相 / 蓝色进料点
#let c-orange = rgb("#FDBD29") // 富油相 / 橙色进料点

// 常用线型
#let thick-st = stroke(paint: c-ink, thickness: 3.2 * pt-per-px, join: "round", cap: "round")
#let line-st  = stroke(paint: c-ink, thickness: 2 * pt-per-px, join: "round", cap: "round")
#let dash-st  = stroke(paint: c-ink, thickness: 2.4 * pt-per-px, dash: (5pt, 3.5pt), cap: "round")

// ---------------------------------------------------------------------
// 通用绘图函数
// ---------------------------------------------------------------------
// 折线（像素坐标）
#let pl(pts, stroke: line-st) = draw.line(..pts.map(((x, y)) => P(x, y)), stroke: stroke)

// Catmull-Rom 平滑折线
#let smooth-line(pts, stroke) = {
  let ext = (pts.first(), ..pts, pts.last())
  let out = ()
  for i in range(1, ext.len() - 2) {
    let (p0, p1, p2, p3) = (ext.at(i - 1), ext.at(i), ext.at(i + 1), ext.at(i + 2))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    for k in range(0, 10) {
      let t = k / 10
      let s = 1 - t
      let bx = s * s * s * p1.at(0) + 3 * s * s * t * c1.at(0) + 3 * s * t * t * c2.at(0) + t * t * t * p2.at(0)
      let by = s * s * s * p1.at(1) + 3 * s * s * t * c1.at(1) + 3 * s * t * t * c2.at(1) + t * t * t * p2.at(1)
      out.push(P(bx, by))
    }
  }
  out.push(P(..pts.last()))
  draw.line(..out, stroke: stroke)
}

// 双向箭头（竖直），两端开放 V 形箭翼
#let dbl-arrow(x, y1, y2, head: 7, half: 28deg) = {
  draw.line(P(x, y1), P(x, y2), stroke: line-st)
  let ca = calc.cos(half)
  let sa = calc.sin(half)
  // 上端（指向 -y）
  draw.line(P(x, y1), P(x - head * sa, y1 + head * ca), stroke: line-st)
  draw.line(P(x, y1), P(x + head * sa, y1 + head * ca), stroke: line-st)
  // 下端（指向 +y）
  draw.line(P(x, y2), P(x - head * sa, y2 - head * ca), stroke: line-st)
  draw.line(P(x, y2), P(x + head * sa, y2 - head * ca), stroke: line-st)
}

// 水平/任意方向单箭头（最后一段加开放 V 形箭翼）
#let arrow(pts, head: 9, half: 27deg) = {
  let p = pts.map(((x, y)) => P(x, y))
  for i in range(1, p.len()) { draw.line(p.at(i - 1), p.at(i), stroke: line-st) }
  let (x1, y1) = pts.at(pts.len() - 2)
  let (x2, y2) = pts.last()
  let dx = x2 - x1
  let dy = y2 - y1
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let ca = calc.cos(half)
  let sa = calc.sin(half)
  draw.line(P(x2, y2), P(x2 - head * (ux * ca + uy * sa), y2 - head * (uy * ca - ux * sa)), stroke: line-st)
  draw.line(P(x2, y2), P(x2 - head * (ux * ca - uy * sa), y2 - head * (uy * ca + ux * sa)), stroke: line-st)
}

// 圆角灰框（标题居中）
#let panel-box(x0, y0, x1, y1, radius: 13) = draw.rect(
  P(x0, y0), P(x1, y1), fill: c-panel, stroke: none, radius: radius * u,
)

// 带边线的圆角矩形
#let round-rect(x0, y0, x1, y1, radius: 10, fill: white, sw: 3) = draw.rect(
  P(x0, y0), P(x1, y1), fill: fill, stroke: stroke(paint: c-ink, thickness: sw * pt-per-px), radius: radius * u,
)

// 文本快捷函数
#let txt(body, x, y, size: 12pt, anchor: "base-west") = draw.content(
  P(x, y), anchor: anchor, text(size: size, fill: c-ink, body),
)

// ---------------------------------------------------------------------
// 绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色满幅底
  draw.rect((0, 0), (18, -752 * u), fill: white, stroke: none)

  // ===================================================================
  // 1. 标题框：Theory / Application
  // ===================================================================
  panel-box(12, 13, 184, 73)
  panel-box(498, 13, 731, 73)
  txt([理论], 98, 55, size: 13.5pt, anchor: "base")
  txt([应用], 614.5, 55, size: 13.5pt, anchor: "base")

  // ===================================================================
  // 2. 三元相图
  // ===================================================================
  // 等边三角形边框
  pl(((233.5, 52.5), (36, 396.5), (433.5, 396.5)), stroke: stroke(paint: c-ink, thickness: 3.2 * pt-per-px, join: "round"))
  pl(((433.5, 396.5), (233.5, 52.5)), stroke: stroke(paint: c-ink, thickness: 3.2 * pt-per-px, join: "round"))

  // 可行操作区穹顶曲线（细黑线）
  let dome = (
    (117, 350), (121, 315), (128, 288), (140, 267), (158, 252), (180, 243),
    (206, 238.5), (233.7, 236.5), (261, 238.5), (287, 243), (310, 252),
    (327, 267), (339, 288), (346, 315), (351, 350),
  )
  smooth-line(dome, stroke(paint: c-ink, thickness: 1.8 * pt-per-px, join: "round"))
  // 三相区下边界：自左端蓝点向下弯过底部再回到右端橙点的细黑弧线（原图可见）
  let lower-arc = (
    (117, 350), (140, 364), (180, 374), (233.7, 377), (287, 374),
    (327, 364), (351, 350),
  )
  smooth-line(lower-arc, stroke(paint: c-ink, thickness: 1.8 * pt-per-px, join: "round"))
  // 穹顶曲线上的两个小黑点（共沸/折点标记）
  draw.circle(P(139, 272.5), radius: 2.4 * u, fill: c-ink, stroke: none)
  draw.circle(P(330, 275.5), radius: 2.4 * u, fill: c-ink, stroke: none)

  // 三相区三角形（浅灰填充、粗黑边）
  let tri-pts = ((117, 350), (233.7, 238.5), (351, 350))
  draw.line(..tri-pts.map(((x, y)) => P(x, y)), close: true, fill: c-panel, stroke: stroke(paint: c-ink, thickness: 3.2 * pt-per-px, join: "round"))
  // 内侧黑色虚线三角形（向内缩进约 9 px）
  draw.line(P(126, 345), P(233.7, 258), P(340, 345), close: true, stroke: dash-st)
  // 由灰色顶点向下的竖直虚线
  draw.line(P(233.7, 248), P(233.7, 300), stroke: dash-st)

  // 蓝色/橙色虚线进料混合线（交汇于中心 ⊗ 处）
  draw.line(
    P(117, 350), P(233.7, 316),
    stroke: stroke(paint: c-blue, thickness: 2.4 * pt-per-px, dash: (5pt, 3.5pt), cap: "round"),
  )
  draw.line(
    P(233.7, 316), P(351, 350),
    stroke: stroke(paint: c-orange, thickness: 2.4 * pt-per-px, dash: (5pt, 3.5pt), cap: "round"),
  )
  // 中心 ⊗ 符号
  draw.circle(P(233.7, 314.5), radius: 5.5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.8 * pt-per-px))
  draw.line(P(230, 310.8), P(237.4, 318.2), stroke: stroke(paint: c-ink, thickness: 1.8 * pt-per-px))
  draw.line(P(230, 318.2), P(237.4, 310.8), stroke: stroke(paint: c-ink, thickness: 1.8 * pt-per-px))

  // 三个特征组成点：蓝（左）、灰（顶）、橙（右）
  draw.circle(P(117, 350), radius: 7 * u, fill: c-blue, stroke: none)
  draw.circle(P(233.7, 238.5), radius: 7 * u, fill: c-mix, stroke: none)
  draw.circle(P(351, 350), radius: 7 * u, fill: c-orange, stroke: none)
  // 进料点处的小箭头（蓝向左、橙向右）
  draw.line(P(130, 350), P(121, 346), stroke: stroke(paint: c-blue, thickness: 2.4 * pt-per-px))
  draw.line(P(130, 350), P(121, 354), stroke: stroke(paint: c-blue, thickness: 2.4 * pt-per-px))
  draw.line(P(338, 350), P(347, 346), stroke: stroke(paint: c-orange, thickness: 2.4 * pt-per-px))
  draw.line(P(338, 350), P(347, 354), stroke: stroke(paint: c-orange, thickness: 2.4 * pt-per-px))

  // 相图内文字
  let tl(body, x, y, size: 13.5pt, anchor: "base") = draw.content(
    P(x, y), anchor: anchor, text(size: size, fill: c-ink, body),
  )
  tl([可行], 40, 171, size: 10pt, anchor: "base-west")
  tl([操作], 40, 201, size: 10pt, anchor: "base-west")
  tl([区域], 40, 231, size: 10pt, anchor: "base-west")
  // 指向区域 3 的注释箭头
  arrow(((113, 230), (195, 297)), head: 9, half: 26deg)
  tl([1], 234, 181, size: 11pt)
  tl([T,p = const.], 312, 167, size: 10pt, anchor: "base-west")
  tl([$overline(2)$], 156, 303, size: 10.5pt)
  tl([$overline(2)$], 313, 305, size: 10.5pt)
  tl([3], 212, 303, size: 10.5pt)
  tl([进料], 236, 346, size: 10.5pt)
  tl([2], 234, 393, size: 10.5pt)

  // ===================================================================
  // 3. 右上：可测/不可测图例与三相分层
  // ===================================================================
  txt([$bold("*")$: measureable], 655, 107, size: 11.5pt)
  txt([$bold("+")$: immeasureable], 655, 135, size: 11.5pt)

  // TI 温度指示
  draw.circle(P(859, 103), radius: 27 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 2.4 * pt-per-px))
  txt([TI], 859, 112, size: 17pt, anchor: "base")
  pl(((859, 130), (859, 159)), stroke: line-st)

  // 三相分层矩形
  draw.rect(P(672, 160), P(897, 208), fill: c-orange, stroke: none)
  draw.rect(P(672, 208), P(897, 254), fill: c-mix, stroke: none)
  draw.rect(P(672, 254), P(897, 304), fill: c-blue, stroke: none)
  pl(((672, 208), (897, 208)), stroke: stroke(paint: c-ink, thickness: 1.6 * pt-per-px))
  pl(((672, 254), (897, 254)), stroke: stroke(paint: c-ink, thickness: 1.6 * pt-per-px))
  draw.rect(P(672, 160), P(897, 304), fill: none, stroke: stroke(paint: c-ink, thickness: 2.6 * pt-per-px))

  // 各相带左侧双向箭头
  dbl-arrow(678, 165, 203)
  dbl-arrow(678, 213, 249)
  dbl-arrow(678, 259, 299)

  // 相名标注
  txt([$phi^*_("油相")$], 708, 195, size: 12.5pt)
  txt([$phi^*_("混合相")$], 708, 242, size: 12.5pt)
  txt([$phi^*_("水")$], 708, 296, size: 12.5pt)

  // 进料箭头与上方总组成标注
  arrow(((576, 235), (671, 235)), head: 10)
  txt([进料], 596, 264, size: 12.5pt)
  txt([$alpha^+, gamma^+, Y^* <=> c^+_("总计",i)$], 475, 219, size: 10.5pt)

  // 三个相浓度出口箭头与标注
  arrow(((897, 188), (944, 188)), head: 10)
  arrow(((897, 234), (944, 234)), head: 10)
  arrow(((897, 282), (944, 282)), head: 10)
  txt([$c^+_("油相",i)$], 952, 200, size: 13.5pt)
  txt([$c^+_("混合相",i)$], 952, 245, size: 13.5pt)
  txt([$c^+_("水",i)$], 952, 297, size: 13.5pt)

  // 右侧两条要点
  txt([▪ 利用三相区域的热力学], 489, 356, size: 11.5pt)
  txt([▪ 将浓度与相水平联系起来], 489, 379, size: 11.5pt)

  // ===================================================================
  // 4. Model approach 框与连接线
  // ===================================================================
  pl(((509, 383), (509, 428)), stroke: line-st)
  round-rect(398, 428, 614, 484, radius: 10, sw: 3)
  txt([模型方法], 506, 466, size: 13.5pt, anchor: "base")
  // 框下粗箭头
  pl(((509, 484), (509, 515)), stroke: stroke(paint: c-ink, thickness: 2.6 * pt-per-px))
  pl(((476, 486), (509, 516), (542, 486)), stroke: stroke(paint: c-ink, thickness: 2.6 * pt-per-px, join: "round"))

  // ===================================================================
  // 5. 底部四个流程框
  // ===================================================================
  panel-box(38, 525, 199, 624)
  panel-box(321, 527, 482, 625)
  panel-box(605, 525, 765, 624)
  panel-box(888, 525, 1048, 624)

  // 标题
  txt([测量值], 118.5, 551, size: 11pt, anchor: "base")
  txt([相态], 401.5, 546, size: 11pt, anchor: "base")
  txt([软测量], 401.5, 565, size: 11pt, anchor: "base")
  txt([过量相], 685, 546, size: 11pt, anchor: "base")
  txt([模型], 685, 565, size: 11pt, anchor: "base")
  txt([已完全确定], 968, 546, size: 11pt, anchor: "base")
  txt([系统], 968, 565, size: 11pt, anchor: "base")

  // 框内小图 1：摄像机 + 照片
  // 摄像机机身与两个胶片盘
  draw.rect(P(58, 577), P(92, 599), fill: c-ink, stroke: none, radius: 2 * u)
  for cx in (70, 86) {
    draw.circle(P(cx, 568), radius: 7.5 * u, fill: c-ink, stroke: none)
    draw.circle(P(cx, 568), radius: 2.8 * u, fill: white, stroke: none)
  }
  // 镜头
  draw.line(P(92, 580), P(102, 586), P(102, 593), P(92, 597), close: true, fill: c-ink, stroke: none)
  // 拍摄对象（深色照片）
  draw.rect(P(150, 557), P(181, 613), fill: rgb("#2A1D1E"), stroke: none)
  draw.rect(P(152, 570), P(179, 580), fill: rgb("#6A2A2A"), stroke: none)
  draw.rect(P(152, 592), P(179, 602), fill: rgb("#5A2626"), stroke: none)
  // 摄像机到照片的两条视线
  pl(((101, 585), (150, 560)), stroke: stroke(paint: c-ink, thickness: 1.4 * pt-per-px))
  pl(((101, 594), (150, 610)), stroke: stroke(paint: c-ink, thickness: 1.4 * pt-per-px))

  // 框内小图 2：相图缩略图（白底 + 蓝/橙区域与坐标轴）
  draw.rect(P(324, 580), P(422, 621), fill: white, stroke: stroke(paint: rgb("#B0B0B0"), thickness: 1.2 * pt-per-px))
  // 坐标轴
  pl(((332, 586), (332, 615)), stroke: stroke(paint: rgb("#666666"), thickness: 1.2 * pt-per-px))
  pl(((332, 615), (414, 615)), stroke: stroke(paint: rgb("#666666"), thickness: 1.2 * pt-per-px))
  // 蓝/橙曲面区域（简化的相区色块）
  draw.line(
    P(342, 600), P(356, 588), P(376, 584), P(396, 590),
    P(388, 598), P(370, 594), P(354, 606), close: true, fill: c-blue, stroke: none,
  )
  draw.line(
    P(342, 606), P(358, 610), P(378, 610), P(398, 603),
    P(392, 610), P(372, 614), P(352, 611), close: true, fill: c-orange, stroke: none,
  )
  pl(((388, 613), (410, 606)), stroke: stroke(paint: rgb("#888888"), thickness: 1 * pt-per-px))
  // 缩略图左侧刻度文字（灰线示意）
  for k in range(0, 6) {
    pl(((336, 584 + k * 5), (342, 584 + k * 5)), stroke: stroke(paint: rgb("#999999"), thickness: 1 * pt-per-px))
  }
  pl(((346, 586), (372, 586)), stroke: stroke(paint: rgb("#B0B0B0"), thickness: 1.6 * pt-per-px))
  pl(((346, 580), (364, 580)), stroke: stroke(paint: rgb("#B0B0B0"), thickness: 1.6 * pt-per-px))

  // 框内小图 3：模型表格缩略图（白底 + 细网格与文字短线）
  draw.rect(P(644, 580), P(696, 621), fill: white, stroke: stroke(paint: rgb("#9A9A9A"), thickness: 1.2 * pt-per-px))
  for k in range(0, 8) {
    pl(((645, 584 + k * 4.5), (695, 584 + k * 4.5)), stroke: stroke(paint: rgb("#BBBBBB"), thickness: 1 * pt-per-px))
  }
  for k in range(0, 4) {
    pl(((652 + k * 12, 580), (652 + k * 12, 621)), stroke: stroke(paint: rgb("#BBBBBB"), thickness: 1 * pt-per-px))
  }
  for k in range(0, 7) {
    pl(((648, 586 + k * 4.5), (660 + calc.rem(k, 3) * 8, 586 + k * 4.5)), stroke: stroke(paint: rgb("#666666"), thickness: 1.1 * pt-per-px))
    pl(((670, 586 + k * 4.5), (688, 586 + k * 4.5)), stroke: stroke(paint: rgb("#666666"), thickness: 1.1 * pt-per-px))
  }

  // 框间箭头与等号
  arrow(((243, 572), (287, 572)), head: 9)
  arrow(((524, 572), (568, 572)), head: 9)
  pl(((802, 566), (851, 566)), stroke: stroke(paint: c-ink, thickness: 2.6 * pt-per-px))
  pl(((802, 583), (851, 583)), stroke: stroke(paint: c-ink, thickness: 2.6 * pt-per-px))

  // 各框下方要点
  txt([▪ 离线实验], 46, 655, size: 11pt)
  txt([▪ 连接], 46, 676, size: 11pt)
  txt([▪ 经验模型], 327, 655, size: 11pt)
  txt([▪ 限于三相], 327, 678, size: 11pt)
  txt([区域], 342, 700, size: 11pt)
  txt([▪ 经验临界胶束浓度模型], 612, 655, size: 11pt)
  txt([▪ LLE (UNIFAC)], 612, 678, size: 11pt)
  txt([▪ 封闭质量], 900, 652, size: 11pt)
  txt([衡算], 915, 675, size: 11pt)
  txt([▪ 体积分割], 900, 700, size: 11pt)

  // 底部三个公式
  txt([$phi^*_("相") , T^* <=> c^+_("总计",i)$], 42, 730, size: 11.5pt)
  txt([$c_i^("总,+") = f(Y^*, phi^*_("相"), T^*)$], 330, 730, size: 11.5pt)
  txt([$c_i^("Oil,Water,+") = f(Y^*, T^*)$], 618, 730, size: 11.5pt)
})
