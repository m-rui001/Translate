// =====================================================================
// 图 6.18（正文题注 Figure 6.17）—— 模型变量重要性/敏感度对比（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_18.png（696×1198 px）
//
// 上下两幅子图：
//   (上) 各 recourse variable 的缩放取值范围（菱形点 + 误差棒，0~1 区间）；
//   (下) 柱状图：不同 HAM 模型/结构下各变量的 SRC 值（0~0.7）。
// 两幅子图的横轴类别标签均倾斜约 40° 排布；图下方为原图题注文字
// “Figure 6.17: Recourse variables scaled with respect to their bound(s)”。
//
// 坐标约定：直接采用原图像素坐标（左上角原点，y 向下），P(x,y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 696×1198，宽 15 cm
#let u = 15 / 696
#set page(width: 15cm, height: 544 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 像素坐标 → 画布坐标
#let P(x, y) = (x * u, if y < 654 { -(10000 + 654 - y) * u } else { -(y - 654) * u })

// 调色板
#let c-ink  = rgb("#1F1F1F") // 坐标轴、菱形点、误差棒、文字
#let c-bar  = rgb("#0EAEE5") // 柱状图填充蓝
#let c-grid = rgb("#DCDCDC") // 上图的浅灰参考网格线（原图极淡）

// ---------------------------------------------------------------------
// 上面板：区间菱形图
// ---------------------------------------------------------------------
#let t-x0 = 105.0
#let t-x1 = 682.0
#let t-y0 = 26.0   // 1.0
#let t-y1 = 471.0  // 0.0
// 数值 v ∈ [0,1] → 像素 y
#let TY(v) = t-y1 - v * (t-y1 - t-y0)
// 6 个类别中心 x 坐标（等间距 96 px）
#let cats-x = (153.0, 249.0, 345.0, 441.0, 537.0, 633.0)
// 类别名称（上方图）
#let cats-name-top = (
  $T_("Reac")$, $p_(H_2)$, $p_("CO")$, text(style: "italic")[w#sub[MeOH]/w#sub[DDC]], $T_("Dec")$, $c_("Cat")$,
)
// 数据：(中心值, 下误差界, 上误差界)
#let top-data = (
  (1.000, 0.000, 1.000),
  (0.346, 0.052, 0.947),
  (0.652, 0.052, 1.000),
  (0.807, 0.611, 1.000),
  (0.000, 0.000, 0.000),
  (0.000, 0.000, 0.000),
)

// 误差棒 + 端帽
#let err-bar(x, lo, hi) = {
  let yt = TY(hi)
  let yb = TY(lo)
  if hi - lo > 0.002 {
    draw.line(P(x, yt), P(x, yb), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    // 端帽：仅当端帽不在坐标框边线上（被边框遮住）时可见才画
    if hi < 0.999 {
      draw.line(P(x - 5.5, yt), P(x + 5.5, yt), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    }
    if lo > 0.001 {
      draw.line(P(x - 5.5, yb), P(x + 5.5, yb), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    }
  }
}

// 菱形标记（半对角线 8.5 px）
#let diamond(x, y, r: 8.5) = {
  draw.line(
    P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y),
    close: true,
    fill: c-ink,
    stroke: stroke(paint: c-ink, thickness: 0.6pt),
  )
}

// 倾斜 40° 的类别标签（沿向下右方向排布）
#let rot-label(x, y, body, angle: -40deg) = {
  draw.content(P(x, y), body, anchor: "north", angle: angle)
}

// 上面板坐标框 + 刻度
#let top-frame() = {
  draw.rect(P(t-x0, t-y0), P(t-x1, t-y1), fill: none, stroke: stroke(paint: c-ink, thickness: 1.1pt))
  // y 轴 0, 0.2, …, 1.0（刻度向内）
  for (i, lab) in ("0", "0.2", "0.4", "0.6", "0.8", "1").enumerate() {
    let v = i * 0.2
    let y = TY(v)
    draw.line(P(t-x0, y), P(t-x0 + 8, y), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.rect(P(t-x0, y - 4), P(t-x0, y + 4), fill: white, stroke: none)
    draw.content(P(t-x0 - 8, y), text(size: 10pt, fill: c-ink)[#lab], anchor: "east")
  }
  // x 轴类别刻度（上下两边都有小刻度）
  for x in cats-x {
    draw.line(P(x, t-y1), P(x, t-y1 - 9), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.line(P(x, t-y0), P(x, t-y0 + 9), stroke: stroke(paint: c-ink, thickness: 1pt))
  }
  // y 轴标题（竖排，自下向上阅读）
  draw.content(P(24, 248), text(size: 10.5pt, fill: c-ink)[Scaled recourse variable [-]], anchor: "center", angle: 90deg)
}

// 上面板类别标签
#let top-cat-labels() = {
  for (i, x) in cats-x.enumerate() {
    rot-label(x + 2, 487, text(size: 10.5pt, fill: c-ink, cats-name-top.at(i)))
  }
}

// ---------------------------------------------------------------------
// 下面板：柱状图
// ---------------------------------------------------------------------
#let b-x0 = 96.0
#let b-x1 = 680.0
#let b-y0 = 669.0   // 0.7
#let b-y1 = 1046.0  // 0.0
// 数值 v → 像素 y（0.1 对应 53.86 px）
#let BY(v) = b-y1 - v * (b-y1 - b-y0) / 0.7
// 柱子中心与宽度
#let bar-w = 40.0
#let bar-cx = (122.5, 175.5, 228.5, 281.5, 334.5, 387.5, 440.5, 493.5, 546.5, 599.5, 652.5)
// 柱高数据（逐柱量取）
#let bar-val = (0.234, 0.008, 0.223, 0.008, 0.671, 0.037, 0.041, 0.197, 0.215, 0.494, 0.056)
// 类别标签（含下标）
#let bar-name = (
  [HAM.A[Cond]], [HAM.A[Hyd#sub[a]]], [HAM.A[Hyd#sub[b]]], [HAM.A[Hyfo]], [HAM.A[Iso]],
  [HAM.B[Cond]], [HAM.B[Hyd#sub[a]]], [HAM.B[Hyd#sub[b]]], [HAM.B[Hyfo]], [HAM.B[Iso]],
  [HAM.KHyd#sub[en]],
)

// 下面板坐标框 + 刻度 + 柱体
#let bottom-panel() = {
  // 柱体（先画，再画坐标框覆盖）
  for (i, cx) in bar-cx.enumerate() {
    let yt = BY(bar-val.at(i))
    draw.rect(
      P(cx - bar-w / 2, yt), P(cx + bar-w / 2, b-y1),
      fill: c-bar,
      stroke: stroke(paint: rgb("#145A73"), thickness: 0.7pt),
    )
  }
  // 坐标框
  draw.rect(P(b-x0, b-y0), P(b-x1, b-y1), fill: none, stroke: stroke(paint: c-ink, thickness: 1.1pt))
  // y 轴主刻度 0, 0.1, …, 0.6；次刻度 0.05 间隔（向内的短刻度）
  for (i, lab) in ("0", "0.1", "0.2", "0.3", "0.4", "0.5", "0.6").enumerate() {
    let v = i * 0.1
    let y = BY(v)
    draw.line(P(b-x0, y), P(b-x0 + 9, y), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.rect(P(b-x0, y - 4), P(b-x0, y + 4), fill: white, stroke: none)
    draw.content(P(b-x0 - 8, y), text(size: 10pt, fill: c-ink)[#lab], anchor: "east")
  }
  for i in range(1, 14) {
    let y = BY(i * 0.05)
    draw.line(P(b-x0, y), P(b-x0 + 4, y), stroke: stroke(paint: c-ink, thickness: 0.7pt))
  }
  // x 轴类别刻度（向下的短刻度）
  for cx in bar-cx {
    draw.line(P(cx, b-y1), P(cx, b-y1 + 8), stroke: stroke(paint: c-ink, thickness: 1pt))
  }
  // y 轴标题
  draw.content(P(30, 858), text(size: 10.5pt, fill: c-ink)[SRC], anchor: "center", angle: 90deg)
}

// 下面板类别标签
#let bottom-cat-labels() = {
  for (i, cx) in bar-cx.enumerate() {
    draw.content(
      P(cx + 2, 1066),
      box(text(size: 8pt, fill: c-ink, bar-name.at(i))),
      anchor: "north",
      angle: -40deg,
    )
  }
}

// =====================================================================
// 绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界为原图 696×1198 px
  draw.rect(P(0, 0), P(696, 1198), fill: white, stroke: none)

  // ---------- 上面板 ----------
  // 误差棒与菱形点
  for (i, x) in cats-x.enumerate() {
    let (v, lo, hi) = top-data.at(i)
    err-bar(x, lo, hi)
    diamond(x, TY(v))
  }
  top-frame()
  top-cat-labels()

  // ---------- 下面板 ----------
  bottom-panel()
  bottom-cat-labels()

  // ---------- 图题 ----------
  // “Figure 6.17:” 粗体 + 说明文字常规；原图右端在 "bound(s)" 处被截断
  // 用定宽裁剪盒限制题注宽度，使其在页面右缘（原图处）被截断而不溢出画布
  draw.content(
    P(14, 594),
    box(
      width: (696 - 14) * u * 1cm,
      height: 0.55cm,
      clip: true,
      align(left + horizon, text(size: 13pt, fill: c-ink)[
        *#h(0.15em)Figure 6.17:* Recourse variables scaled with respect to their bounds
      ]),
    ),
    anchor: "west",
  )
})
