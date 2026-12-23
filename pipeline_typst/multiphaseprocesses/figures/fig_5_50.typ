// =====================================================================
// 图 5.50 —— 三段式区间分解示意图（CeTZ 手绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_50.png（718×854 px）
//
// 图面结构（自上而下三幅子图，横轴均为 x、纵轴均为 f(x)）：
//   (1) 完整函数 S 与其分段线性/二次逼近（青色）+ 误差包络（黑色虚线）；
//   (2) 把区间 [a,b] 分成 S1、S2、S3 三段，逐段逼近（段边界 162、301）；
//   (3) 去掉 S3 段（灰色）后的情形：绿色水平线表示参考值，
//       其上方标注 lo(S3)>up(S)，并给出 S1/S2/S3 的树形分解。
// 右侧为 S → (S1, S2, S3) 的树形结构图；S3 失效时在树中置灰。
// 所有坐标均沿用原图像素值（左上原点、y 向下），经 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：718 : 854，宽 24 cm
#let u = 24 / 718
#set page(width: 24cm, height: 854 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-ink  = rgb("#221F20") // 坐标轴、竖线、框线与黑色文字
#let c-gray = rgb("#939597") // 失效段 S3 与灰色虚线
#let c-cyan = rgb("#0EAEE5") // 逐段逼近曲线
#let c-org  = rgb("#FDBD29") // 原函数 f(x)
#let c-grn  = rgb("#89C763") // 参考值水平线与特殊点/箭头

// 线型
#let axis-st  = stroke(paint: c-ink, thickness: 2.4pt)
#let thin-st  = stroke(paint: c-ink, thickness: 2.4pt)
#let thin-gray = stroke(paint: c-gray, thickness: 2.4pt)
#let curve-cy  = stroke(paint: c-cyan, thickness: 4pt, cap: "round", join: "round")
#let curve-org = stroke(paint: c-org, thickness: 4pt, cap: "round", join: "round")
#let dash-blk  = stroke(paint: c-ink, thickness: 3.2pt, cap: "round", dash: (9pt, 7pt))
#let dash-gray = stroke(paint: c-gray, thickness: 2.6pt, cap: "round", dash: (9pt, 7pt))
#let green-st  = stroke(paint: c-grn, thickness: 3pt, cap: "round")
#let box-st    = stroke(paint: c-ink, thickness: 3.2pt)
#let box-gray  = stroke(paint: c-gray, thickness: 3.2pt)

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// Catmull-Rom 样条：把少量控制点插值成光滑折线（每段 n 个采样点）
#let cr(pts, n: 8) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, pts.len() - 1))
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push(P(x, y))
    }
  }
  out.push(P(pts.last().at(0), pts.last().at(1)))
  out
}

// 光滑曲线（通过控制点）
#let smooth(pts, st, dy: 0) = draw.line(..cr(pts.map(p => (p.at(0), p.at(1) + dy))), stroke: st)

// 开放式箭头（V 形头）
#let vhead(tip-x, tip-y, dir-x, dir-y, st, len: 13, half: 6.5) = {
  let nx = -dir-y
  let ny = dir-x
  let bx = tip-x - dir-x * len
  let by = tip-y - dir-y * len
  draw.line(
    P(bx + nx * half, by + ny * half),
    P(tip-x, tip-y),
    P(bx - nx * half, by - ny * half),
    stroke: st,
  )
}

// 坐标轴：竖直轴 + 水平轴（箭头手绘风格）
#let axes(x-base, y-axis-top, y-axis-bottom, x-axis-y, x-right) = {
  draw.line(P(x-base, y-axis-bottom), P(x-base, y-axis-top + 10), stroke: axis-st)
  vhead(x-base, y-axis-top, 0, -1, axis-st, len: 13, half: 6.5)
  draw.line(P(38, x-axis-y), P(x-right - 10, x-axis-y), stroke: axis-st)
  vhead(x-right, x-axis-y, 1, 0, axis-st, len: 13, half: 6.5)
}

// 双向尺寸箭头：在 y 高度、x0 到 x1 之间，两端向外指
#let dim-arrow(x0, x1, y, st) = {
  draw.line(P(x0 + 8, y), P(x1 - 8, y), stroke: st)
  vhead(x0, y, -1, 0, st, len: 12, half: 7)
  vhead(x1, y, 1, 0, st, len: 12, half: 7)
}

// 绿色圆点
#let green-dot(x, y, r: 7) = draw.circle(P(x, y), radius: r * u, fill: c-grn, stroke: none)

// 右侧树形图中的一个方框 + 居中文字：`col` 为文字/边框颜色，`sub` 可选下标
#let tree-box(x0, y0, x1, y1, body, col: c-ink, sub: none) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: stroke(paint: col, thickness: 3.2pt))
  let (cx, cy) = ((x0 + x1) / 2, (y0 + y1) / 2)
  if sub == none {
    draw.content(P(cx - 2, cy), text(size: 24pt, style: "italic", fill: col, body), anchor: "center")
  } else {
    // 主字母略偏左上、下标偏右下，还原原图的 S_k 排版
    draw.content(P(cx - 4, cy - 1), text(size: 24pt, style: "italic", fill: col, body), anchor: "center")
    draw.content(P(cx + 10, cy + 8), text(size: 15pt, style: "italic", fill: col, baseline: 4pt, sub), anchor: "center")
  }
}

// ---------------------------------------------------------------------
// 曲线数据（原图像素坐标；分段逼近曲线的各段在分段点处断开）
// ---------------------------------------------------------------------

// 原函数 f(x)（第 1 幅的青色曲线；第 2 幅的橙色曲线为同一形状下移 286 px）
#let full-curve = (
  (98, 131), (100, 138), (108, 153), (116, 164), (124, 172), (132, 178),
  (140, 184), (148, 188), (156, 191), (164, 194), (172, 196), (180, 198),
  (188, 200), (196, 201), (204, 202), (212, 202), (220, 202), (228, 201),
  (236, 200), (244, 200), (252, 198), (260, 196), (268, 194), (276, 192),
  (284, 188), (292, 184), (300, 180), (308, 176), (316, 170), (324, 164),
  (332, 156), (340, 147), (346, 139), (350, 131), (355, 122),
)

// 误差包络虚线（第 1 幅坐标；第 2/3 幅分别下移 287 / 565 px）
#let dash-curve = (
  (99, 132), (102, 135), (114, 141), (120, 141), (126, 140), (138, 137),
  (144, 134), (150, 132), (162, 129), (168, 127), (174, 126), (180, 125),
  (186, 126), (192, 128), (198, 132), (204, 139), (210, 147), (216, 153),
  (222, 158), (228, 161), (234, 161), (240, 159), (246, 153), (252, 143),
  (258, 129), (264, 113), (270, 103), (276, 94), (282, 88), (288, 85),
  (294, 83), (300, 84), (306, 93), (312, 101), (318, 108), (324, 114),
  (330, 120), (336, 124), (342, 125), (348, 123), (354, 121),
)

// 第 2 幅的三段逼近曲线
#let seg2-a = (
  (98, 414), (100, 422), (108, 434), (116, 444), (124, 449), (132, 452),
  (136, 452), (140, 451), (144, 450), (152, 442), (156, 434), (160, 423),
  (162, 413),
)
#let seg2-b = (
  (162, 413), (164, 419), (168, 426), (176, 438), (184, 450), (192, 459),
  (200, 466), (208, 472), (216, 475), (224, 476), (230, 477), (236, 476),
  (244, 472), (252, 468), (260, 460), (268, 450), (276, 438), (284, 422),
  (292, 402), (296, 391), (300, 380), (301, 372),
)
#let seg2-c = (
  (301, 372), (304, 390), (308, 401), (312, 409), (316, 414), (320, 418),
  (324, 422), (328, 423), (332, 424), (336, 424), (340, 422), (344, 420),
  (348, 416), (352, 412), (356, 407),
)

// 第 3 幅的三段逼近曲线
#let seg3-a = (
  (98, 691), (100, 698), (108, 712), (116, 720), (124, 728), (132, 729),
  (136, 729), (140, 728), (148, 722), (152, 718), (156, 712), (160, 700),
  (162, 691),
)
#let seg3-b = (
  (162, 691), (164, 696), (168, 703), (176, 716), (184, 728), (192, 736),
  (200, 743), (208, 748), (216, 752), (224, 754), (230, 754), (236, 753),
  (244, 750), (252, 744), (260, 737), (268, 728), (276, 715), (284, 700),
  (292, 680), (296, 668), (300, 658), (301, 652),
)

// 第 3 幅 S3 段：橙色原函数 + 灰色虚线包络
#let seg3-org = (
  (301, 660), (304, 667), (308, 678), (312, 686), (316, 692), (320, 696),
  (324, 698), (332, 701), (336, 700), (340, 699), (344, 696), (348, 693),
  (352, 688), (356, 683),
)
#let seg3-dash = (
  (302, 654), (308, 659), (314, 666), (320, 674), (326, 680), (332, 685),
  (341, 688), (347, 687), (353, 684), (356, 682),
)

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图范围 (0,0)~(718,854)
  draw.rect(P(0, 0), P(718, 854), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 第 1 幅：完整函数 S
  // -------------------------------------------------------------------
  {
    // 坐标框与分隔竖线（x = 98, 355）
    axes(68, 13, 248, 218, 401)
    draw.line(P(98, 64), P(98, 247), stroke: thin-st)
    draw.line(P(355, 64), P(355, 247), stroke: thin-st)
    // 青色函数曲线 + 黑色虚线包络 + 端点绿点
    smooth(full-curve, curve-cy)
    smooth(dash-curve, dash-blk)
    green-dot(342, 123.5, r: 7)
    // 底部双向箭头与区间标记 S
    dim-arrow(98, 355, 237, thin-st)
    draw.content(P(226, 262), text(size: 17pt, style: "italic", fill: c-ink)[S], anchor: "center")
    // 轴标题
    draw.content(P(4, 35), text(size: 20pt, style: "italic", fill: c-ink)[f(x)], anchor: "west")
    draw.content(P(387, 235), text(size: 20pt, style: "italic", fill: c-ink)[x], anchor: "west")
    // 右侧：单个 S 框
    tree-box(552, 38, 604, 90, [S])
  }

  // -------------------------------------------------------------------
  // 第 2 幅：分成 S1、S2、S3 三段
  // -------------------------------------------------------------------
  {
    axes(68, 298, 533, 503, 401)
    draw.line(P(98, 351), P(98, 534), stroke: thin-st)
    draw.line(P(162, 351), P(162, 534), stroke: thin-st)
    draw.line(P(301, 351), P(301, 534), stroke: thin-st)
    draw.line(P(355, 351), P(355, 534), stroke: thin-st)
    // 橙色原函数（整体下移 286 px）
    smooth(full-curve, curve-org, dy: 286)
    // 青色三段逼近
    smooth(seg2-a, curve-cy)
    smooth(seg2-b, curve-cy)
    smooth(seg2-c, curve-cy)
    // 黑色虚线包络（下移 287 px）
    smooth(dash-curve, dash-blk, dy: 287)
    green-dot(342, 411, r: 7)
    // 三段尺寸箭头与 S1、S2、S3 标签
    dim-arrow(98, 162, 524, thin-st)
    dim-arrow(162, 301, 524, thin-st)
    dim-arrow(301, 355, 524, thin-st)
    for (x, k) in ((124, [1]), (224, [2]), (322, [3])) {
      draw.content(P(x - 3, 551), [
        #text(size: 17pt, style: "italic", fill: c-ink)[S]#text(size: 11pt, baseline: 4pt, k)
      ], anchor: "center")
    }
    draw.content(P(4, 320), text(size: 20pt, style: "italic", fill: c-ink)[f(x)], anchor: "west")
    draw.content(P(387, 520), text(size: 20pt, style: "italic", fill: c-ink)[x], anchor: "west")
    // 右侧：S → (S1, S2, S3) 树
    tree-box(552, 343, 604, 394, [S])
    tree-box(473, 444, 524, 496, [S], sub: [1])
    tree-box(552, 444, 604, 496, [S], sub: [2])
    tree-box(631, 444, 683, 496, [S], sub: [3])
    // 树的三条连接线
    for (bx) in (498.5, 578, 657) {
      draw.line(P(578, 394), P(bx, 444), stroke: box-st)
    }
  }

  // -------------------------------------------------------------------
  // 第 3 幅：去掉 S3 段（S3 置灰）
  // -------------------------------------------------------------------
  {
    axes(68, 578, 813, 783, 401)
    draw.line(P(98, 628), P(98, 811), stroke: thin-st)
    draw.line(P(162, 628), P(162, 811), stroke: thin-st)
    draw.line(P(301, 664), P(301, 811), stroke: thin-st)
    draw.line(P(355, 628), P(355, 811), stroke: thin-gray)
    // 参考值水平绿线、绿色圆点与绿色向上箭头
    draw.line(P(98, 725), P(355, 725), stroke: green-st)
    // 青色 S1、S2 两段逼近
    smooth(seg3-a, curve-cy)
    smooth(seg3-b, curve-cy)
    // S3 段：橙色原函数 + 灰色虚线
    smooth(seg3-org, curve-org)
    smooth(seg3-dash, dash-gray)
    // 黑色虚线包络只画到 x = 301 为止（下移 565 px）
    {
      let pts = dash-curve.filter(p => p.at(0) <= 301)
      smooth(pts, dash-blk, dy: 565)
    }
    green-dot(233, 724.5, r: 6.5)
    // 绿色向上箭头（尖端 y=704，两翼展开至 y=714）
    {
      let gs = stroke(paint: c-grn, thickness: 2.6pt, cap: "round", join: "round")
      draw.line(P(333, 724), P(333, 708), stroke: gs)
      draw.line(P(323, 714), P(333, 704), P(343, 714), stroke: gs)
    }
    // 尺寸箭头：S1、S2 为黑，S3 为灰
    dim-arrow(98, 162, 804, thin-st)
    dim-arrow(162, 301, 804, thin-st)
    dim-arrow(301, 355, 804, thin-gray)
    for (x, k) in ((124, [1]), (224, [2])) {
      draw.content(P(x - 3, 830), [
        #text(size: 17pt, style: "italic", fill: c-ink)[S]#text(size: 11pt, baseline: 4pt, k)
      ], anchor: "center")
    }
    draw.content(P(319, 830), [
      #text(size: 17pt, style: "italic", fill: c-gray)[S]#text(size: 11pt, baseline: 4pt, [3])
    ], anchor: "center")
    draw.content(P(4, 600), text(size: 20pt, style: "italic", fill: c-ink)[f(x)], anchor: "west")
    draw.content(P(387, 800), text(size: 20pt, style: "italic", fill: c-ink)[x], anchor: "west")

    // 右侧树：S3 框与连接线置灰
    tree-box(552, 627, 604, 678, [S])
    tree-box(473, 728, 524, 780, [S], sub: [1])
    tree-box(552, 728, 604, 780, [S], sub: [2])
    tree-box(631, 728, 683, 780, [S], col: c-gray, sub: [3])
    draw.line(P(578, 678), P(498.5, 728), stroke: box-st)
    draw.line(P(578, 678), P(578, 728), stroke: box-st)
    draw.line(P(578, 678), P(657, 728), stroke: box-gray)
    // 树上的不等式标注：lo(S3)>up(S)
    draw.content(P(643, 708), text(size: 19pt, fill: c-ink)[
      lo(S#text(size: 13pt, baseline: 4pt, [3]))>up(S)
    ], anchor: "center")
  }
})
