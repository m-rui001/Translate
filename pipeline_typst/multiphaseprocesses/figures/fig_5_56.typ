// =====================================================================
// 图 5.56 —— 不同建模策略的计算时间对比（含反应-分离流程示意，CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_56.png（884×430 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布；
//   * 柱状图：5 根蓝色柱（初始模型、隐式重构、对数重构、同步凸化、分段线性近似），
//     纵向 6 等分灰色网格，无纵轴数字，柱顶标注计算时间；
//   * 柱状图上方叠加流程示意：反应釜（绿色反应液、搅拌桨、夹套）→ 泵 →
//     相分离器（橙色有机相 / 蓝色水相），底部为循环管线；
//   * 标注：reaction、phase separation、computation time。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 884×430，宽 18 cm
#let u = 18 / 884
#set page(width: 18cm, height: 430 * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 7.72pt, fill: black, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-blue   = rgb("#0EAEE5") // 计算时间柱、水相
#let c-green  = rgb("#89C763") // 反应器中的反应液
#let c-orange = rgb("#FDBD29") // 相分离器中的有机相
#let c-grid   = rgb("#BFBFBF") // 横向网格线
#let c-ink    = rgb("#222222") // 轮廓、管线与文字

// 线型
#let ink1  = stroke(paint: c-ink, thickness: 1.1pt)
#let ink2  = stroke(paint: c-ink, thickness: 1.6pt)
#let thin  = stroke(paint: c-ink, thickness: 0.8pt)

// ---------------------------------------------------------------------
// 小工具
// ---------------------------------------------------------------------

// 开放式箭头：在 (tx, ty) 处画尖端朝右的 V 形箭头，长度 15 px、半宽 8 px
#let arrow-head(tx, ty, len: 15, half: 8) = {
  draw.line(P(tx - len, ty - half), P(tx, ty), P(tx - len, ty + half), stroke: ink1)
}

// 液位符号：倒三角形 + 三条递减的横线（中心 x，自上而下定位）
#let level-mark(cx, ytop) = {
  // 倒三角（底边在上，顶点在下）
  draw.line(P(cx - 5, ytop), P(cx + 5, ytop), P(cx, ytop + 7), close: true,
    fill: white, stroke: stroke(paint: c-ink, thickness: 0.9pt))
  // 三条横线，宽度递减
  draw.line(P(cx - 5.5, ytop + 13), P(cx + 5.5, ytop + 13), stroke: thin)
  draw.line(P(cx - 4.5, ytop + 17), P(cx + 4.5, ytop + 17), stroke: thin)
  draw.line(P(cx - 3.5, ytop + 21), P(cx + 3.5, ytop + 21), stroke: thin)
}

#canvas({
  // 白色画布底板：固定边界
  draw.rect(P(0, 0), P(884, 430), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 横向网格线（6 等分，顶端一条位于 y=14）
  // -------------------------------------------------------------------
  for y in (14, 70, 126, 181.5, 237.5, 293.5) {
    draw.line(P(16, y), P(853, y), stroke: stroke(paint: c-grid, thickness: 0.8pt))
  }

  // -------------------------------------------------------------------
  // 2. 柱状图：5 根蓝柱（边框细黑线），柱高按原图像素
  // -------------------------------------------------------------------
  let bars = (
    (43, 44, 152),   // initial model，>24 h（顶到图顶下方）
    (211, 290, 319), // implicit reformulation，106 min
    (379, 329, 487), // logarithmic reformulation，34 min
    (547, 334, 655), // simultaneous convexification，22 min
    (714, 346, 823), // piecewise linear approximation，5 min
  )
  for (xa, yt, xb) in bars {
    draw.rect(P(xa, yt), P(xb, 348), fill: c-blue, stroke: stroke(paint: c-ink, thickness: 0.9pt))
  }

  // 纵轴（左）与基线（下）
  draw.line(P(13.5, 13), P(13.5, 350), stroke: ink2)
  draw.line(P(12, 349.5), P(854, 349.5), stroke: ink2)

  // -------------------------------------------------------------------
  // 3. 柱顶数值标注
  // -------------------------------------------------------------------
  draw.content(P(43, 28), text(size: 8.39pt)[>24 h], anchor: "west")
  draw.content(P(266, 275), text(size: 8.39pt)[106分钟], anchor: "center")
  draw.content(P(433, 314), text(size: 8.39pt)[34分钟], anchor: "center")
  draw.content(P(601, 318), text(size: 8.39pt)[22分钟], anchor: "center")
  draw.content(P(770, 331), text(size: 8.39pt)[5分钟], anchor: "center")

  // -------------------------------------------------------------------
  // 4. 横轴类别标签（居中于各柱，多行）
  // -------------------------------------------------------------------
  let xl = (
    (98, "初始模型", none),
    (266, "隐含的", "重新制定"),
    (433, "对数", "重新制定"),
    (601, "同时", "凸化"),
    (770, "分段线性", "近似"),
  )
  for (cx, l1, l2) in xl {
    if l2 == none {
      draw.content(P(cx, 383), text(size: 7.72pt, l1), anchor: "center")
    } else {
      draw.content(P(cx, 381), text(size: 7.72pt, l1), anchor: "center")
      draw.content(P(cx, 408), text(size: 7.72pt, l2), anchor: "center")
    }
  }

  // -------------------------------------------------------------------
  // 5. 流程示意：反应釜（绿色反应液）
  // -------------------------------------------------------------------
  // 5.1 反应液：上部矩形 + 底部半椭圆（贴合釜底圆弧）
  draw.rect(P(453, 138.5), P(539, 175), fill: c-green, stroke: none)
  draw.arc(P(453, 175), start: 180deg, stop: 360deg, radius: (43 * u, 44 * u),
    fill: c-green, stroke: none)
  // 液面线
  draw.line(P(453, 138.5), P(539, 138.5), stroke: thin)

  // 5.2 釜体轮廓：顶部椭圆拱 + 两侧直壁 + 底部圆弧
  draw.arc(P(539, 112), start: 0deg, stop: 180deg, radius: (43 * u, 28 * u), stroke: ink1)
  draw.line(P(453, 112), P(453, 175), stroke: ink1)
  draw.line(P(539, 112), P(539, 175), stroke: ink1)
  draw.arc(P(453, 175), start: 180deg, stop: 360deg, radius: (43 * u, 44 * u), stroke: ink1)

  // 5.3 夹套：两侧短直壁 + 底部浅弧
  draw.line(P(443.5, 152), P(443.5, 190), stroke: ink1)
  draw.line(P(547.5, 152), P(547.5, 190), stroke: ink1)
  draw.arc(P(443.5, 190), start: 180deg, stop: 360deg, radius: (52 * u, 27 * u), stroke: ink1)

  // 5.4 电机（胶囊形 + 两条横线）与搅拌轴
  draw.rect(P(490, 54), P(508, 78), radius: 9 * u, fill: white, stroke: ink1)
  draw.line(P(481, 60), P(516, 60), stroke: ink1)
  draw.line(P(481, 72), P(516, 72), stroke: ink1)
  draw.line(P(495.5, 60), P(495.5, 182), stroke: ink1)

  // 5.5 搅拌桨：两片小椭圆叶轮
  draw.circle(P(488, 182), radius: (8.5 * u, 5.5 * u), fill: white, stroke: ink1)
  draw.circle(P(503.5, 182), radius: (8.5 * u, 5.5 * u), fill: white, stroke: ink1)

  // 5.6 釜内液位符号
  level-mark(525, 127)

  // -------------------------------------------------------------------
  // 6. 进料与循环管线
  // -------------------------------------------------------------------
  // 新鲜进料（上箭头，原图在进釜前有折线形预热/混合符号）
  draw.line(P(396, 124), P(413, 124), stroke: ink1)
  draw.line(P(413, 124), P(419, 116), P(426, 132), P(433, 116), P(439, 124), P(442, 124), stroke: ink1)
  arrow-head(452, 124)
  // 循环进料（下箭头，接自循环竖管，同样带折线符号）
  draw.line(P(419.5, 152), P(425, 152), stroke: ink1)
  draw.line(P(425, 152), P(431, 145), P(438, 159), P(445, 145), P(451, 152), stroke: ink1)
  arrow-head(462, 152)
  // 循环回路：分离器底部 → 下方横管 → 左侧上升管
  draw.line(P(690.5, 183), P(690.5, 227.5), stroke: ink1)
  draw.line(P(690.5, 227.5), P(419.5, 227.5), stroke: ink1)
  draw.line(P(419.5, 227.5), P(419.5, 152), stroke: ink1)

  // -------------------------------------------------------------------
  // 7. 输送泵：圆形泵体 + 内部正弦折线，进出口箭头
  // -------------------------------------------------------------------
  // 釜 → 泵
  draw.line(P(539, 151), P(560, 151), stroke: ink1)
  arrow-head(565, 151, len: 10, half: 6)
  // 泵体
  draw.circle(P(583, 166), radius: 17.5 * u, fill: white, stroke: ink1)
  // 泵内波形折线（原图为完整正弦波：上—下—上，一个周期）
  draw.line(
    P(566, 168), P(571, 157), P(577, 164), P(584, 176),
    P(591, 164), P(597, 156), P(604, 166),
    stroke: ink1,
  )
  // 泵 → 分离器
  draw.line(P(601, 151), P(609, 151), stroke: ink1)
  arrow-head(624, 151, len: 15, half: 8)

  // -------------------------------------------------------------------
  // 8. 相分离器：卧式圆角容器，上层橙色有机相、下层蓝色水相
  // -------------------------------------------------------------------
  // 8.1 填充：橙相（12.7? 全宽）+ 蓝相（底部圆角与容器一致）
  draw.rect(P(625, 112), P(749, 156), fill: c-orange, stroke: none,
    radius: (north-west: 18 * u, north-east: 18 * u))
  draw.rect(P(625, 156), P(749, 184), fill: c-blue, stroke: none,
    radius: (north-west: 0, north-east: 0, south-west: 18 * u, south-east: 18 * u))
  // 8.2 分层线与容器轮廓
  draw.line(P(626, 156), P(748, 156), stroke: thin)
  draw.rect(P(625, 112), P(749, 184), radius: 18 * u, stroke: ink1)

  // 8.3 上下两个液位符号
  level-mark(730.5, 124)
  level-mark(730.5, 147)

  // 8.4 产品出口箭头
  draw.line(P(749, 151), P(784, 151), stroke: ink1)
  arrow-head(799, 151)

  // -------------------------------------------------------------------
  // 9. 示意图文字标注
  // -------------------------------------------------------------------
  draw.content(P(514, 60), text(size: 8.05pt)[反应], anchor: "west")
  draw.content(P(640, 58), text(size: 8.05pt)[相], anchor: "west")
  draw.content(P(640, 86), text(size: 8.05pt)[分离], anchor: "west")
  draw.content(P(177, 29), text(size: 7.72pt)[计算时间], anchor: "west")
})
