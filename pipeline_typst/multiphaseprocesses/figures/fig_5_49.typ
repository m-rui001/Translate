// =====================================================================
// 图 5.49 —— 多相催化反应-分离耦合工艺流程示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_49.png（998×239 px）
//
// 流程：alkene + H2/CO → [reactor] → [catalyst recycling] → [substrate recycling]
//       → [product purification] → n-aldehyde
//   底部两条循环线：catalyst + polar solvent 返回反应器；
//                   substrate + nonpolar solvent 返回反应器；
//   产品净化单元底部另有产品采出。
// 四个单元均为圆角矩形 + 蓝色标题栏，内部为对应的设备/膜组件简图。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 998
#let H = 239
#let u = 20 / W // 画布宽 20 cm
#set page(width: 20cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11.5pt, lang: "zh", region: "cn")

// 原图像素 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板（取自原图） -------------------------
#let c-blue  = rgb("#0EAEE5") // 单元标题栏/边框
#let c-ink   = rgb("#221F20") // 文字、管线和设备轮廓
#let c-gray  = rgb("#8A8A8A") // 内部细小箭头/辅助线
#let c-green = rgb("#89C763") // 反应器内液相
#let c-yellow = rgb("#FDBD29") // 极性溶剂相（催化剂回收罐上层）
#let c-cyan  = rgb("#0EAEE5") // 非极性溶剂相（回收罐下层）
#let c-light = rgb("#D0E9F4") // 设备浅色填充

// 线型
#let st-box   = stroke(paint: c-blue, thickness: 2.4pt)
#let st-ink   = stroke(paint: c-ink, thickness: 1.4pt, join: "round", cap: "round")
#let st-thin  = stroke(paint: c-ink, thickness: 1.1pt, join: "round", cap: "round")
#let st-gray  = stroke(paint: c-gray, thickness: 1.1pt, join: "round", cap: "round")

// ------------------------- 基础绘图函数 -------------------------
// 带箭头的直线（箭头为开放式 V 形），方向由 (x1,y1) → (x2,y2)
#let arrow(x1, y1, x2, y2, st: st-ink, head: 7) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: st)
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  // 箭头两翼：沿反方向并旋转 ±30°
  let ang = 0.55
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  let (bx1, by1) = (-ux * ca + uy * sa, -uy * ca - ux * sa)
  let (bx2, by2) = (-ux * ca - uy * sa, -uy * ca + ux * sa)
  draw.line(P(x2, y2), P(x2 + bx1 * head, y2 + by1 * head),
    P(x2, y2), P(x2 + bx2 * head, y2 + by2 * head), stroke: st)
}

// 单元外框：圆角矩形 + 蓝色标题栏（标题栏高到 yh，底部两个圆角）
#let unit(x0, x1, yh, title-lines) = {
  let y0 = 12
  let y1 = 159
  let r = 10
  // 白色底 + 蓝色圆角外框
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: white, stroke: st-box)
  // 标题栏：蓝色填充（顶部圆角，底边平直）
  draw.rect(P(x0 + 1.2, y0 + 1.2), P(x1 - 1.2, yh), radius: r * u, fill: c-blue, stroke: none)
  // 把标题栏底部多余圆角补成直角：覆盖底部两角
  draw.rect(P(x0 + 1.2, yh - 8), P(x1 - 1.2, yh), fill: c-blue, stroke: none)
  // 标题文字（白色粗体，居中）
  if title-lines.len() == 1 {
    draw.content(P((x0 + x1) / 2, (y0 + yh) / 2 + 1),
      text(size: 10pt, weight: "bold", fill: white)[#title-lines.at(0)], anchor: "center")
  } else {
    draw.content(P((x0 + x1) / 2, (y0 + yh) / 2 - 11),
      text(size: 10pt, weight: "bold", fill: white)[#title-lines.at(0)], anchor: "center")
    draw.content(P((x0 + x1) / 2, (y0 + yh) / 2 + 13),
      text(size: 10pt, weight: "bold", fill: white)[#title-lines.at(1)], anchor: "center")
  }
}

// 列设备简图（填料塔/吸附柱）：x0..x1，y0..y1，上下封头，中部两条横线与 X 交叉
#let column(x0, x1, y0, y1) = {
  let cx = (x0 + x1) / 2
  let xm = (x1 - x0) / 2
  let r = 4
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: white, stroke: st-ink)
  // 两条横线（位置在 1/4 与 3/4 处）
  let ya = y0 + (y1 - y0) * 0.2
  let yb = y0 + (y1 - y0) * 0.8
  draw.line(P(x0, ya), P(x1, ya), stroke: st-thin)
  draw.line(P(x0, yb), P(x1, yb), stroke: st-thin)
  // X 形交叉线
  draw.line(P(x0, ya), P(x1, yb), stroke: st-thin)
  draw.line(P(x1, ya), P(x0, yb), stroke: st-thin)
}

// 卧式膜组件简图（圆角长条 + 两条分隔竖线 + 两个小圆点）
#let module(x0, x1, y0, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 2.5 * u, fill: white, stroke: st-ink)
  draw.line(P(x0 + 5, y0), P(x0 + 5, y1), stroke: st-thin)
  draw.line(P(x1 - 8, y0), P(x1 - 8, y1), stroke: st-thin)
  draw.circle(P(x1 - 5.5, (y0 + y1) / 2), radius: 1.3 * u, fill: c-ink, stroke: none)
  draw.circle(P(x1 - 3.2, (y0 + y1) / 2), radius: 1.3 * u, fill: c-ink, stroke: none)
}

// 椭圆（用于搅拌桨叶片）：用 24 个采样点闭合折线
#let oval(cx, cy, rx, ry, st: st-thin) = {
  let pts = ()
  for i in range(0, 24) {
    let th = i * 15deg
    pts.push(P(cx + rx * calc.cos(th), cy + ry * calc.sin(th)))
  }
  draw.line(..pts, close: true, fill: white, stroke: st)
}

// 小型泵/换热器符号（圆内 S 形曲线）
#let pump(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: st-ink)
  // 圆内 S 形折线
  draw.line(P(cx - r * 0.55, cy), P(cx, cy - r * 0.45), P(cx, cy + r * 0.45),
    P(cx + r * 0.55, cy), stroke: st-ink)
}

// 竖条纹膜堆（3 条膜片）：rect + 内部 4 条竖线
#let stack(x0, x1, y0, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st-ink)
  for k in range(1, 5) {
    let px = x0 + (x1 - x0) * k / 5
    draw.line(P(px, y0), P(px, y1), stroke: st-thin)
  }
  for k in range(0, 5) {
    let px = x0 + (x1 - x0) * k / 4
    draw.line(P(px, y0), P(px, y1), stroke: st-ink)
  }
}

// =====================================================================
#canvas({
  // 白色底板固定整页边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================================================================
  // 四个单元外框与标题
  // ================================================================
  unit(102, 237, 76, ("reactor",))
  unit(315, 450, 76, ("catalyst", "recycling"))
  unit(529, 664, 76, ("substrate", "recycling"))
  unit(741, 876, 76, ("product", "purification"))

  // ================================================================
  // 顶部主流道箭头与物料标签
  // ================================================================
  // 进料：alkene / H2/CO → 反应器
  arrow(13, 74, 94, 74)
  draw.content(P(44, 41), text(size: 9.5pt, fill: c-ink)[alkene], anchor: "center")
  draw.content(P(44, 101), text(size: 9.5pt, fill: c-ink)[H#sub[2]/CO], anchor: "center")
  // 单元之间的连接箭头
  arrow(245, 74, 309, 74)
  arrow(457, 74, 522, 74)
  arrow(669, 74, 733, 74)
  // 出料：product purification → n-aldehyde
  arrow(881, 74, 960, 74)
  draw.content(P(920, 41), text(size: 9.5pt, fill: c-ink)[n-aldehyde], anchor: "center")

  // ================================================================
  // 单元 1：反应器内部（搅拌釜 + 夹套）
  // ================================================================
  {
    // 电机：小胶囊 + 两条横向短线
    draw.rect(P(166, 79), P(179, 92), radius: 5 * u, fill: white, stroke: st-thin)
    draw.line(P(162, 82), P(183, 82), stroke: st-thin)
    draw.line(P(162, 89), P(183, 89), stroke: st-thin)
    // 搅拌轴
    draw.line(P(172.5, 92), P(172.5, 136), stroke: st-ink)
    // 釜体：顶部拱形 + 直壁 + 底部弧形（用路径点近似）
    draw.line(P(149, 133), P(149, 112), P(160, 99), P(166, 96), P(179, 96),
      P(185, 99), P(196, 112), P(196, 133), stroke: st-ink)
    // 液相（绿色）：液面 y=110 以下到釜底
    draw.rect(P(149.7, 110), P(195.3, 133), fill: c-green, stroke: none)
    draw.line(P(149, 110), P(196, 110), stroke: st-ink)
    // 釜底弧形 + 夹套（外圈 U 形）
    draw.arc(P(149, 133), start: 180deg, stop: 360deg, radius: (23.5 * u, 10 * u),
      fill: c-green, stroke: st-ink)
    draw.line(P(145, 126), P(145, 136), stroke: st-ink)
    draw.line(P(145, 136), P(158, 148), stroke: st-ink)
    draw.line(P(200, 126), P(200, 136), stroke: st-ink)
    draw.line(P(200, 136), P(187, 148), stroke: st-ink)
    draw.arc(P(145, 136), start: 180deg, stop: 360deg, radius: (27.5 * u, 12 * u),
      stroke: st-ink)
    // 搅拌桨（蝴蝶形两叶片）
    oval(167, 136, 5, 2.6)
    oval(178, 136, 5, 2.6)
    // 液面标记（小倒三角）与两条短横线
    draw.line(P(183, 106), P(188, 106), P(185.5, 110), close: true, stroke: st-thin)
    draw.line(P(181, 115), P(188, 115), stroke: st-thin)
    draw.line(P(181, 118), P(188, 118), stroke: st-thin)
  }

  // ================================================================
  // 单元 2：催化剂回收内部（膜分离 + 分相罐 + 泵 + 塔）
  // ================================================================
  {
    // 膜组件（两个卧式）
    module(358, 388, 83, 98)
    module(407, 435, 83, 98)
    // 顶部流道箭头
    arrow(337, 90, 354, 90)
    arrow(391, 88, 404, 88)
    arrow(438, 90, 450, 90)
    // 两个组件之间的回流箭头
    arrow(405, 101, 391, 101, st: st-thin)
    arrow(388, 101, 374, 101, st: st-thin)

    // 分相罐（左）：上层黄色（极性相）、下层蓝色（非极性相）
    draw.rect(P(323, 108), P(360, 133), radius: 4 * u, fill: white, stroke: st-ink)
    draw.rect(P(324, 113), P(359, 122), fill: c-yellow, stroke: none)
    draw.rect(P(324, 122), P(359, 132), fill: c-cyan, stroke: none)
    // 顶部白色空间与液面线
    draw.line(P(324, 113), P(359, 113), stroke: st-thin)
    // 液位标记
    for (yy, w) in ((108.5, 7), (116, 6), (120, 5), (125, 6)) {
      draw.line(P(353 - w, yy), P(353, yy), stroke: st-thin)
    }

    // 组件 1 底部管线：向下再向右经泵进入塔
    draw.line(P(373, 98), P(373, 124), stroke: st-thin)
    draw.line(P(373, 124), P(377, 124), stroke: st-thin)
    pump(383, 124, 6)
    arrow(389, 124, 394, 124, st: st-thin)

    // 塔（催化剂回收塔）：x 394..408, y 113..148
    column(394, 408, 113, 148)
    // 塔顶管线 → 上方泵 → 第二膜组件
    draw.line(P(401, 113), P(401, 107), stroke: st-thin)
    draw.line(P(401, 107), P(406, 104), stroke: st-thin)
    pump(413, 104, 6)
    arrow(419, 101, 424, 97, st: st-thin)
    // 塔釜采出（向下）
    arrow(401, 148, 401, 157, st: st-thin)
  }

  // ================================================================
  // 单元 3：底物回收内部（吸附/分离柱）
  // ================================================================
  {
    column(581, 612, 84, 148)
    // 塔顶/塔底短管
    draw.line(P(596.5, 84), P(596.5, 80), stroke: st-thin)
    draw.line(P(596.5, 148), P(596.5, 152), stroke: st-thin)
  }

  // ================================================================
  // 单元 4：产品净化内部（三级膜堆 + 右侧塔）
  // ================================================================
  {
    // 右侧塔
    column(800, 836, 82, 148)
    // 左侧三级膜堆（错位排列）
    stack(786, 806, 93, 104)
    stack(778, 798, 112, 124)
    stack(770, 790, 131, 143)

    // 左侧进料及分配歧管（灰色细线）
    arrow(744, 118, 758, 118, st: st-gray, head: 5)
    // 竖直分配管 1（x=752）与三个分支箭头
    draw.line(P(752, 97), P(752, 132), stroke: st-gray)
    arrow(752, 97, 758, 97, st: st-gray, head: 5)
    arrow(752, 118, 758, 118, st: st-gray, head: 5)
    arrow(752, 132, 758, 132, st: st-gray, head: 5)
    // 竖直分配管 2（x=765）
    draw.line(P(765, 88), P(765, 144), stroke: st-gray)
    arrow(765, 88, 780, 88, st: st-gray, head: 5)
    arrow(765, 110, 772, 110, st: st-gray, head: 5)
    arrow(765, 130, 776, 130, st: st-gray, head: 5)
    // 顶部向上采出、底部向下采出
    arrow(797, 93, 797, 80, st: st-gray, head: 5)
    arrow(781, 143, 781, 156, st: st-gray, head: 5)
    // 右侧返回歧管（x=809、824）带左向箭头
    draw.line(P(819, 104), P(819, 143), stroke: st-gray)
    arrow(819, 112, 801, 112, st: st-gray, head: 5)
    arrow(819, 124, 801, 124, st: st-gray, head: 5)
    arrow(819, 137, 793, 137, st: st-gray, head: 5)
    draw.line(P(835, 104), P(835, 143), stroke: st-gray)
    arrow(835, 120, 826, 120, st: st-gray, head: 5)
    arrow(835, 140, 826, 140, st: st-gray, head: 5)
  }

  // ================================================================
  // 底部两条循环线与循环物流标签
  // ================================================================
  // 循环 1：catalyst + polar solvent（y=189，从催化剂单元底部返回反应器底部）
  draw.line(P(192, 189), P(383, 189), stroke: st-ink)
  draw.line(P(383, 189), P(383, 159), stroke: st-ink) // 右端接催化剂单元底部
  arrow(192, 189, 192, 159, st: st-ink) // 左端向上回反应器
  draw.content(P(287, 171),
    text(size: 9.5pt, fill: c-ink)[catalyst + polar solvent], anchor: "center")

  // 循环 2：substrate + nonpolar solvent（y=225，从底物单元底部返回反应器底部）
  draw.line(P(147, 225), P(599, 225), stroke: st-ink)
  draw.line(P(599, 225), P(599, 159), stroke: st-ink) // 右端接底物单元底部
  arrow(147, 225, 147, 159, st: st-ink) // 左端向上回反应器
  draw.content(P(373, 209),
    text(size: 9.5pt, fill: c-ink)[substrate + nonpolar solvent], anchor: "center")

  // 产品净化单元底部采出（向下箭头）
  arrow(808, 159, 808, 228, st: st-ink)
})
