// =====================================================================
// 图 4.73 —— 内十二碳烯氢甲酰化反应时间进程曲线（5 组数据）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_73.png（996×360 px）
//
// 原图顶部被裁切：上方残留另一图例框的底边，右上“Reaction Conditions”
// 框亦被上/右边缘裁切，这里按原图像素坐标如实重现。
// 坐标轴由像素实测标定：x 轴 0→x=56，10 h→x=191（13.54 px/h）；
// y 轴 0→y=263，20→y=186（3.875 px/单位）；数据点逐点由像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 996
#set page(width: W * 1cm, height: 360 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en", fill: black)

// 像素坐标 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// 数据坐标 → 像素坐标（实测标定）
#let X(t) = 55.5 + 13.54 * t
#let Y(v) = 263 - 3.875 * v
#let D(t, v) = P(X(t), Y(v))

// 颜色
#let c-red = rgb("#ED1C24")
#let c-blk = rgb("#221F20")
#let c-gray = rgb("#939597")
#let c-yel = rgb("#FDBD29")
#let c-blu = rgb("#0EAEE5")
#let c-grid = rgb("#C8CACC")

// 各系列标记绘制（像素中心 + 尺寸约 5 px 半宽）
#let mark-diamond(x, y, c) = {
  draw.line(P(x, y - 6), P(x + 6, y), P(x, y + 6), P(x - 6, y), close: true, fill: c, stroke: none)
}
#let mark-square(x, y, c) = {
  draw.rect(P(x - 5.5, y - 5.5), P(x + 5.5, y + 5.5), fill: c, stroke: none)
}
#let mark-circle(x, y, c) = {
  draw.circle(P(x, y), radius: 5 * u, fill: c, stroke: none)
}
#let mark-tri(x, y, c, up: true) = {
  let pts = if up {
    (P(x, y - 6), P(x - 6, y + 5), P(x + 6, y + 5))
  } else {
    (P(x, y + 6), P(x - 6, y - 5), P(x + 6, y - 5))
  }
  draw.line(..pts, close: true, fill: c, stroke: none)
}
// 折线（像素点列）
#let seq(pts, c, thick: 1.8pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: c, thickness: thick))
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(996, 360), fill: white, stroke: none)

  // ---- 一、网格线（浅灰） --------------------------------------------
  for gx in (191, 326, 461, 597) {
    draw.line(P(gx, 20), P(gx, 263), stroke: (paint: c-grid, thickness: 0.9pt))
  }
  for gy in (31, 108, 186) {
    draw.line(P(56, gy), P(732, gy), stroke: (paint: c-grid, thickness: 0.9pt))
  }
  // 绘图区右边框（x=50 h 处的竖线）
  draw.line(P(732, 20), P(732, 263), stroke: (paint: c-grid, thickness: 0.9pt))

  // ---- 二、数据系列（按实测像素点逐点绘制） --------------------------
  // (1) 红色菱形：内十二碳烯转化率（先画线，再画标记）
  let red = ((0, 4.6), (0.5, 6.4), (1.0, 9.55), (1.5, 14.2), (2.0, 17.5), (3.0, 24.0), (4.0, 28.4), (24, 60.4), (40.6, 67.9))
  seq(red.map(((t, v)) => (X(t), Y(v))), c-red)
  // (2) 黑色方块：另一产物/选择性
  let blk = ((3.0, 67.4), (4.0, 63.5), (24, 29.2), (48, 17.8))
  // 注：t=0~2 h 的黑点位于图顶之外，不可见
  seq(blk.map(((t, v)) => (X(t), Y(v))), c-blk, thick: 2pt)
  // (3) 灰色倒三角（略升）
  let gry = ((0, 4.65), (1.0, 4.90), (1.5, 4.90), (2.0, 5.16), (3.0, 5.16), (4.0, 5.42), (24, 5.94), (48, 6.45))
  seq(gry.map(((t, v)) => (X(t), Y(v))), c-gray, thick: 1.8pt)
  // (4) 黄色正三角（底部，略升）
  let yel = ((0, 0.77), (1.0, 0.85), (1.5, 0.90), (2.0, 0.95), (3.0, 1.03), (4.0, 1.03), (24, 1.29), (48, 1.81))
  seq(yel.map(((t, v)) => (X(t), Y(v))), c-yel, thick: 1.8pt)
  // (5) 蓝色圆点（贴近 0 线）
  let blu = ((0, 0.25), (1.0, 0.25), (1.5, 0.25), (2.0, 0.25), (3.0, 0.25), (4.0, 0.28), (24, 0.30), (48, 0.32))
  seq(blu.map(((t, v)) => (X(t), Y(v))), c-blu, thick: 1.6pt)

  // 标记（逐点）
  for (t, v) in red.filter(((t, v)) => t <= 24) { mark-diamond(X(t), Y(v), c-red) }
  for (t, v) in blk.filter(((t, v)) => t > 3) { mark-square(X(t), Y(v), c-blk) }
  for (t, v) in gry { mark-tri(X(t), Y(v), c-gray, up: false) }
  for (t, v) in yel { mark-tri(X(t), Y(v), c-yel, up: true) }
  for (t, v) in blu { mark-circle(X(t), Y(v), c-blu) }

  // ---- 三、顶部被裁切的上一图例框（只露底边圆角，全部限制在页面内） ----
  // 白底（盖住其后的红色曲线）
  draw.line(
    P(97, 0), P(710, 0), P(710, 0.5), P(709, 4), P(706, 7), P(701, 9),
    P(106, 9), P(101, 7), P(98, 4), P(97, 0.5), close: true,
    fill: white, stroke: none,
  )
  // 底边轮廓（两端圆角上翘至页顶）
  draw.line(
    P(97, 0), P(98, 4), P(101, 7), P(106, 9),
    P(701, 9), P(706, 7), P(709, 4), P(710, 0),
    stroke: (paint: c-blk, thickness: 1.3pt),
  )
  // 重新补画被该框压住的黑色第一个方块（位于框左缘，顶部被页边裁切）
  draw.rect(P(90.5, 0), P(101.5, 8), fill: c-blk, stroke: none)

  // ---- 四、右上“Reaction Conditions”框（上、右边均被裁切） ------------
  // 白底（框体限制在页面内，上边/右边贴页边 = 被裁切）
  draw.rect(P(750, 0), P(996, 261), fill: white, stroke: none)
  // 左边框 + 左下圆角 + 底边框
  draw.line(
    P(750, 0), P(750, 243), P(750.8, 249), P(752, 253), P(754, 257),
    P(757, 260), P(761, 261), P(996, 261),
    stroke: (paint: c-blk, thickness: 1.2pt),
  )
  let tx = 768
  draw.content(P(tx, 28), anchor: "west", text(size: 10.5pt)[Reaction Conditions])
  draw.content(P(tx, 52), anchor: "west", text(size: 10.5pt)[T#sub[R] = 95 °C])
  draw.content(P(tx, 76), anchor: "west", text(size: 10.5pt)[p#sub[R] = 15 bar])
  draw.content(P(tx, 121), anchor: "west", text(size: 10.5pt)[Composition])
  draw.content(P(tx, 146), anchor: "west", text(size: 10.5pt)[α = 0.5])
  draw.content(P(tx, 171), anchor: "west", text(size: 10.5pt)[γ = 0.08])
  draw.content(P(tx, 196), anchor: "west", text(size: 10.5pt)[[Rh] = 298 · 10#super[−4] [wt%]])
  draw.content(P(tx, 221), anchor: "west", text(size: 10.5pt)[[SX] = 4500 · 10#super[−4] [wt%]])

  // ---- 五、坐标轴、刻度与标签 ----------------------------------------
  draw.line(P(56, 18), P(56, 263), stroke: (paint: c-blk, thickness: 1.3pt))
  draw.line(P(56, 263), P(732, 263), stroke: (paint: c-blk, thickness: 1.3pt))
  // x 刻度与标签
  for (x, lab) in ((56, "0"), (191, "10"), (326, "20"), (461, "30"), (597, "40"), (732, "50")) {
    draw.line(P(x, 263), P(x, 270), stroke: (paint: c-blk, thickness: 1.2pt))
    draw.content(P(x, 283), anchor: "center", text(size: 9.5pt, lab))
  }
  // y 刻度与标签
  for (y, lab) in ((31, "60"), (108, "40"), (186, "20"), (263, "0")) {
    draw.line(P(56, y), P(49, y), stroke: (paint: c-blk, thickness: 1.2pt))
    draw.content(P(43, y), anchor: "east", text(size: 9.5pt, lab))
  }
  // 横轴标题
  draw.content(P(390, 305), anchor: "center", text(size: 10.5pt)[Reaction time [h]])
})
